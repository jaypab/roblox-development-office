-- Bone names come from the supplied Animal Pack rigs, normalized in Studio.
local quadruped={
 Root='joint1',Body='joint7',Head='joint9',Tail={'joint17','joint18'},
 Legs={{'joint11','joint12',0},{'joint24','joint25',math.pi},{'joint2','joint3',math.pi},{'joint19','joint20',0}},
}
local winged={
 Root='joint1',Body='joint12',Head='joint14',Tail={'joint16','joint17','joint18'},
 Wings={'joint30','joint33'},
 Legs={{'joint7','joint8',0},{'joint24','joint25',math.pi},{'joint2','joint3',math.pi},{'joint19','joint20',0}},
}
local function profile(base,options)
 local result=table.clone(base) for k,v in options do result[k]=v end return result
end
return {
 Cat=profile(quadruped,{Cadence=2.2,Stride=24,Knee=24,TailSwing=7}),
 Wolf=profile(quadruped,{Cadence=2.1,Stride=27,Knee=28,TailSwing=5}),
 Lion=profile(quadruped,{Cadence=1.85,Stride=23,Knee=24,TailSwing=6}),
 Bear=profile(quadruped,{Cadence=1.5,Stride=18,Knee=21,TailSwing=3}),
 Bunny=profile(quadruped,{Cadence=2.25,Stride=20,Knee=25,Hop=true,Tail={},
  Legs={{'joint11','joint12',math.pi},{'joint24','joint25',math.pi},{'joint2','joint3',0},{'joint19','joint20',0}}}),
 GRIFFIN=profile(winged,{Cadence=1.8,Stride=23,Knee=25,TailSwing=5,WingSwing=3}),
 CLASSICDRAGON=profile(winged,{Cadence=1.55,Stride=21,Knee=24,TailSwing=7,WingSwing=5}),
 ['T-Rex']={Root='root',Body='Spine_1',Head='Neck',Jaw='Jaw_1',
  Tail={'Tail_1','Tail_2','Tail_3','Tail_4'},Arms={'L_Shoulder','R_Shoulder'},
  Legs={{'L_Leg','L_Knee',0},{'R_Leg','R_Knee',math.pi}},
  Cadence=1.65,Stride=25,Knee=28,TailSwing=4,Biped=true},
 Chupacabra={Body='joint7',Head='joint9',ExternalWalk=true},
}
