'use strict';
const http=require('node:http'),fs=require('node:fs'),path=require('node:path');
const {DatabaseSync}=require('node:sqlite');
const crypto=require('node:crypto');
const {spawn}=require('node:child_process');
const host='127.0.0.1',port=Number(process.env.OFFICE_PORT||43827),origin='http://'+host+':'+port;
const dir=process.env.OFFICE_DATA||path.join(process.env.LOCALAPPDATA,'KitchenOffice');
const vault=path.resolve(__dirname,'../ROBLOX AGENTS');
const random=()=>crypto.randomBytes(32).toString('hex');
const keyPath=path.join(dir,'owner.key');
const clients=new Set();
let observer, live={health:'Starting',agents:[]};
function watchCodex(){
 if(process.env.OFFICE_DATA)return; // never read real sessions in isolated test databases
 const {Worker}=require('node:worker_threads');
 observer=new Worker(path.join(__dirname,'observer.cjs'));
 observer.on('message',value=>{
 live=value;
 for(const c of clients)c.write('event: live\ndata: '+JSON.stringify(live)+'\n\n');
 });
 observer.on('error',()=>{
 live={health:'Observer unavailable',agents:[]};
 for(const c of clients)c.write('event: live\ndata: '+JSON.stringify(live)+'\n\n');
 });
}
const main=require.main===module;
let db,secret,session=random(),closing=false;
const projects=[
 ['fap','Fight a Pet','Fight a Pet','Revision review','Confirm the active source revision.'],
 ['bs','Blade Strikers','ANIME SOCCER','Development records','Historical folder retained.'],
 ['gdn','Garden Defense: Nightfall','Garden Defense Nightfall','Milestone verification','External GDD referenced by Project Overview.'],
 ['aym','Annoy Your Mother','Annoy Your Mother','Prototype documentation','Review the milestone roadmap.'],
 ['uyr','Upgrade Your Robot','Upgrade Your Robot','Design discovery','Implementation requires approval.']
].map(([id,name,folder,phase,warning])=>({id,name,folder,phase,warning}));
function catalog(){
 return projects.map(p=>{
 const rel='01 - Game Projects/'+p.folder+'/';
 let docs=[];
 try{
 for(const folder of [vault,path.join(vault,'01 - Game Projects'),path.join(vault,rel)]){
 const st=fs.lstatSync(folder); if(st.isSymbolicLink()||!st.isDirectory())throw Error();
 }
 docs=fs.readdirSync(path.join(vault,rel),{withFileTypes:true}).filter(f=>f.isFile()&&/^(project manifest|project overview|readme|current (development )?state|game design document|systems index|development roadmap|technical decisions|decisions and changelog|known issues( and bugs)?|technical architecture|feature backlog)\.md$/i.test(f.name)).map(f=>f.name);
 }catch{}
 return {...p,docs,uri:'obsidian://open?vault=ROBLOX%20AGENTS&file='+encodeURIComponent(rel),warning:docs.length?p.warning:'Vault folder unavailable'};
 });
}
function check(ok,msg='Invalid input',status=400){if(!ok)throw Object.assign(Error(msg),{status})}
function str(v,max=100,required=true){check(typeof v==='string'&&v.trim().length<=max&&(!required||v.trim()),'Enter a valid value (maximum '+max+' characters).');return v.trim()}
function num(v){check((typeof v==='number'||typeof v==='string')&&/^\d+$/.test(String(v))&&Number.isSafeInteger(+v));return +v}
const one=(sql,...a)=>db.prepare(sql).get(...a);
const all=sql=>db.prepare(sql).all();
const run=(sql,...a)=>db.prepare(sql).run(...a);
const row=(table,id)=>one('SELECT * FROM '+table+' WHERE id=?',num(id));
function transaction(fn){
 db.exec('BEGIN IMMEDIATE');
 try{const r=fn();db.exec('COMMIT');return r}catch(e){db.exec('ROLLBACK');throw e}
}
function event(kind,detail,agent=null,t=null,at=Date.now()){
 run('INSERT INTO events(at,kind,detail,agent,task,project) VALUES(?,?,?,?,?,?)',at,kind,detail,agent,t?.id??null,t?.project??null);
}
function init(){
 db=new DatabaseSync(path.join(dir,'simulation.sqlite'));
 db.exec("PRAGMA foreign_keys=ON; PRAGMA journal_mode=WAL; PRAGMA busy_timeout=3000;");
 db.exec("CREATE TABLE IF NOT EXISTS agents(id INTEGER PRIMARY KEY,name TEXT UNIQUE COLLATE NOCASE,role TEXT,department TEXT,specialty TEXT,supervisor INTEGER REFERENCES agents);"+
 "CREATE TABLE IF NOT EXISTS tasks(id INTEGER PRIMARY KEY,title TEXT,project TEXT,agent INTEGER REFERENCES agents,brief TEXT,priority TEXT,due TEXT,dependency INTEGER REFERENCES tasks,state TEXT,submission TEXT,revision INTEGER DEFAULT 1,created INTEGER,updated INTEGER);"+
 "CREATE UNIQUE INDEX IF NOT EXISTS one_active ON tasks(agent) WHERE state='running';"+
 "CREATE TABLE IF NOT EXISTS events(id INTEGER PRIMARY KEY,at INTEGER,kind TEXT,detail TEXT,agent INTEGER REFERENCES agents,task INTEGER REFERENCES tasks,project TEXT);");
 if(one('SELECT id FROM agents LIMIT 1'))return;
 transaction(()=>{
 const now=Date.now();
 const roster=[
 ['Mira Chen','Head Chef','Office','Project planning and approvals',null],
 ['Theo Park','Sous Chef','Development','Gameplay systems',1],
 ['Ada Brooks','Sous Chef','Creative','Visual direction',1],
 ['Remy Cruz','Sous Chef','QA & Research','Validation and evidence',1],
 ['Kai Reyes','Line Cook','Development','Luau gameplay',2],
 ['Ivy Santos','Line Cook','Creative','Interface design',3],
 ['Sam Lee','Prep Cook','QA & Research','Test preparation',4]];
 roster.forEach((r,i)=>{run('INSERT INTO agents(name,role,department,specialty,supervisor) VALUES(?,?,?,?,?)',...r);event('agent.registered',r[0]+' · '+r[1],i+1,null,now)});
 [['Map inventory requirements','fap',5,'running'],['Sketch the lobby flow','aym',6,'running'],['Prepare a playtest checklist','bs',7,'review'],['Review upgrade milestones','uyr',1,'queued'],['Check garden plot references','gdn',4,'completed']].forEach(([title,project,agent,state],i)=>{
 const id=i+1, t={id,project};
 const sample=['review','completed'].includes(state)?'Sample checklist for workflow practice only.':'';
 run("INSERT INTO tasks(title,project,agent,brief,priority,due,state,submission,created,updated) VALUES(?,?,?,'Demo assignment. No game files are touched.','Normal','',?,?,?,?)",title,project,agent,state,sample,now,now);
 event('task.assigned',title,agent,t,now);
 if(state!=='queued')event('task.started',title,agent,t,now);
 if(sample)event('deliverable.submitted',title,agent,t,now);
 if(state==='completed'){event('review.approved',title,agent,t,now);event('task.completed',title,agent,t,now)}
 });
 });
}
function mutate(url,b){
 check(b&&typeof b==='object'&&!Array.isArray(b));
 if(url==='/agents'){
 const name=str(b.name),specialty=str(b.specialty),department=str(b.department),role=str(b.role),s=row('agents',b.supervisor);
 check(s&&({'Sous Chef':['Head Chef'],'Line Cook':['Sous Chef'],'Prep Cook':['Sous Chef','Line Cook']}[role]||[]).includes(s.role),'Choose a valid supervisor.');
 check(['Development','Creative','QA & Research','Game Design','Research and Knowledge'].includes(department),'Unknown department.');
 check(!one('SELECT id FROM agents WHERE name=?',name),'Agent name already exists.',409);
 const id=run('INSERT INTO agents(name,role,department,specialty,supervisor) VALUES(?,?,?,?,?)',name,role,department,specialty,s.id).lastInsertRowid;
 event('agent.registered',name+' · '+role,id);return {id};
 }
 if(url==='/tasks'){
 const title=str(b.title),brief=str(b.brief??'',1200,false),priority=str(b.priority),due=str(b.due??'',10,false),a=row('agents',b.agent),dep=num(b.dependency??0);
 check(a&&projects.some(p=>p.id===b.project)&&['Low','Normal','High'].includes(priority));
 check(!due||(/^\d{4}-\d\d-\d\d$/.test(due)&&Number.isFinite(Date.parse(due))&&new Date(due).toISOString().slice(0,10)===due),'Invalid date.');
 check(!dep||row('tasks',dep)?.project===b.project,'Choose a prerequisite within this project.');
 const now=Date.now(),id=run("INSERT INTO tasks(title,project,agent,brief,priority,due,dependency,state,submission,created,updated) VALUES(?,?,?,?,?,?,?,'queued','',?,?)",title,b.project,a.id,brief,priority,due,dep||null,now,now).lastInsertRowid;
 event('task.assigned',title,a.id,{id,project:b.project});return {id};
 }
 const m=url.match(/^\/tasks\/(\d+)$/);check(m,'Unknown operation',404);
 const t=row('tasks',m[1]);check(t,'Task missing',404);
 check(t.revision===num(b.revision),'Task changed. Close and reopen it to see the latest version.',409);
 const transitions=new Map([
 ['start',['queued','running','task.started']],['submit',['running','review','deliverable.submitted']],
 ['fail',['running','failed','task.failed']],['escalate',['queued running','escalated','task.escalated']],
 ['retry',['failed escalated','queued','task.requeued']],['assign',['queued failed escalated','queued','task.reassigned']],
 ['approve',['review','completed','review.approved']],['reject',['review','queued','review.rejected']]
 ]);
 const rule=transitions.get(b.action);
 check(rule&&rule[0].split(' ').includes(t.state),'Transition unavailable.',409);
 let detail=t.title;
 if(b.action==='start'){
 check(!t.dependency||row('tasks',t.dependency)?.state==='completed','Complete the prerequisite task first.',409);
 check(!one("SELECT id FROM tasks WHERE agent=? AND state='running'",t.agent),'This agent is busy. Finish or reassign its queued work first.',409);
 }
 if(b.action==='assign'){const a=row('agents',b.agent);check(a&&a.id!==t.agent);detail+=' · from '+row('agents',t.agent).name+' to '+a.name;t.agent=a.id}
 if(['submit','reject','fail','escalate'].includes(b.action)){
 const note=str(b.note,1200);detail+=' — '+note;if(b.action==='submit')t.submission=note;
 }
 if(rule[1]==='queued')t.submission='';
 run('UPDATE tasks SET state=?,submission=?,agent=?,updated=?,revision=revision+1 WHERE id=?',rule[1],t.submission,t.agent,Date.now(),t.id);
 event(rule[2],detail,t.agent,t);if(b.action==='approve')event('task.completed',t.title,t.agent,t);
 return {id:t.id};
}
const version=()=>one('SELECT max(id) AS n FROM events').n;
function publish(){for(const c of clients)c.write('data: '+version()+'\n\n')}
const files={'/':['index.html','text/html'],'/app.js':['app.js','text/javascript'],'/style.css':['style.css','text/css'],'/live.js':['live.js','text/javascript'],'/live.css':['live.css','text/css']};
function proof(nonce){return crypto.createHmac('sha256',secret).update(nonce).digest('hex')}
function ticket(){
 const issued=String(Date.now());
 return issued+'.'+proof('login/'+issued);
}
function validTicket(value){
 if(typeof value!=='string'||!/^\d{13}\.[a-f0-9]{64}$/.test(value))return false;
 const [issued,mac]=value.split('.');
 return Math.abs(Date.now()-Number(issued))<90000&&crypto.timingSafeEqual(Buffer.from(mac),Buffer.from(proof('login/'+issued)));
}
const server=http.createServer(async(req,res)=>{
 const reply=(code,obj)=>{res.writeHead(code,{'Content-Type':'application/json'});res.end(JSON.stringify(obj))};
 try{
 res.setHeader('Cache-Control','no-store');
 res.setHeader('X-Content-Type-Options','nosniff');res.setHeader('Referrer-Policy','no-referrer');
 res.setHeader('Content-Security-Policy',"default-src 'self'; style-src 'self' 'unsafe-inline'; frame-ancestors 'none'; base-uri 'none'; form-action 'self'; object-src 'none'");
 check(req.headers.host===host+':'+port&&(!req.headers.origin||req.headers.origin===origin),'Forbidden',403);
 const u=req.url;
 if(req.method==='GET'&&Object.hasOwn(files,u)){
 const [file,type]=files[u];const content=fs.readFileSync(path.join(__dirname,'web',file));
 res.writeHead(200,{'Content-Type':type+'; charset=utf-8'});return res.end(content);
 }
 if(req.method==='GET'&&/^\/ping\/[a-f0-9]{64}$/.test(u))return reply(200,{proof:proof(u)});
 check(u.startsWith('/api/'),'Missing route',404);
 const route=u.slice(4);
 let b;
 if(req.method==='POST'){
 check(req.headers.origin===origin&&req.headers['content-type']==='application/json','Forbidden',403);
 let raw='';req.setEncoding('utf8');for await(const chunk of req){raw+=chunk;check(raw.length<16000)}
 try{b=JSON.parse(raw)}catch{check(false)}
 if(route==='/login'){
 check(validTicket(b?.token),'Expired launch link',403);
 res.setHeader('Set-Cookie','office'+port+'='+session+'; HttpOnly; SameSite=Strict; Path=/api');return reply(200,{ok:true});
 }
 }
 check(req.headers.cookie?.split(/;\s*/).includes('office'+port+'='+session),'Please relaunch Kitchen Office.',403);
 if(req.method==='GET'&&route==='/live')return reply(200,live);
 if(req.method==='GET'&&route==='/state')return reply(200,{version:version(),projects:catalog(),agents:all('SELECT * FROM agents ORDER BY id'),tasks:all('SELECT * FROM tasks ORDER BY updated DESC,id DESC'),events:all('SELECT * FROM events ORDER BY id DESC')});
 if(req.method==='GET'&&route==='/events'){
 res.writeHead(200,{'Content-Type':'text/event-stream','Connection':'keep-alive'});clients.add(res);
 res.write('data: '+version()+'\n\nevent: live\ndata: '+JSON.stringify(live)+'\n\n');res.on('close',()=>clients.delete(res));return;
 }
 check(req.method==='POST','Missing route',404);
 if(route==='/shutdown'){
 closing=true;observer?.terminate();reply(200,{ok:true});for(const c of clients)c.end();server.close(()=>db.close());return;
 }
 check(!closing,'Stopping',409);
 const result=transaction(()=>mutate(route,b));reply(200,result);publish();
 }catch(e){if(!res.headersSent)reply(e.status||500,{error:e.status?e.message:'Local operation failed.'});else res.end()}
});
function openOffice(){
 if(!process.argv.includes('--open'))return;
 const child=spawn('powershell.exe',['-NoProfile','-NonInteractive','-Command','Start-Process -FilePath $env:KITCHEN_URL -WindowStyle Normal'],{windowsHide:true,stdio:'ignore',env:{...process.env,KITCHEN_URL:origin+'/#'+ticket()}});
 child.unref();
}
function start(){
 fs.mkdirSync(dir,{recursive:true});
 try{fs.writeFileSync(keyPath,random(),{flag:'wx',mode:0o600})}catch(e){if(e.code!=='EEXIST')throw e}
 secret=fs.readFileSync(keyPath,'utf8');check(/^[a-f0-9]{64}$/.test(secret));
 server.once('error',async e=>{
 if(e.code!=='EADDRINUSE')throw e;
 const path='/ping/'+random();
 const r=await fetch(origin+path,{redirect:'error',signal:AbortSignal.timeout(2000)});
 check((await r.json()).proof===proof(path),'Another service is using the office port.');
 openOffice();
 });
 server.listen(port,host,()=>{init();watchCodex();openOffice()});
}
if(main)start();
