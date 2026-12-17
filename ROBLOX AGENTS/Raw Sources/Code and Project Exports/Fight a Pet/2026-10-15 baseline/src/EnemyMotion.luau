-- Authored procedural @Idle / @Walk replacements for the imported skeleton families.
-- Only Bone.Transform is changed; rest poses and mesh geometry are preserved.
local Motion={}
local families={
 ['105123564900536']='Quadruped',['119633799371557']='Quadruped',['116245363105425']='Quadruped',
 ['129201488277568']='Fantasy',['75162269191521']='Winged',['89517524310155']='Dinosaur',
 ['138876818343982']='Bird',['76351241713292']='Bird',['86907797531617']='Flying',
 ['83727818424239']='Fish',['101166563162686']='Fish',['135431336555966']='Fish',
 ['125786319812990']='Serpent',['132786705856863']='Serpent',['107476263866146']='Serpent',
 ['98981487547385']='Tentacle',['125057486164961']='Tentacle',['79656124742768']='Tentacle',
 ['129265854312493']='Biped',['102314204570385']='Snail',['103049401799532']='Insect',
 ['118740763274231']='Fish',['112609143900072']='Flying',
}
function Motion.Create(model)
 local bones={} local order={}
 for _,b in model:GetDescendants() do if b:IsA('Bone') then
  bones[b.Name]={Bone=b,Axes=model:GetPivot():ToObjectSpace(b.WorldCFrame).Rotation}
  table.insert(order,b.Name)
 end end
 local family='Quadruped'
 for _,a in model:GetDescendants() do if a:IsA('Animation') and a.Name:lower():gsub('^@','')=='walk' then family=families[a.AnimationId:match('%d+')] or family end end
 if bones.Hips then family='Biped' elseif bones.root and bones.Spine_1 then family='Dinosaur' end
 return {Bones=bones,Order=order,Family=family,Root=order[1],Phase=0}
end
function Motion.Sample(rig,time,walking)
 local out={} local wave=math.sin(time*1.6) local phase=time*(rig.Family=='Snail' and 1 or 2)*math.pi*2
 local idle=1-walking
 local function r(name,x,y,z,dy)
  if name and rig.Bones[name] then out[name]=CFrame.new(0,dy or 0,0)*CFrame.Angles(math.rad(x or 0),math.rad(y or 0),math.rad(z or 0)) end
 end
 r(rig.Root,.65*wave*idle,0,.7*math.sin(phase)*walking)
 local f=rig.Family
 if f=='Fish' or f=='Serpent' or f=='Tentacle' or f=='Snail' or f=='Insect' then
  for i,name in rig.Order do
   if name~=rig.Root then
    local a=math.sin((f=='Snail' and time*2 or phase)-i*.55)
    if f=='Tentacle' then r(name,a*(1.4*idle+6*walking),0,a*(1.2*idle+4*walking))
    elseif f=='Insect' then r(name,0,0,a*(2*idle+16*walking))
    elseif f=='Snail' then r(name,a*(.8*idle+2*walking),a*(1.5*idle+3*walking),0)
    else r(name,0,a*(.8*idle+5*walking),.4*a*idle) end
   end
  end
 elseif f=='Biped' then
  r('Spine',1.4*wave*idle+math.sin(phase*2)*walking,0,0)
  r('Head',wave*1.8*idle,math.sin(time*.7)*2*idle,0)
  for i,side in {'Left','Right'} do
   local swing=math.sin(phase+(i-1)*math.pi)
   r(side..'UpLeg',swing*23*walking,0,0) r(side..'Leg',math.max(0,-swing)*25*walking,0,0)
   r(side..'Arm',-swing*14*walking,0,0) r(side..'ForeArm',-math.max(0,swing)*8*walking,0,0)
  end
 elseif f=='Dinosaur' and rig.Bones.root then
  r('Spine_1',1.2*wave*idle+math.sin(phase*2)*walking,0,0)
  r('Neck',wave*1.7*idle,0,0)
  for i,side in {'L','R'} do local swing=math.sin(phase+(i-1)*math.pi)
   r(side..'_Leg',swing*23*walking,0,0) r(side..'_Knee',math.max(0,-swing)*25*walking,0,0)
   r(side..'_Shoulder',-swing*7*walking,0,0)
  end
  for i=1,4 do r('Tail_'..i,0,math.sin(time*1.4-i*.5)*(1.4*idle+4*walking),0) end
 else
  -- Numbered imported quadruped, bird and winged skeletons share paired limb chains.
  local winged=(f=='Winged' or f=='Fantasy') and rig.Bones.joint13~=nil and rig.Bones.joint12~=nil
  local legs=winged and {{'joint2','joint3',0},{'joint19','joint20',math.pi},{'joint7','joint8',math.pi},{'joint24','joint25',0}}
   or {{'joint2','joint3',0},{'joint19','joint20',math.pi},{'joint11','joint12',math.pi},{'joint24','joint25',0}}
  if f=='Bird' or f=='Flying' then legs={{'joint2','joint3',0},{'joint24','joint25',math.pi},{'joint21','joint22',math.pi},{'joint3','joint4',0}} end
  for _,leg in legs do local a=math.sin(phase+leg[3])
   r(leg[1],a*22*walking,0,0) r(leg[2],math.max(0,-a)*23*walking,0,0)
  end
  local body=winged and 'joint12' or 'joint7'
  if rig.Bones[body] and not (f=='Bird' or f=='Flying') then r(body,1.2*wave*idle+math.sin(phase*2)*walking,0,0) end
  local head=winged and 'joint14' or 'joint9' r(head,1.5*wave*idle,2*math.sin(time*.7)*idle,0)
  for i,name in {'joint17','joint18'} do r(name,0,math.sin(time*1.3-i*.5)*(1.4*idle+4*walking),0) end
  if f=='Winged' or f=='Flying' or f=='Bird' then
   local wings=f=='Winged' and {'joint30','joint33'} or {'joint13','joint17','joint7','joint21'}
   for i,name in wings do r(name,0,0,(i%2==0 and 1 or -1)*math.sin(time*(walking>.5 and 7 or 1.4))*(2*idle+7*walking)) end
  end
  -- Unusual numbered dinosaur rigs still receive a gentle distributed gait.
  if f=='Dinosaur' then for i,name in rig.Order do if name~=rig.Root and not out[name] then r(name,math.sin(phase-i*.5)*3*walking,.6*wave*idle,0) end end end
 end
 return out
end
return Motion
