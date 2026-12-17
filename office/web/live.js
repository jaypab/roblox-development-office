'use strict';
let liveData={health:'Starting',agents:[]},focusId='';
const stations={
 plan:['Briefing','#f0b066','<rect x="29" y="8" width="84" height="42" rx="4" fill="#547568"/><path d="M36 14h70v30H36z" fill="#fff5df"/><path fill="#e68e60" d="M41 19h14v12H41zM81 29h13v10H81z"/><path fill="#84b7a0" d="M62 25h13v12H62zM96 17h7v7h-7z"/><path d="M46 39h10m12-21h18" stroke="#a99d86" stroke-width="3"/>'],
 library:['Library','#7baf96','<path fill="#83563c" d="M26 10h89v42H26z"/><path fill="#614635" d="M32 14h76v34H32z"/>'+Array.from({length:10},(_,i)=>'<rect x="'+(34+i*7)+'" y="'+(18+(i%4)*3)+'" height="'+(30-(i%4)*3)+'" width="6" rx="1" fill="'+['#73b6a1','#fce2aa','#bc704b','#92b5c9'][i%4]+'"/>').join('')],
 build:['Workbench','#87aacd','<rect x="31" y="7" width="78" height="42" rx="5" fill="#354943"/><path d="M40 17h36m-30 7h20m-18 7h32m-38 7h13" stroke="#8de1bf" stroke-width="3"/><path d="M80 17h12m-21 7h20m-5 7h13" stroke="#f4b776" stroke-width="3"/><path fill="#506459" d="M65 48h11v6H65z"/>'],
 studio:['Studio','#b995cb','<rect x="31" y="7" width="78" height="43" rx="5" fill="#354943"/><path d="M70 12l16 8-16 8-16-8z" fill="#ffe7bb"/><path d="M54 20l16 8v16l-16-8z" fill="#de875f"/><path d="M86 20l-16 8v16l16-8z" fill="#ffba7c"/>'],
 qa:['Testing','#d78e79','<rect x="41" y="4" width="56" height="48" rx="4" fill="#6d8a7b"/><rect x="45" y="8" width="48" height="40" fill="#fff8eb"/><path d="M53 18l3 3 6-7m-9 16 3 3 6-7m-9 14h6" fill="none" stroke="#348361" stroke-width="3"/><path d="M67 19h18m-18 11h15m-15 10h10" stroke="#abb6a3" stroke-width="3"/>'],
 rest:['Break room','#e5ac70','<path fill="#548969" d="M41 36Q12 33 16 9q21 4 25 22Q39 6 58 4q5 18-13 32Q60 18 68 24q-4 16-27 12"/><path fill="#ba704b" d="M26 33h31l-5 20H31z"/><path d="M99 32q20 0 4 15" fill="none" stroke="#82604b" stroke-width="5"/><rect x="81" y="28" width="23" height="24" rx="6" fill="#fef9ed" stroke="#82604b" stroke-width="2"/><path d="M86 22q-6-4 0-12m10 12q-6-4 1-12" fill="none" stroke="#b99976" stroke-width="3"/>']
};
function stationTile([id,[label,color,art]]){
 return '<div class="station" id="station-'+id+'"><b>'+label+'</b><svg viewBox="0 0 140 90" aria-hidden="true"><ellipse cx="70" cy="81" rx="63" ry="7" fill="#68482920"/><path d="M12 55h116v26H12z" fill="#925d40"/><path d="M17 61h106v15H17z" fill="'+color+'"/><path d="M70 61v15" stroke="#584437" opacity=".45"/><path d="M12 43h116l10 11H2z" fill="#edbb83"/><rect x="2" y="53" width="136" height="7" rx="3" fill="#b97d50"/>'+art+'</svg></div>';
}
function chef(a){
 const child=!!a.parent;
 return '<svg viewBox="0 0 64 82" aria-hidden="true"><ellipse cx="32" cy="77" rx="25" ry="4" fill="#58463238"/><g stroke="#2b3935" stroke-width="2.3" stroke-linejoin="round"><g class="stride"><rect x="19" y="65" width="11" height="12" rx="4" fill="#364439"/><rect x="34" y="65" width="11" height="12" rx="4" fill="#364439"/></g><g class="body"><rect x="10" y="48" width="44" height="16" rx="8" fill="#ffcc93"/><rect x="16" y="43" width="32" height="26" rx="8" fill="'+(child?'#668fce':'#247357')+'"/><path d="M24 48h16v19H24z" fill="#fff3db"/><circle cx="32" cy="58" r="2" fill="#394139"/><rect x="11" y="16" width="42" height="34" rx="15" fill="'+(child?'#bc815d':'#ffc08b')+'"/><path d="M12 34V18h41v16l-6-9H17z" fill="#674232"/><path d="M13 23v-6C0 9 14-2 23 6Q32-4 41 6C52-2 64 10 51 17v6Z" fill="#fffdf4"/><path d="M14 18h36" stroke="#d5cdba"/><path d="M23 32v3m18-3v3m-13 5q4 4 8 0" stroke-linecap="round" fill="none"/></g></g></svg>';
}
function mountLive(){
 if(!$('#floor')){
 view.innerHTML=title('Observed on this PC · Roblox workspaces · Last 24 hours','<select id="follow" aria-label="Session to follow"></select>')+
 '<div class="split liveSplit"><section class="card"><div class="between cap"><h2 id="liveName">Codex</h2><span class="tag" id="health"></span></div><div id="floor">'+Object.entries(stations).map(stationTile).join('')+'</div><div class="pad" id="cast"></div></section><section class="card">'+head('Session timeline')+'<div id="signals"></div></section></div><p class="sub spacer">Each chef represents one observed thread. Stations reflect tool categories inferred locally. A turn ending doesn’t certify a task. No recent signal means the thread has been quiet for three minutes.</p>';
 $('#follow').onchange=e=>{focusId=e.target.value;paintLive()};
 }
 paintLive();
}
function receiveLive(info){liveData=info;if(page==='live'&&!stopped&&$('#floor'))paintLive()}
const short=a=>a.id.slice(0,5);
function paintLive(){
 const {agents,health}=liveData,byId=new Map(agents.map(a=>[a.id,a]));
 const root=a=>{const seen=new Set();while(a.parent&&byId.has(a.parent)&&!seen.has(a.id)){seen.add(a.id);a=byId.get(a.parent)}return a};
 const roots=agents.filter(a=>root(a)===a),select=$('#follow');
 const choices=options([['','Follow latest activity'],...roots.map(a=>[a.id,a.scope+' · '+short(a)])]);
 if(select.innerHTML!==choices)select.innerHTML=choices;
 if(!byId.has(focusId))focusId='';
 select.value=focusId;
 const lead=focusId?byId.get(focusId):agents.length?root(agents[0]):null;
 const group=lead?agents.filter(a=>root(a)===lead).sort((a,b)=>Number(!!a.parent)-Number(!!b.parent)||a.id.localeCompare(b.id)):[];
 $('#health').textContent=health;
 $('#health').className='tag '+(['Watching','Polling'].includes(health)?'active':'failed');
 $('#liveName').textContent=lead?lead.scope+' · '+short(lead):'Waiting for a session';
 const floor=$('#floor'),occupied={};
 for(const el of floor.querySelectorAll('.walker'))if(!group.some(a=>a.id===el.dataset.id))el.remove();
 for(const key of Object.keys(stations))$('#station-'+key).classList.toggle('lit',group.some(a=>a.station===key&&a.state==='working'));
 const name=a=>a.parent?cap(a.role)+' '+short(a):'Codex';
 for(const a of group){
 const slot=Object.keys(stations).indexOf(a.station);
 const n=occupied[slot]||0;occupied[slot]=n+1;
 let el=$('#walker-'+a.id);
 if(!el){
 el=document.createElement('div');el.className='walker';el.id='walker-'+a.id;el.dataset.id=a.id;el.innerHTML=chef(a)+'<b>'+esc(name(a))+'</b>';floor.append(el);
 }
 if(el.dataset.station!==a.station){
 el.dataset.station=a.station;el.classList.add('walking');
 clearTimeout(el.walk);el.walk=setTimeout(()=>el.classList.remove('walking'),1050);
 }
 el.classList.toggle('busy',a.state==='working');
 const number=group.filter(b=>b.station===a.station).length;
 const offset=number===1?0:(n-(number-1)/2)*Math.min(10,22/(number-1));
 el.style.left=((slot%3+.5)*100/3+offset)+'%';
 el.style.top=(Math.floor(slot/3)*50+34+(n%2)*5)+'%';
 el.title=name(a)+' · '+a.label;
 }
 $('#cast').innerHTML=group.map(a=>'<div class="between castline"><div><b>'+esc(name(a))+'</b><div class="sub">'+esc(a.label)+' · '+esc(stations[a.station][0])+'</div></div>'+tag(a.state)+'</div>').join('')||'<p>Start a Codex turn in Kitchen Office or a Roblox workspace to see it here. Simulation data stays separate.</p>';
 $('#signals').innerHTML=group.flatMap(a=>a.events.map(e=>({...e,who:name(a)}))).sort((a,b)=>b.at-a.at).slice(0,9).map(e=>'<div class="row"><div class="grow"><b>'+esc(e.label)+'</b><div class="sub">'+esc(e.who)+' · '+esc(stations[e.station][0])+'</div></div><time>'+new Date(e.at).toLocaleTimeString()+'</time></div>').join('')||empty('No recent activity.');
}
