'use strict';
// Passive, local adapter. No Codex commands, transcript writes or model requests.
const fs=require('node:fs'), path=require('node:path'),os=require('node:os');
const {createHash}=require('node:crypto');
const {parentPort,workerData}=require('node:worker_threads');
const day=86400000, maxLine=2*1024*1024;
const hash=id=>createHash('sha256').update(String(id)).digest('hex').slice(0,12);
const roots=[path.resolve(__dirname,'..'),'C:\\roblox stuff\\AI BRAIN\\ROBLOX','C:\\roblox stuff\\game'];
const normalize=s=>path.win32.resolve(s).toLowerCase().replace(/\\+$/,'');
function workspace(cwd){
 if(typeof cwd!=='string'||!path.win32.isAbsolute(cwd))return;
 const full=normalize(cwd);
 if(!roots.some(root=>full===normalize(root)||full.startsWith(normalize(root)+'\\')))return;
 const parts=full.split('\\');
 for(const [dir,name] of [['fight a pet','Fight a Pet'],['anime soccer','Blade Strikers'],['blade strikers','Blade Strikers'],['garden defense nightfall','Garden Defense: Nightfall'],['garden defense night fall','Garden Defense: Nightfall'],['annoy your mother','Annoy Your Mother'],['upgrade your robot','Upgrade Your Robot']]){
  if(parts.includes(dir))return name;
 }
 return parts.includes('roblox-development-office')?'Kitchen Office':'Roblox workspace';
}
function identify(meta){
 const scope=workspace(meta?.cwd);
 const sub=meta?.source?.subagent, spawn=sub?.thread_spawn;
 if(!meta?.id||!scope||(!spawn&&(sub||/guardian|review|compact|internal|subagent/i.test(meta.thread_source||''))))return;
 const parent=spawn?.parent_thread_id||spawn?.parent_id;
 if(spawn&&!parent)return;
 const profile=String(spawn?.agent_role||meta.agent_role||'').toLowerCase();
 return {id:hash(meta.id),parent:parent?hash(parent):null,scope,
 role:parent?(['explorer','worker','reviewer'].includes(profile)?profile:'subagent'):'Codex',
 at:0,station:'rest',label:'No recent turn',state:'idle',events:[]};
}
function activity(p){
 const name=String(p.name||p.tool_name||'').toLowerCase();
 // Only categorize operations. Never return the command, file or tool arguments.
 const source=typeof p.input==='string'?p.input.slice(0,900):'';
 const code=name==='exec'?source:'';
 if(name==='apply_patch'||/tools\.apply_patch\s*\(/.test(code))return ['build','Editing files'];
 if(/roblox_studio/.test(name)||/tools\.mcp__Roblox_Studio__/.test(code))return ['studio','Roblox Studio tool'];
 if(/blender/.test(name)||/tools\.mcp__blender__/.test(code))return ['studio','Blender tool'];
 if(/spawn_agent|send_message|wait_agent|followup_task|list_agents|close_agent/.test(name))return ['plan','Coordinating agents'];
 if(/search|web|read_file/.test(name)||/tools\.web__run/.test(code))return ['library','Looking up references'];
 if(/exec_command|shell|bash|exec$/.test(name)){
 const input=code||String(p.arguments||'').slice(0,700);
 if(/\b(npm (run )?test|pytest|node --test|node [\w./-]*test\.|node --check)\b/i.test(input))return ['qa','Checking code'];
 if(/\b(Get-Content|rg |Get-ChildItem|readFileSync|Select-String)\b/i.test(input))return ['library','Inspecting files'];
 return ['build','Using development tools'];
 }
 if(/browser|cua_repl/.test(name))return ['qa','Using computer tools'];
 return ['build','Using a tool'];
}
function mark(a,at,station,label,state='working'){
 if(at<a.at)return;
 const prior=a.events[0];
 if(!prior||prior.label!==label||at-prior.at>15000){
 a.events.unshift({at,label,station});a.events.length=Math.min(a.events.length,16);
 }
 Object.assign(a,{at,station,label,state});
}
function consume(a,record){
 const at=Date.parse(record.timestamp),p=record.payload;
 if(!p||!Number.isFinite(at)||at<a.at)return;
 if(record.type==='event_msg'){
 switch(p.type){
 case 'task_started':case 'turn_started':return mark(a,at,'plan','Turn started');
 case 'turn_aborted':case 'task_aborted':return mark(a,at,'rest','Interrupted','idle');
 case 'task_complete':case 'turn_complete':case 'turn_completed':return mark(a,at,'rest','Turn ended','idle');
 case 'exec_approval_request':case 'apply_patch_approval_request':return mark(a,at,'plan','Awaiting approval','waiting');
 case 'collab_agent_spawn_end':return mark(a,at,'plan','Delegated work');
 case 'token_count':if(a.state==='working')a.at=at;break;
 }
 }
 if(record.type==='response_item'){
 if(['function_call','custom_tool_call'].includes(p.type))return mark(a,at,...activity(p));
 if(['function_call_output','custom_tool_call_output'].includes(p.type)&&a.state!=='idle'){
 // A tool returning does not mean the task or turn has completed.
 a.at=at;
 if(a.state==='waiting')mark(a,at,'plan','Turn in progress');
 }
 }
}
function snapshot(agents,now=Date.now()){
 return agents.filter(a=>a&&a.at&&now-a.at<day).map(a=>{
 const silent=now-a.at;
 if(a.state!=='idle'&&silent>180000)return {...a,state:'stale',station:'rest',label:'No recent signal'};
 if(a.state==='working'&&a.station!=='plan'&&silent>30000)return {...a,station:'plan',label:'Turn in progress'};
 return a;
 }).sort((a,b)=>b.at-a.at);
}
function observe(root,send){
 const files=new Map(),pending=new Set();
 let last='',health='Watching',watcher,nextScan=0;
 function queue(file){
 if(!/^\d{4}[\\/]\d\d[\\/]\d\d[\\/]rollout-[\w.-]+\.jsonl$/i.test(file))return;
 pending.add(file);
 }
 function scan(){
 const months=fs.readdirSync(root,{withFileTypes:true}).filter(d=>d.isDirectory()&&/^\d{4}$/.test(d.name));
 for(const y of months)for(const m of fs.readdirSync(path.join(root,y.name),{withFileTypes:true})){
 if(!m.isDirectory()||!/^\d\d$/.test(m.name))continue;
 for(const d of fs.readdirSync(path.join(root,y.name,m.name),{withFileTypes:true})){
 if(!d.isDirectory()||!/^\d\d$/.test(d.name))continue;
 const rel=path.join(y.name,m.name,d.name);
 for(const f of fs.readdirSync(path.join(root,rel),{withFileTypes:true}))if(f.isFile())queue(path.join(rel,f.name));
 }
 }
 }
 function read(rel){
 const file=path.join(root,rel),stat=fs.lstatSync(file);
 if(!stat.isFile()||stat.mtimeMs<Date.now()-day){files.delete(rel);return}
 let f=files.get(rel);
 if(f&&f.size===stat.size&&f.modified===stat.mtimeMs)return;
 if(!fs.realpathSync(file).toLowerCase().startsWith(fs.realpathSync(root).toLowerCase()+path.sep))return;
 const fd=fs.openSync(file,'r');
 try{
 if(!f||stat.size<f.size||f.ino!==stat.ino){
 // Inspect the session header before processing any records.
 const header=Buffer.alloc(Math.min(1024*1024,stat.size));
 let used=0,stop=-1;
 while(used<header.length&&stop<0){
 const n=fs.readSync(fd,header,used,Math.min(8192,header.length-used),used);
 if(!n)break;
 stop=header.subarray(used,used+n).indexOf(10);if(stop>=0)stop+=used;used+=n;
 }
 if(stop<0)return;
 const meta=JSON.parse(header.toString('utf8',0,stop));
 const agent=meta.type==='session_meta'&&identify(meta.payload);
 f={agent,ino:stat.ino,size:0,pos:stop+1};files.set(rel,f);
 if(stat.size-f.pos>8*1024*1024){f.pos=stat.size-8*1024*1024;f.skip=true}
 }
 if(f.agent){
 const chunk=Buffer.alloc(65536);
 let start=f.pos,parts=[],length=0;
 while(start<stat.size){
 const n=fs.readSync(fd,chunk,0,Math.min(chunk.length,stat.size-start),start);
 if(!n)break;
 let i=0;
 while(i<n){
 let end=chunk.subarray(i,n).indexOf(10);const done=end!==-1;end=done?i+end:n;
 length+=end-i;
 if(!f.skip&&length<=maxLine)parts.push(Buffer.from(chunk.subarray(i,end)));
 if(done){
 if(!f.skip&&length<=maxLine){
 const line=Buffer.concat(parts).toString('utf8');
 if(/"type":"(?:event_msg|response_item)"/.test(line)&&/"type":"(?:task_started|turn_started|turn_aborted|task_aborted|task_complete|turn_complete|turn_completed|exec_approval_request|apply_patch_approval_request|collab_agent_spawn_end|token_count|function_call|custom_tool_call|function_call_output|custom_tool_call_output)"/.test(line)){
 try{consume(f.agent,JSON.parse(line))}catch{}
 }
 }
 parts=[];length=0;f.skip=false;f.pos=start+end+1;
 }
 i=end+1;
 }
 start+=n;
 }
 }
 f.modified=stat.mtimeMs;f.size=stat.size;
 }finally{fs.closeSync(fd)}
 }
 function tick(){
 if(Date.now()>=nextScan){
 try{
 if(!watcher){
 try{watcher=fs.watch(root,{recursive:true},(_,name)=>{if(name)queue(name)});
 watcher.on('error',()=>{watcher?.close();watcher=null})}catch{}
 }
 scan();health=watcher?'Watching':'Polling';
 }catch{health='Folder unavailable'}
 nextScan=Date.now()+(watcher?30000:5000);
 }
 for(const rel of pending){
 try{read(rel)}catch(e){if(e.code==='ENOENT')files.delete(rel);else health='Partial access'}
 }
 pending.clear();
 const agents=snapshot([...files.values()].map(f=>f.agent));
 const payload={health,agents};
 const json=JSON.stringify(payload);
 if(json!==last){last=json;send(payload)}
 }
 tick();const timer=setInterval(tick,900);
 return ()=>{clearInterval(timer);watcher?.close()};
}
if(parentPort)observe(workerData?.root||path.join(process.env.CODEX_HOME||path.join(os.homedir(),'.codex'),'sessions'),value=>parentPort.postMessage(value));
module.exports={observe,identify,consume,snapshot};
