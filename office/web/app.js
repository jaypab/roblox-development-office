'use strict';
const $=s=>document.querySelector(s), view=$('#view'), modal=$('dialog');
const paths={
chef:'M6 16v-3a5 5 0 1 1 2-9 5 5 0 0 1 8 0 5 5 0 1 1 2 9v3M6 17h12v4H6z',
home:'M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z',
agents:'M14 21v-2a6 5 0 0 0-12 0v2M8 3a4 4 0 1 0 .01 0M16 4q7 4 0 8m1 3q5 1 5 6',
projects:'M2 6V4h7l3 3h10v13H2zM2 10h20',
tasks:'M9 4H4v18h16V4h-5M9 2h6v5H9zM8 14l3 3 5-6',
reviews:'M21 11a9 9 0 1 1-5-7M8 11l4 4 10-11',
activity:'M2 12h5l3-9 4 18 3-9h5',
reports:'M4 20V10m8 10V4m8 16v-7',
plus:'M5 12h14M12 5v14',close:'M5 5l14 14M19 5L5 19',arrow:'M4 12h16m-6-6 6 6-6 6',
knowledge:'M12 6Q7 3 2 5v14q5-2 10 1 5-3 10-1V5q-5-2-10 1v14',
clock:'M12 3a9 9 0 1 0 .01 0M12 7v5l3 2'};
const icon=n=>'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="'+paths[n]+'"/></svg>';
$('#mark').innerHTML=icon('chef');
const esc=x=>String(x??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
paths.live=paths.chef;
const names={live:'Live Office',home:'Command Center',agents:'Agent Directory',projects:'Projects',tasks:'Tasks',reviews:'Reviews',activity:'Activity',reports:'Reports',knowledge:'Knowledge'};
let data,page='live',stream,stopped=false,filter='',query='',timer;
const roles=['Head Chef','Sous Chef','Line Cook','Prep Cook'];
const colors=['#ffce86','#a3d9c3','#b8cafa','#e7bceb','#bcdadf','#f8c0a1','#cadd9f'];
const agent=id=>data.agents.find(a=>a.id===id), project=id=>data.projects.find(p=>p.id===id), task=id=>data.tasks.find(t=>t.id===id);
const count=s=>data.tasks.filter(t=>t.state===s).length;
const current=a=>data.tasks.find(t=>t.agent===a.id&&t.state==='running');
const cap=s=>s[0].toUpperCase()+s.slice(1);
const tag=s=>'<span class="tag '+esc(s)+'">'+esc(cap(s))+'</span>';
const time=t=>new Date(t).toLocaleString(undefined,{month:'short',day:'numeric',hour:'numeric',minute:'2-digit'});
const btn=(s,action,primary=false)=>'<button class="btn '+(primary?'primary':'')+'" data-do="'+action+'">'+s+'</button>';
const link=(s,action)=>'<button class="link" data-do="'+action+'">'+s+' →</button>';
const head=(s,right='')=>'<div class="between cap"><h2>'+esc(s)+'</h2>'+right+'</div>';
const title=(sub,action='')=>'<div class="title"><div><h1>'+names[page]+'</h1><p>'+sub+'</p></div>'+action+'</div>';
const empty=s=>'<div class="empty">'+s+'</div>';
const details=rows=>'<dl>'+rows.map(([k,v])=>'<dt>'+k+'</dt><dd>'+esc(v||'—')+'</dd>').join('')+'</dl>';
function avatar(a){
 const j=(a.id-1)%7,bg=colors[j],skin=['#df9562','#f4b986','#a7664d','#f4bf93','#c18359','#efaf73','#bd7750'][j];
 return '<span class="avatar" style="background:'+bg+'"><svg viewBox="0 0 48 48"><path fill="#25463d" d="M6 40Q24 24 42 40Q24 56 6 40"/><path fill="'+skin+'" d="M19 29h10v8q-5 6-10 0zM11 20q0-14 13-14t13 14v5q-2 10-13 10T11 25z"/><path fill="#392c29" d="'+(j%2?'M10 26Q2 6 22 5Q44 3 38 26L30 14Q23 24 10 20Z':'M11 26Q5 7 17 8Q37 0 39 15L37 26L33 16Q23 21 14 17Z')+'"/><g fill="#352a23"><circle cx="19" cy="23" r="1.5"/><circle cx="29" cy="23" r="1.5"/></g><path d="M21 28q3 3 6 0" fill="none" stroke="#632e24" stroke-linecap="round"/>'+(j%3===0?'<path d="M13 16v-4Q4 4 17 4Q24-4 31 4Q44 4 35 12v4z" fill="white" stroke="#bec7c3"/>':'')+(j===2||j===4?'<path d="M14 21h9v5h-9zM25 21h9v5h-9zM23 23h2" stroke="#202e30" fill="none"/>':'')+'</svg><i style="background:'+(current(a)?'#36b47b':'#a1aca8')+'"></i></span>';
}
function stats(){
 let running=count('running'),n=data.agents.length;
 return '<div class="stats">'+[['Agents',n,running+' busy · '+(n-running)+' idle','agents','agents'],['Running tasks',running,count('queued')+' queued','activity','tasks:running'],['Awaiting review',count('review'),'Pending approval','clock','reviews'],['Completed',count('completed'),'Accepted tasks','reviews','tasks:completed']].map(([s,v,n,i,a])=>'<button class="stat" data-do="'+a+'"><div class="symbol">'+icon(i)+'</div><span>'+s+'</span><strong>'+v+'</strong><small>'+n+'</small></button>').join('')+'</div>';
}
function node(a){
 return '<button class="node '+(a.id===1?'head':'')+'" data-do="agent:'+a.id+'">'+avatar(a)+'<b>'+esc(a.name)+'</b><small>'+esc(a.role)+'</small><small>'+esc(a.department)+'</small>'+tag(current(a)?'active':'idle')+'</button>';
}
function feed(events){
 return '<div class="feed">'+(events.map(e=>'<div class="entry"><span class="dot">'+icon(e.kind.includes('agent')?'agents':e.kind.includes('approved')?'reviews':e.kind.includes('started')?'activity':'tasks')+'</span><div><b>'+esc(e.kind.split('.').map(cap).join(' '))+'</b><p>'+esc(e.detail)+'</p><div class="time">'+esc(e.agent?agent(e.agent).name+' · ':'')+time(e.at)+'</div>'+(e.task?link('Task #'+e.task,'task:'+e.task):'')+'</div></div>').join('')||empty('No activity yet.'))+'</div>';
}
function rows(tasks){
 return tasks.map(t=>'<button class="row" data-do="task:'+t.id+'">'+avatar(agent(t.agent))+'<div class="grow"><b>'+esc(t.title)+'</b><div class="sub">'+esc(project(t.project).name)+' · '+esc(agent(t.agent).name)+(t.due?' · Due '+esc(t.due):'')+'</div></div><small>'+esc(t.priority)+'</small>'+tag(t.state)+'</button>').join('')||empty('No matching tasks.');
}
const newTask=btn(icon('plus')+'New task','new',true);
function home(){
 let a=data.agents.slice(0,7);
 return title('Your simulated team and its latest assignments.',newTask)+stats()+'<div class="split"><section class="card">'+head('Kitchen hierarchy',link('All agents','agents'))+'<div class="tree">'+node(a[0])+'<div class="branch">'+a.slice(1,4).map(node).join('')+'</div>'+a.slice(4).map(node).join('')+'</div>'+(data.agents.length>7?'<div class="pad">'+link('View '+(data.agents.length-7)+' additional reports','agents')+'</div>':'')+'</section><section class="card">'+head('Recent activity',link('View all','activity'))+feed(data.events.slice(0,4))+'</section></div><div class="card spacer">'+head('Open assignments',link('All tasks','tasks'))+rows(data.tasks.filter(t=>t.state!=='completed').slice(0,6))+'</div>';
}
function roster(){
 return title('Simulated identities only. No models or tools are connected.',btn(icon('plus')+'Register agent','register',true))+'<div class="grid">'+data.agents.map(a=>'<button class="card tile" data-do="agent:'+a.id+'"><div class="between">'+avatar(a)+tag(current(a)?'active':'idle')+'</div><h2>'+esc(a.name)+'</h2>'+esc(a.role)+' · '+esc(a.department)+'<p>'+esc(a.specialty)+'</p><p>Reports to '+esc(agent(a.supervisor)?.name||'You')+'</p><p>'+esc(current(a)?.title||'No running assignment')+'</p></button>').join('')+'</div>';
}
function catalog(){
 return title('Read-only vault references · All assignments are simulated.',newTask)+'<div class="grid">'+data.projects.map(p=>'<button class="card tile" data-do="project:'+p.id+'"><div class="between">'+icon('projects')+tag('read-only')+'</div><h2>'+p.name+'</h2><p>'+esc(p.phase)+'</p><p>'+p.docs.length+' references · '+data.tasks.filter(t=>t.project===p.id&&t.state!=='completed').length+' open tasks</p><p>'+esc(p.warning)+'</p></button>').join('')+'</div>';
}
const options=(arr,chosen)=>arr.map(([id,label])=>'<option value="'+esc(id)+'" '+(String(chosen)===String(id)?'selected':'')+'>'+esc(label)+'</option>').join('');
const pairs=arr=>arr.map(x=>[x.id,x.name]);
function results(){
 const match=s=>s.toLowerCase().includes(query.toLowerCase());
 if(page==='knowledge')return data.projects.flatMap(p=>p.docs.filter(d=>match(p.name+' '+d)).map(d=>'<a class="row" href="'+esc(p.uri+encodeURIComponent(d))+'">'+icon('knowledge')+'<div class="grow">'+esc(d)+'<div class="sub">'+p.name+' · Open in Obsidian</div></div>'+icon('arrow')+'</a>')).join('')||empty('No indexed references match.');
 if(page==='activity')return feed(data.events.filter(e=>match([e.kind,e.detail,agent(e.agent)?.name,project(e.project)?.name].join(' '))));
 return rows(data.tasks.filter(t=>(!filter||t.state===filter)&&match([t.title,agent(t.agent).name,project(t.project).name].join(' '))));
}
function list(){
 const tasks=page==='tasks';
 return title(tasks?'Track delegated work from assignment through acceptance.':page==='activity'?'Recorded simulation events, newest first.':'Search curated vault titles. Links require Obsidian on this computer.',tasks?newTask:'')+'<div class="actions"><input id="search" placeholder="Search '+page+'…" aria-label="Search" value="'+esc(query)+'">'+(tasks?'<select id="filter" aria-label="State">'+options(['','queued','running','review','completed','failed','escalated'].map(s=>[s,s?cap(s):'All states']),filter)+'</select>':'')+'</div><div id="results" class="card spacer">'+results()+'</div>';
}
function reports(){
 return title('Simulation only · No connected-agent productivity is measured.')+stats()+'<div class="card">'+head('Workload by agent')+data.agents.map(a=>{
 let ts=data.tasks.filter(t=>t.agent===a.id), n=s=>ts.filter(t=>t.state===s).length;
 return '<button class="row" data-do="agent:'+a.id+'">'+avatar(a)+'<div class="grow"><b>'+esc(a.name)+'</b><div class="sub">'+esc(a.department)+'</div></div>'+n('running')+' running · '+n('completed')+' accepted · '+n('failed')+' failed</button>';
 }).join('')+'</div><section class="card spacer">'+head('Department workload')+[...new Set(data.agents.map(a=>a.department))].map(d=>'<div class="row"><b class="grow">'+esc(d)+'</b>'+data.tasks.filter(t=>agent(t.agent).department===d&&t.state!=='completed').length+' open</div>').join('')+'</section>';
}
function render(){
 $('nav').innerHTML=Object.entries(names).map(([k,s])=>(k==='live'?'<small>Codex</small>':k==='home'?'<small>Simulation</small>':k==='activity'?'<small>Demo insights</small>':'')+'<button class="'+(page===k?'on':'')+'" data-do="'+k+'">'+icon(k)+s+(k==='reviews'&&count('review')?'<em>'+count('review')+'</em>':'')+'</button>').join('');
 $('#section').textContent=names[page];
 $('.mode').textContent=page==='live'?'Codex activity':'Simulation';
 $('.mode').classList.toggle('real',page==='live');
 if(page==='live'){mountLive();return}
 const focused=$('#search')===document.activeElement;
 view.innerHTML=({home,agents:roster,projects:catalog,tasks:list,activity:list,knowledge:list,reports,reviews:()=>title('Approve submitted work or return it for revision.')+'<div class="card">'+rows(data.tasks.filter(t=>t.state==='review'))+'</div>'})[page]();
 if(focused)$('#search')?.focus();
}
function show(s,html){
 modal.innerHTML=head(s,'<button data-do="close" aria-label="Close">'+icon('close')+'</button>')+html+'<p class="error" role="alert"></p>';
 if(!modal.open)modal.showModal();
 modal.scrollTop=0;
}
function profile(a){
 const ts=data.tasks.filter(t=>t.agent===a.id);
 show(a.name,details([['Position',a.role+' · '+a.department],['Specialty',a.specialty],['Supervisor',agent(a.supervisor)?.name||'You'],['Model','Simulator · no AI'],['Access','No tools or file access'],['Assignment',current(a)?.title||'Idle'],['Accepted',String(ts.filter(t=>t.state==='completed').length)]])+btn('Assign task','new:'+a.id,true)+'<h3 class="spacer">Assignments</h3>'+rows(ts));
}
function projectView(p){
 show(p.name,details([['Vault folder','01 - Game Projects/'+p.folder],['Phase',p.phase],['Readiness',p.warning],['Execution','Disabled · no workspace grants']])+btn('New task','draft:'+p.id,true)+'<h3 class="spacer">Open in Obsidian</h3>'+p.docs.map(d=>'<a class="row" href="'+esc(p.uri+encodeURIComponent(d))+'">'+esc(d)+'</a>').join('')+'<h3 class="spacer">Task history</h3>'+rows(data.tasks.filter(t=>t.project===p.id)));
}
const field=(label,key,html='',full=false)=>'<label class="'+(full?'full':'')+'">'+label+(html||'<input name="'+key+'" maxlength="100" required>')+'</label>';
const select=(k,arr,id)=>'<select required name="'+k+'">'+options(arr,id)+'</select>';
const memo=(k,required=false)=>'<textarea name="'+k+'" maxlength="1200" '+(required?'required':'')+'></textarea>';
const form=(url,html,s)=>'<form class="fields" data-url="'+url+'">'+html+'<button class="btn primary full">'+s+'</button></form>';
function draft(a,p){
 show('New simulated task',form('/tasks',field('Task title','title','',true)+field('Project','',select('project',pairs(data.projects),p))+field('Assign to','',select('agent',pairs(data.agents),a||5))+field('Priority','',select('priority',['Normal','High','Low'].map(s=>[s,s])))+field('Due date','', '<input name="due" type="date">')+field('Prerequisite','',select('dependency',[[0,'None'],...data.tasks.map(t=>[t.id,'#'+t.id+' '+t.title])]),true)+field('Expected deliverable and acceptance criteria','',memo('brief'),true),'Create task'));
 updateDeps();
}
function updateDeps(){
 const p=$('[name=project]')?.value;
 if(p)$('[name=dependency]').innerHTML=options([[0,'None'],...data.tasks.filter(t=>t.project===p).map(t=>[t.id,'#'+t.id+' '+t.title])]);
}
function register(){
 show('Register simulated agent',form('/agents',field('Name','name')+field('Specialty','specialty')+field('Role','',select('role',roles.slice(1).map(s=>[s,s]),roles[2]))+field('Supervisor','',select('supervisor',[]))+field('Department','',select('department',[...new Set(data.agents.slice(1).map(a=>a.department))].map(s=>[s,s])),true),'Register agent')); supervisors();
}
function supervisors(){
 const r=$('[name=role]').value;
 $('[name=supervisor]').innerHTML=options(pairs(data.agents.filter(a=>roles.indexOf(a.role)===roles.indexOf(r)-1||r===roles[3]&&a.role===roles[1])));
}
let opened;
function taskView(t){
 opened={...t};
 const dep=task(t.dependency), a=agent(t.agent);
 const actions={queued:['start','assign','escalate'],running:['submit','fail','escalate'],review:['approve','reject'],failed:['retry','assign'],escalated:['retry','assign'],completed:[]}[t.state];
 const labels={start:'Start simulation',assign:'Reassign',submit:'Submit for review',fail:'Record failure',escalate:'Escalate',retry:'Requeue',approve:'Approve',reject:'Request revision'};
 show('#'+t.id+' · '+t.title,tag(t.state)+details([['Project',project(t.project).name],['Assigned to',a.name],['Priority',t.priority],['Due',t.due],['Brief',t.brief],['Prerequisite',dep?dep.title+' ('+dep.state+')':'None'],['Submission',t.submission]])+'<div class="actions">'+actions.map((k,i)=>btn(labels[k],'op:'+k,!i)).join('')+'</div><h3 class="spacer">Task activity</h3>'+feed(data.events.filter(e=>e.task===t.id)));
}
function operate(k){
 const url='/tasks/'+opened.id;
 if(['start','retry','approve'].includes(k))return save(url,{action:k,revision:opened.revision});
 show(cap(k)+' · '+opened.title,form(url,'<input type="hidden" name="action" value="'+k+'"><input type="hidden" name="revision" value="'+opened.revision+'">'+(k==='assign'?field('New assignee','',select('agent',pairs(data.agents.filter(a=>a.id!==opened.agent))),true):field(k==='submit'?'Simulated deliverable':'Reason','',memo('note',true),true)),'Confirm '+k));
}
function notify(s){clearTimeout(timer);$('#toast').textContent=s;$('#toast').style.display='block';timer=setTimeout(()=>$('#toast').style.display='none',3500)}
async function api(path,body){
 const r=await fetch('/api'+path,body?{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)}:{});
 const d=await r.json();if(!r.ok)throw Error(d.error);return d;
}
async function refresh(){const d=await api('/state');if(!data||d.version>=data.version){data=d;render()}}
function status(s,ready=false){$('#connection').textContent=s;$('.machine').classList.toggle('ready',ready)}
async function save(url,body){
 try{await api(url,body);modal.close();if(url==='/shutdown'){stopped=true;stream.close();$('nav').innerHTML='';$('#shutdown').hidden=true;status('Stopped');view.textContent='Office stopped. Double-click the launcher to reopen.';return}
 if(url==='/tasks'){page='tasks';query=filter=''}await refresh();notify('Saved locally')}
 catch(e){if(modal.open)$('.error').textContent=e.message;else notify(e.message)}
}
document.addEventListener('submit',e=>{e.preventDefault();const f=e.target;const b=f.querySelector('button');b.disabled=true;save(f.dataset.url,Object.fromEntries(new FormData(f))).finally(()=>b.disabled=false)});
document.addEventListener('input',e=>{if(e.target.id==='search'){query=e.target.value;$('#results').innerHTML=results()}});
document.addEventListener('change',e=>{if(e.target.id==='filter'){filter=e.target.value;$('#results').innerHTML=results()}if(e.target.name==='role')supervisors();if(e.target.name==='project')updateDeps()});
document.addEventListener('click',e=>{
 if(e.target.id==='menu')return $('aside').classList.toggle('open');
 $('aside').classList.remove('open');
 let a=e.target.closest('[data-do]')?.dataset.do;
 if(!a)return;
 const [k,id]=a.split(':');
 if(Object.hasOwn(names,k)){modal.close();page=k;query='';filter=id||'';render();window.scrollTo(0,0);return}
 ({agent:()=>profile(agent(+id)),project:()=>projectView(project(id)),task:()=>taskView(task(+id)),new:()=>draft(+id),draft:()=>draft(null,id),register,op:()=>operate(id),close:()=>modal.close(),stop:()=>save('/shutdown',{})})[k]?.();
});
$('#shutdown').onclick=()=>show('Stop local service?','<p>All saved simulation records will stay on this PC. Other office tabs will disconnect.</p><div class="actions spacer">'+btn('Stop service','stop',true)+btn('Cancel','close')+'</div>');
(async()=>{
 try{
 const token=location.hash.slice(1);history.replaceState(null,'','/');
 if(token)await api('/login',{token});
 await refresh();status('Local service online',true);
 stream=new EventSource('/api/events');
 stream.onmessage=()=>{if(!stopped)refresh().catch(()=>status('Reconnecting…'))};
 stream.addEventListener('live',e=>receiveLive(JSON.parse(e.data)));
 stream.onopen=()=>status('Local service online',true);stream.onerror=()=>{status('Reconnecting…');receiveLive({health:'Disconnected',agents:[]})};
 }catch{view.textContent='Open this office using the Windows launcher to sign in.';$('#shutdown').hidden=true}
})();
