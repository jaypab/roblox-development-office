'use strict';
const fs=require('node:fs'),os=require('node:os'),path=require('node:path'),assert=require('node:assert/strict');
const {spawn}=require('node:child_process');
const {once}=require('node:events');
const base=fs.mkdtempSync(path.join(os.tmpdir(),'kitchen-test-'));
const url='http://127.0.0.1:43829';
let child,cookie;
async function request(endpoint,body,status=200,origin=url){
 const r=await fetch(url+'/api/'+endpoint,{method:body?'POST':'GET',headers:{cookie:cookie||'',Origin:origin,'Content-Type':'application/json'},body:body?JSON.stringify(body):undefined});
 if(r.headers.has('set-cookie'))cookie=r.headers.get('set-cookie').split(';')[0];
 const obj=await r.json();assert.equal(r.status,status,endpoint+' '+JSON.stringify(obj).slice(0,120));return obj;
}
async function start(){
 child=spawn(process.execPath,[path.join(__dirname,'server.cjs')],{stdio:'inherit',windowsHide:true,env:{...process.env,OFFICE_DATA:base,OFFICE_PORT:'43829'}});
 for(let i=0;i<50;i++){
 await new Promise(r=>setTimeout(r,80));
 if(child.exitCode!==null)throw Error('Service exited');
 try{await fetch(url);break}catch{}
 }
 cookie='';
 await request('state',null,403);
 await request('login',{token:'bad'},403);
 const issued=Date.now(),mac=require('node:crypto').createHmac('sha256',fs.readFileSync(path.join(base,'owner.key'))).update('login/'+issued).digest('hex');
 await request('login',{token:issued+'.'+mac});
}
async function stop(){
 const exited=once(child,'exit');
 await request('shutdown',{});assert.equal((await exited)[0],0);
}
(async()=>{
 await start();
 const initial=await request('state');
 assert.equal(initial.projects.length,5);assert.equal(initial.agents.length,7);
 assert(initial.projects.every(p=>p.docs.length>0));
 await request('agents',{},403,'https://example.org');
 const events=await fetch(url+'/api/events',{headers:{cookie}});
 const reader=events.body.getReader();await reader.read();
 const a=await request('agents',{role:'Line Cook',department:'Development',supervisor:2,name:'Example',specialty:'Testing'});
 assert((await reader.read()).value.length);await reader.cancel();
 const attrs={project:'fap',agent:a.id,priority:'High',title:'Check it'};
 const t=await request('tasks',attrs);
 const t2=await request('tasks',{...attrs,dependency:t.id});
 const op=(id,revision,action,code=200)=>request('tasks/'+id,{action,revision,note:'Example'},code);
 await op(t2.id,1,'start',409);
 await op(t.id,1,'approve',409);
 await op(t.id,1,'start');
 await op(t.id,1,'submit',409);
 const t3=await request('tasks',attrs);
 await op(t3.id,1,'start',409);
 for(const [i,k] of ['submit','reject','start','fail','retry','escalate','retry','start','submit','approve'].entries())await op(t.id,i+2,k);
 await op(t2.id,1,'start');
 await request('tasks/'+t3.id,{action:'assign',agent:4,revision:1});
 const saved=await request('state');await stop();await start();
 assert.deepEqual(await request('state'),saved);await stop();
 console.log('PASS: local authentication, vault catalog, SSE, agents, dependencies, assignment, revisions, review, failure, recovery and SQLite restart');
})().catch(e=>{console.error(e);child?.kill();process.exitCode=1});
