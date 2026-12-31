local RunService = game:GetService("RunService")
local clips = script.Parent:WaitForChild("MovementClips")
local cache = {}
local walk02=require(script.Parent:WaitForChild("Walk02"))
local makeSprint=require(script.Parent:WaitForChild("Sprint09"))
local Jump03=require(script.Parent:WaitForChild("Jump03"))
local Slide03=require(script.Parent:WaitForChild("Slide03"))
local Slide03V3=require(script.Parent:WaitForChild("Slide03V3"))
local SpeedVault=require(script.Parent:WaitForChild("SpeedVault01"))
local SpeedVault2=require(script.Parent:WaitForChild("SpeedVault02"))
local LowVault=require(script.Parent:WaitForChild("LowVault01"))
local LowVaultFinal=require(script.Parent:WaitForChild("LowVault01Final"))

local function read(name)
 if cache[name] then return cache[name] end
 local source = clips:FindFirstChild(name)
 if not source then return end
 local frames = source:GetKeyframes()
 if #frames < 2 then return end
 table.sort(frames,function(a,b) return a.Time<b.Time end)
 local clip = {length=frames[#frames].Time,loop=source.Loop}
 for _,key in ipairs(frames) do
  local pose = {time=key.Time}
  for _,part in key:GetDescendants() do
   if part:IsA("Pose") then pose[part.Name]=part.CFrame end
  end
  if not pose.LowerTorso then return end
  table.insert(clip,pose)
 end
 cache[name]=clip
 return clip
end

-- Bind by driven part so both R15 joint formats use the same clips.
return function(character)
 local joints, links, last, from = {}, {}, {}, {}
 local humanoid=character:WaitForChild("Humanoid")
 local root=character:WaitForChild("HumanoidRootPart")
 local function bind(joint)
  local child,parent,c0,c1
  if joint:IsA("AnimationConstraint") then
   local a,b=joint.Attachment0,joint.Attachment1
   if a and b then parent,child,c0,c1=a.Parent,b.Parent,a.CFrame,b.CFrame end
  elseif joint:IsA("Motor6D") then
   parent,child,c0,c1=joint.Part0,joint.Part1,joint.C0,joint.C1
  end
  if not child or not parent or child.Parent~=character or parent.Parent~=character then return end
  joints[child.Name]=joint
  links[child.Name]={c0,c1:Inverse(),child}
 end
 local function refresh()
  for _,o in character:GetDescendants() do bind(o) end
 end
 refresh()
 local added=character.DescendantAdded:Connect(function(o)
  if o:IsA("Motor6D") or o:IsA("AnimationConstraint") then task.defer(bind,o) end
 end)
 local active,clip,clock,rate,blend,fade=nil,nil,0,1,1,.08
 local player={}
 local sprint
 local traversal
 local footAnchor
 -- Slide 03: slideFrom is what was playing when the slide began, slideOut counts the hand over after it
 local slider,slideFrom,slideOut
 local slideTilt,slideYaw,slideDir=0,0,nil
 local sliders={}
 local slideMod,slideEnd=Slide03,nil
 -- lowExit: the slide ended under something low, so the crouch after it ducks further (V3)
 local lowExit,duck,lowTop=false,0,nil
 -- Speed Vault 01: times of 10 and up on the Vault channel, Speed Vault 02: 30 and up. vaultOut: the way from the landing into the run
 local vaulter,vaultInfo,vaultFrom,vaultOut
 local vaulters={}
 function player:vault(info) vaultInfo=info vaultFrom=nil vaultOut=nil end
 local unduck -- the crouch before it was lowered, so a change of clip does not lower it twice
 function player:set(name,t,s,duration)
  if name=="Vault" and t and t>=10 then
   if not vaultFrom then vaultFrom={name=active,clock=clock,rate=rate,pose=table.clone(last),age=t%10,foot=(t>=80 or t>=60 and t<70 or t>=40 and t<50 or t>=20 and t<30) and "Right" or "Left",two=t>=30 and t<50,low=t>=50,final=t>=70} vaultOut=nil end
  elseif vaultFrom then
   vaultOut=(name=="Run" or name=="Walk" or vaultFrom.low and name==nil) and vaultFrom.begun and 0 or nil
   vaultFrom=nil
   if vaultOut then duration=.001 end
  elseif active~=name and not (vaultOut and name==nil and vaulter==vaulters[LowVaultFinal]) then vaultOut=nil end -- low vault final: when he stops right after it the foot still stays down
  if active~=name then
   if name=="Slide" then
    slideOut,slideTilt,slideYaw,slideDir=nil,0,0,nil
    slideFrom=not script.Parent:GetAttribute("OldSlide") and {name=active,clock=clock,rate=rate,age=0,pose=table.clone(last)} or nil
    slideMod=script.Parent:GetAttribute("SlideVersion")=="V2" and Slide03 or Slide03V3
    slider,slideEnd=sliders[slideMod],nil
   elseif name=="Jump and Land" or name=="Vault" or string.find(name or "","Ledge") then slideFrom,slideOut=nil,nil
   elseif slideFrom then
    slideOut=slider and (clock>.85 or slideMod==Slide03V3 and clock>.3) and 0 or nil
    slideEnd=clock
    slideFrom=nil
    lowExit=slideMod==Slide03V3 and string.find(name or "","Crouch")~=nil
    lowTop,unduck=nil,nil
    if lowExit then duration=.01 end -- the slide's own hand over does the blending
   end
   local up=lowExit and duck>.05 and not string.find(name or "","Crouch")
   if not string.find(name or "","Crouch") then lowExit,duck=false,0 end
   active=name
   from=table.clone(lowExit and unduck or last)
   blend=0
   fade=up and .28 or duration or .09 -- coming up from the low crouch takes a moment
   clock=0
   if slideOut==0 then blend=1 end
  end
  clip=name and read(name)
  clock=t or clock
  rate=s or 1
 end
 local function bottom(pose)
  local lowest=math.huge
  for _,side in {"Left","Right"} do
   local cf=CFrame.identity
   for _,n in {"LowerTorso",side.."UpperLeg",side.."LowerLeg",side.."Foot"} do
    local link=links[n]
    if not link or not pose[n] then return end
    cf=cf*link[1]*pose[n]*link[2]
    if n==side.."Foot" then
     local size=link[3].Size
     local h=math.abs(cf.RightVector.Y)*size.X + math.abs(cf.UpVector.Y)*size.Y + math.abs(cf.LookVector.Y)*size.Z
     lowest=math.min(lowest,cf.Y-h*.5)
    end
   end
  end
  return humanoid.HipHeight+root.Size.Y*.5+lowest
 end
 -- Keep the wrist over the actual top surface during weight transfer.
 local function plant(phase)
  local point=character:GetAttribute("VaultContact") or character:GetAttribute("RemoteVaultContact")
  -- hand on the wall top from just before the body rises until it is well over (held longer, DL1 style)
  if not point or phase<.06 or phase>.66 then return end
  local w=math.clamp(math.min((phase-.06)/.09,(.66-phase)/.14),0,1)
  local world=root.CFrame
  local bases={}
  for _,n in {"LowerTorso","UpperTorso","LeftUpperArm","LeftLowerArm","LeftHand"} do
   local l=links[n]
   if not l or not last[n] then return end
   bases[n]=world*l[1]
   world=bases[n]*last[n]*l[2]
  end
  local sh,el,wr=bases.LeftUpperArm.Position,bases.LeftLowerArm.Position,bases.LeftHand.Position
  local h=links.LeftHand[3]
  local half=.012+(math.abs(world.RightVector.Y)*h.Size.X+math.abs(world.UpVector.Y)*h.Size.Y+math.abs(world.LookVector.Y)*h.Size.Z)*.5
  local goal=wr+(point+Vector3.yAxis*half-world.Position)*w
  local len1,len2=(el-sh).Magnitude,(wr-el).Magnitude
  if (goal-sh).Magnitude<.01 then return end
  local axis=(goal-sh).Unit
  local d=math.clamp((goal-sh).Magnitude,math.abs(len1-len2)+.001,len1+len2-.001)
  local pole=el-sh-root.CFrame.RightVector*(.16*w)
  pole=pole-axis*pole:Dot(axis)
  if pole.Magnitude<.001 then return end
  local x=(len1*len1+d*d-len2*len2)/(2*d)
  local mid=sh+axis*x+pole.Unit*math.sqrt(math.max(0,len1*len1-x*x))
  local function rotate(a,b)
   local cross=a:Cross(b)
   if cross.Magnitude<1e-6 then return CFrame.identity end
   return CFrame.fromAxisAngle(cross.Unit,math.atan2(cross.Magnitude,a:Dot(b)))
  end
  local upper=rotate(el-sh,mid-sh)
  local lower=rotate(wr-el,sh+axis*d-mid)
  local function offset(n,turn)
   local base=bases[n].Rotation
   return base:Inverse()*turn*base*last[n]
  end
  last.LeftUpperArm=offset("LeftUpperArm",upper)
  last.LeftLowerArm=offset("LeftLowerArm",upper:Inverse()*lower)
  last.LeftHand=offset("LeftHand",lower:Inverse())
 end
 -- Feet on slopes and stairs: each foot finds the ground under it. The hips drop for the lower foot,
 -- and each leg bends (two-bone IK) so its foot sits on its own step or slope height.
 local FOOT_IK={
  MAX=1.0,      -- largest height difference a foot adjusts for (studs)
  SPEED=14,     -- how fast the feet and hips follow the ground
  ON_SPEED=8,   -- how fast it fades in when you're on the ground
 }
 local ikW,ikL,ikR,ikHip=0,0,0,0
 local ikParams=RaycastParams.new()
 ikParams.FilterType=Enum.RaycastFilterType.Exclude
 -- only solid ground: see-through trim and decals (CanCollide off) lifted the body on stair landings
 ikParams.RespectCanCollide=true
 local function chain(names)
  local world=root.CFrame
  local bases,worlds={},{}
  for _,n in names do
   local l=links[n]
   if not l or not last[n] then return end
   bases[n]=world*l[1]
   world=bases[n]*last[n]*l[2]
   worlds[n]=world
  end
  return bases,worlds
 end
 local function rotateTo(a,b)
  local cross=a:Cross(b)
  if cross.Magnitude<1e-6 then return CFrame.identity end
  return CFrame.fromAxisAngle(cross.Unit,math.atan2(cross.Magnitude,a:Dot(b)))
 end
 local function legIK(side,move)
  if move.Magnitude<.005 then return end
  local U,L,F=side.."UpperLeg",side.."LowerLeg",side.."Foot"
  local bases=chain({"LowerTorso",U,L,F})
  if not bases then return end
  local hip,knee,ankle=bases[U].Position,bases[L].Position,bases[F].Position
  local goal=ankle+move
  local len1,len2=(knee-hip).Magnitude,(ankle-knee).Magnitude
  if (goal-hip).Magnitude<.01 then return end
  local axis=(goal-hip).Unit
  local d=math.clamp((goal-hip).Magnitude,math.abs(len1-len2)+.001,len1+len2-.001)
  -- knee bends forward
  local pole=knee-hip+root.CFrame.LookVector*.3
  pole=pole-axis*pole:Dot(axis)
  if pole.Magnitude<.001 then return end
  local x=(len1*len1+d*d-len2*len2)/(2*d)
  local mid=hip+axis*x+pole.Unit*math.sqrt(math.max(0,len1*len1-x*x))
  local upper=rotateTo(knee-hip,mid-hip)
  local lower=rotateTo(ankle-knee,hip+axis*d-mid)
  local function offset(n,turn)
   local base=bases[n].Rotation
   return base:Inverse()*turn*base*last[n]
  end
  last[U]=offset(U,upper)
  last[L]=offset(L,upper:Inverse()*lower)
  last[F]=offset(F,lower:Inverse()) -- foot keeps its angle to the world
 end
 local function groundUnder(pos)
  ikParams.FilterDescendantsInstances={character}
  local hit=workspace:Raycast(pos+Vector3.yAxis*2.5,Vector3.new(0,-6,0),ikParams)
  return hit and hit.Position.Y
 end
 local pushL,pushR=0,0
 -- how far a foot must slide back so its toes don't go into a wall or step in front of it
 local function toeBlock(w,n)
  local len=links[n][3].Size.Z
  local fwd=w.LookVector*Vector3.new(1,0,1)
  if fwd.Magnitude<.1 then return 0,Vector3.zero end
  fwd=fwd.Unit
  local bottom=w.Position.Y-links[n][3].Size.Y*.5
  local heel=Vector3.new(w.Position.X,bottom+.12,w.Position.Z)-fwd*(len*.5-.05)
  ikParams.FilterDescendantsInstances={character}
  local hit=workspace:Raycast(heel,fwd*(len+.05),ikParams)
  if hit and math.abs(hit.Normal.Y)<.5 then
   return math.clamp(len+.05-(hit.Position-heel).Magnitude,0,.8),fwd
  end
  return 0,fwd
 end
 local function footIK(dt)
  local st=humanoid:GetState()
  local onGround=humanoid.FloorMaterial~=Enum.Material.Air and (st==Enum.HumanoidStateType.Running or st==Enum.HumanoidStateType.RunningNoPhysics)
  -- only when standing still (idle / crouch idle); walking and running use the normal clips
  local want=(active==nil or active=="Crouch Idle") and 1 or 0
  if character:GetAttribute("NoFootIK") then want=0 end -- test switch
  ikW+=((onGround and want or 0)-ikW)*math.min(1,dt*FOOT_IK.ON_SPEED)
  if ikW<.01 or not last.LowerTorso then ikL,ikR,ikHip,pushL,pushR=0,0,0,0,0 return end
  local bases,worlds=chain({"LowerTorso","LeftUpperLeg","LeftLowerLeg","LeftFoot"})
  local _,worldsR=chain({"LowerTorso","RightUpperLeg","RightLowerLeg","RightFoot"})
  if not worlds or not worldsR then return end
  local back=-(root.CFrame.LookVector*Vector3.new(1,0,1)).Unit
  -- how far each foot must move up (+) or down (-) to sit on the real ground under it
  local function need(w,n,shift)
   local bottom=w.Position.Y-links[n][3].Size.Y*.5
   local g=groundUnder(w.Position+back*shift)
   return g and math.clamp(g+.03-bottom,-FOOT_IK.MAX,FOOT_IK.MAX) or 0
  end
  -- toes into a wall/step in front (checked at the height the foot will stand at): move the whole body back
  local function block(w,n)
   local lift=need(w,n,0)
   local amount=toeBlock(w+Vector3.yAxis*lift,n)
   return amount
  end
  local push=math.max(block(worlds.LeftFoot,"LeftFoot"),block(worldsR.RightFoot,"RightFoot"))
  local k=math.min(1,dt*FOOT_IK.SPEED)
  pushL+=(push-pushL)*k
  local tl=need(worlds.LeftFoot,"LeftFoot",pushL)
  local tr=need(worldsR.RightFoot,"RightFoot",pushL)
  ikL+=(tl-ikL)*k
  ikR+=(tr-ikR)*k
  -- the body moves to the lower foot's height (up or down), so that leg stays straight
  -- and only the foot on higher ground bends its knee
  local wantHip=math.min(ikL,ikR)
  ikHip+=(wantHip-ikHip)*k
  local move=bases.LowerTorso.Rotation:Inverse()*(Vector3.new(0,ikHip,0)+back*pushL)*ikW
  last.LowerTorso=last.LowerTorso+move
  legIK("Left",Vector3.yAxis*math.max(0,ikL-ikHip)*ikW)
  legIK("Right",Vector3.yAxis*math.max(0,ikR-ikHip)*ikW)
 end
 -- Seated slide numbers (see the slide block further down).
 local SLIDE_SEAT={
  DROP=1.45,        -- how far the hips drop toward the ground
  LEAN_BACK=.45,    -- body leans back from the hips (radians)
  CURL=.15,         -- chest curls forward again so the back isn't flat
  HEAD=.2,          -- head tilts forward to look ahead
  OUT_LEG=1.0,      -- right leg out in front
  TUCK_THIGH=.45, TUCK_KNEE=2.0, -- left leg folded under
  HAND=Vector3.new(.95,-1.95,-1.6), -- where the right hand reaches, from the body centre
 }
 -- Slide: the right hand reaches down beside the legs toward the ground, like DL1.
 local function reach(goalWorld,w)
  if w<=0 then return end
  local world=root.CFrame
  local bases={}
  for _,n in {"LowerTorso","UpperTorso","RightUpperArm","RightLowerArm","RightHand"} do
   local l=links[n]
   if not l or not last[n] then return end
   bases[n]=world*l[1]
   world=bases[n]*last[n]*l[2]
  end
  local sh,el,wr=bases.RightUpperArm.Position,bases.RightLowerArm.Position,bases.RightHand.Position
  local goal=wr+(goalWorld-wr)*w
  local len1,len2=(el-sh).Magnitude,(wr-el).Magnitude
  if (goal-sh).Magnitude<.01 then return end
  local axis=(goal-sh).Unit
  local d=math.clamp((goal-sh).Magnitude,math.abs(len1-len2)+.001,len1+len2-.001)
  local pole=el-sh+root.CFrame.RightVector*.2
  pole=pole-axis*pole:Dot(axis)
  if pole.Magnitude<.001 then return end
  local x=(len1*len1+d*d-len2*len2)/(2*d)
  local mid=sh+axis*x+pole.Unit*math.sqrt(math.max(0,len1*len1-x*x))
  local function rotate(a,b)
   local cross=a:Cross(b)
   if cross.Magnitude<1e-6 then return CFrame.identity end
   return CFrame.fromAxisAngle(cross.Unit,math.atan2(cross.Magnitude,a:Dot(b)))
  end
  local upper=rotate(el-sh,mid-sh)
  local lower=rotate(wr-el,sh+axis*d-mid)
  local function offset(n,turn)
   local base=bases[n].Rotation
   return base:Inverse()*turn*base*last[n]
  end
  last.RightUpperArm=offset("RightUpperArm",upper)
  last.RightLowerArm=offset("RightLowerArm",upper:Inverse()*lower)
  last.RightHand=offset("RightHand",lower:Inverse())
 end
 -- Standing idle. Replaces the Roblox default idle so only our poses drive the joints.
 -- Standing idle, matched to DL1 co-op players standing still: upright, feet about shoulder width,
 -- a light lean on one leg, arms hanging close with a small elbow bend. Slow breathing and weight sway,
 -- a small glance now and then, and every 8-15 seconds one fidget: roll the shoulders,
 -- look back over a shoulder, or shift the weight onto the other leg.
 local IDLE={
  LEAN=.03,        -- forward lean from the hips (radians)
  CHEST=.02,       -- extra forward bend in the chest
  HIP_TILT=.022,   -- hips dip toward the relaxed leg
  LOOSE_KNEE=.14,  -- bend in the relaxed knee
  SOFT_KNEE=.06,   -- bend in the standing knee
  STANCE=.06,      -- legs out from the hips (feet about shoulder width)
  ARM_OUT_L=.05, ARM_OUT_R=.035, -- arms out from the body (the wide shoulders already hold them off the sides)
  ELBOW_L=.25, ELBOW_R=.19,     -- elbow bend, hands hang by the thighs
  BREATH=.014,     -- chest rise per breath
  LOOK=.3,         -- how far the head turns on a small glance
  FIDGET_MIN=8, FIDGET_MAX=15, -- seconds between fidgets
 }
 local rot=CFrame.Angles
 local function stance(sg,b,s,look)
  -- sg=1: weight on the right leg (left knee loose); sg=-1: mirrored
  local lean=IDLE.LEAN
  local tilt=(IDLE.HIP_TILT+.008*s)*sg
  local looseLeft=sg==1
  local lHip=lean+(looseLeft and .08 or .03)
  local rHip=lean+(looseLeft and .03 or .08)
  local lKnee=-(looseLeft and IDLE.LOOSE_KNEE or IDLE.SOFT_KNEE)
  local rKnee=-(looseLeft and IDLE.SOFT_KNEE or IDLE.LOOSE_KNEE)
  return {
   LowerTorso=CFrame.new(.035*sg+.015*s,-.05,0)*rot(-lean,.03*sg,-tilt),
   UpperTorso=rot(-IDLE.CHEST+IDLE.BREATH*b,.03*sg,tilt*.6),
   Head=rot(lean*.6+IDLE.CHEST-.04-.006*b,look-.04*sg,-.015*sg),
   LeftUpperArm=rot(.03+lean+.012*b,0,-IDLE.ARM_OUT_L),
   RightUpperArm=rot(lean+.012*b,0,IDLE.ARM_OUT_R),
   LeftLowerArm=rot(IDLE.ELBOW_L,0,0),
   RightLowerArm=rot(IDLE.ELBOW_R,0,0),
   LeftHand=rot(.08,0,.05),
   RightHand=rot(.05,0,-.04),
   LeftUpperLeg=rot(lHip,.1,tilt-IDLE.STANCE),
   RightUpperLeg=rot(rHip,-.08,tilt+IDLE.STANCE),
   LeftLowerLeg=rot(lKnee,0,0),
   RightLowerLeg=rot(rKnee,0,0),
   -- keep the feet flat on the ground
   LeftFoot=rot(-(lHip-lean+lKnee),0,-tilt+IDLE.STANCE),
   RightFoot=rot(-(rHip-lean+rKnee),0,-tilt-IDLE.STANCE),
  }
 end
 local idleTime,lastIdle=0,0
 local look,lookTarget,nextLook=0,0,4
 local side,sideTarget=1,1
 local fidget,nextFidget=nil,8
 local function smooth(x) x=math.clamp(x,0,1) return x*x*(3-2*x) end
 local function idle(dt)
  local now=os.clock()
  if now-lastIdle>.3 then
   -- just started standing still: no fidget straight away
   fidget=nil
   nextFidget=idleTime+IDLE.FIDGET_MIN+math.random()*(IDLE.FIDGET_MAX-IDLE.FIDGET_MIN)
  end
  lastIdle=now
  idleTime+=dt
  local t=idleTime
  local b=math.sin(t*1.6)          -- breathing
  local s=math.sin(t*.45)          -- weight sway
  -- start a fidget now and then
  if not fidget and t>=nextFidget then
   local r=math.random(3)
   if r==1 then fidget={kind="shoulders",t=0,dur=1.3}
   elseif r==2 then fidget={kind="look",t=0,dur=2.4,dir=math.random()<.5 and -1 or 1}
   else fidget={kind="shift",t=0,dur=1.0} sideTarget=-sideTarget end
  end
  -- small glance (not during a fidget)
  if not fidget and t>=nextLook then
   if lookTarget==0 then
    lookTarget=(math.random()<.5 and -1 or 1)*IDLE.LOOK*(.6+math.random()*.4)
    nextLook=t+1.2+math.random()*.8
   else
    lookTarget=0
    nextLook=t+6+math.random()*4
   end
  end
  if fidget then lookTarget=0 end
  look+=(lookTarget-look)*math.min(1,dt*3)
  side+=(sideTarget-side)*math.min(1,dt*3.5)
  -- blend the two mirrored stances by which leg carries the weight
  local a=stance(1,b,s,look)
  local m=stance(-1,b,s,look)
  local w=(1-side)/2
  local pose={}
  for n,cf in a do pose[n]=cf:Lerp(m[n],w) end
  if fidget then
   fidget.t+=dt
   local f=fidget
   if f.kind=="shoulders" then
    -- roll the shoulders back and loosen the neck
    local e=math.sin(math.pi*math.clamp(f.t/f.dur,0,1))
    pose.UpperTorso=rot(.07*e,0,0)*pose.UpperTorso
    pose.LeftUpperArm=rot(-.16*e,0,-.06*e)*pose.LeftUpperArm
    pose.RightUpperArm=rot(-.16*e,0,.06*e)*pose.RightUpperArm
    pose.Head=rot(-.12*e,0,.05*math.sin(2*math.pi*f.t/f.dur))*pose.Head
   elseif f.kind=="look" then
    -- look back over one shoulder, hold, then face front again
    local e=smooth(f.t/.45)*(1-smooth((f.t-(f.dur-.55))/.55))
    pose.Head=rot(0,f.dir*.75*e,0)*pose.Head
    pose.UpperTorso=rot(0,f.dir*.2*e,0)*pose.UpperTorso
    pose.LowerTorso=pose.LowerTorso*rot(0,f.dir*.05*e,0)
   end
   if f.t>=f.dur then
    fidget=nil
    nextFidget=t+IDLE.FIDGET_MIN+math.random()*(IDLE.FIDGET_MAX-IDLE.FIDGET_MIN)
   end
  end
  return pose
 end
 -- Jump 03: phases 10 and up on the Jump and Land channel
 local jumper
 local function jumpPose(dt)
  if not joints.LeftFoot or not joints.LowerTorso then refresh() end
  if not sprint then sprint=makeSprint(character,humanoid,root,links,read("Run")) end
  if sprint then sprint:off() end
  jumper=jumper or Jump03.new(character,humanoid,root,links)
  footAnchor=nil
  clock+=dt*rate
  local vel=root.AssemblyLinearVelocity
  local speed=Vector3.new(vel.X,0,vel.Z).Magnitude
  local kind=math.floor(clock/10)
  local function exit(u)
   if kind==6 then return idle(dt) end
   local phase=jumper:phase(kind,math.floor(clock%10),u,speed)
   if kind<=8 and sprint then
    local pose=sprint:sample(phase/30,math.clamp(speed/13.5,.2,1.6),dt,0)
    sprint:off()
    return pose
   end
   return walk02(character,humanoid,root,links,read("Walk"),phase)
  end
  -- drawn after this physics step, so pose it for where the body will be
  local pose=jumper:pose(clock,dt,root.CFrame+vel*dt,vel,last,exit)
  blend=1
  for n,cf in pose do
   last[n]=cf
   local j=joints[n]
   if j and j.Parent then j.Transform=cf end
  end
 end
 -- the whole slide comes from Slide03, so nothing else poses the body while it plays
 -- Own view only, V3. The body gets up closer to the slide camera, which would show the back end of the left forearm:
 -- the elbow goes back a little for that moment. After the slide the arm goes down out of the picture before the sprint arms come in.
 local SLIDE_ARM_DOWN={LeftUpperArm=CFrame.Angles(-.75,0,-.1),LeftLowerArm=CFrame.Angles(.35,0,0),LeftHand=CFrame.identity}
 local function ownView()
  local me=game:GetService("Players").LocalPlayer
  return me and me.Character==character and me.CameraMode==Enum.CameraMode.LockFirstPerson
 end
 -- After a slide that ended under a low ceiling: the crouch goes down until the head fits.
 -- The hips drop, the chest folds forward and the feet stay where they are.
 local DUCK_DROP,DUCK_BEND,DUCK_TILT,DUCK_HEAD=.33,.95,.22,.66
 local DUCK_ARMS={LeftUpperArm=CFrame.Angles(-.25,0,-.13),LeftLowerArm=CFrame.Angles(1.9,0,0),RightUpperArm=CFrame.Angles(-.35,0,.13),RightLowerArm=CFrame.Angles(1.95,0,0)}
 local function duckTurn(n,k)
  if n=="LowerTorso" then return CFrame.new(0,-DUCK_DROP*k,0)*CFrame.Angles(-DUCK_TILT*k,0,0)
  elseif n=="UpperTorso" then return CFrame.Angles((DUCK_TILT-DUCK_BEND)*k,0,0) end
  return CFrame.Angles(DUCK_HEAD*k,0,0)
 end
 local function headTop(k)
  local w=root.CFrame
  for _,n in {"LowerTorso","UpperTorso","Head"} do
   local l=links[n]
   if not l or not last[n] then return end
   w=w*l[1]*duckTurn(n,k)*last[n]*l[2]
  end
  local s=links.Head[3].Size*.5
  return w.Y+math.abs(w.RightVector.Y)*s.X+math.abs(w.UpVector.Y)*s.Y+math.abs(w.LookVector.Y)*s.Z,w.Position
 end
 local function duckPose(dt)
  local top,head=headTop(0)
  if not top then return end
  local feet=root.Position.Y-humanoid.HipHeight-root.Size.Y*.5
  ikParams.FilterDescendantsInstances={character}
  local low
  local look=(root.CFrame.LookVector*Vector3.new(1,0,1)).Unit
  -- right after the slide the head is still behind where the crouch has it
  for _,z in slideOut and {-2.3,-1.6,-1,-.5,0,.6,1.2} or {-.7,0,.6,1.2} do
   local p=Vector3.new(head.X,feet+1,head.Z)+look*z
   local hit=workspace:Raycast(p,Vector3.yAxis*3.7,ikParams)
   if hit then low=math.min(low or math.huge,hit.Position.Y) end
  end
  if low then lowTop=low-feet end
  local want=0
  if low and top>low-.15 then
   local a,b=0,1
   for _=1,7 do local m=(a+b)*.5 if headTop(m)>low-.15 then a=m else b=m end end
   want=b
  end
  unduck=table.clone(last)
  duck=want>duck and want or duck+(want-duck)*math.min(1,dt*6)
  if duck<.01 then return end
  local before={}
  for _,side in {"Left","Right"} do
   local b=chain({"LowerTorso",side.."UpperLeg",side.."LowerLeg",side.."Foot"})
   if not b then return end
   before[side]=b[side.."Foot"].Rotation*last[side.."Foot"].Rotation+b[side.."Foot"].Position
  end
  for _,n in {"LowerTorso","UpperTorso","Head"} do last[n]=duckTurn(n,duck)*last[n] end
  for n,cf in DUCK_ARMS do last[n]=last[n]:Lerp(cf,duck) end
  for side,ankle in before do
   local b=chain({"LowerTorso",side.."UpperLeg",side.."LowerLeg",side.."Foot"})
   legIK(side,ankle.Position-b[side.."Foot"].Position)
   -- the foot keeps the angle it had before the duck
   b=chain({"LowerTorso",side.."UpperLeg",side.."LowerLeg",side.."Foot"})
   last[side.."Foot"]=b[side.."Foot"].Rotation:Inverse()*ankle.Rotation
  end
 end
 local SLIDE_ARM_LOW={LeftUpperArm=CFrame.Angles(.1,0,-.12),LeftLowerArm=CFrame.Angles(.45,0,0),LeftHand=CFrame.identity}
 local function slidePose(dt)
  if not slider then slider=slideMod.new(character,humanoid,root,links) sliders[slideMod]=slider end
  footAnchor=nil
  clock+=dt*rate
  slideFrom.age+=dt
  local before
  if clock<slider.enterTime then
   before=slideFrom.pose
   if slideFrom.name=="Run" then
    if not sprint then sprint=makeSprint(character,humanoid,root,links,read("Run")) end
    if sprint then before=sprint:sample(slideFrom.clock+slideFrom.age*slideFrom.rate,slideFrom.rate,dt,0) end
   end
  end
  if sprint then sprint:off() end
  blend=1
  -- where the body will be after this physics step, measured from where the slide began
  local at=root.Position+root.AssemblyLinearVelocity*dt
  slideFrom.start=slideFrom.start or at
  local moved=(at-slideFrom.start)*Vector3.new(1,0,1)
  -- the way it is travelling, which can differ from the way the body faces
  local look,go=root.CFrame.LookVector,root.AssemblyLinearVelocity*Vector3.new(1,0,1)
  if go.Magnitude>2 then slideDir=go.Unit end
  go=slideDir or look
  slideYaw=math.clamp(math.atan2(look:Cross(go).Y,look:Dot(go)),-1.3,1.3)
  -- the legs reach out in front, so look for a wall there
  ikParams.FilterDescendantsInstances={character}
  local wall
  for _,x in {-.45,.65} do
   local from=at+go:Cross(Vector3.yAxis)*x-Vector3.yAxis*(humanoid.HipHeight+root.Size.Y*.5-.7)
   local hit=workspace:Raycast(from,go*4,ikParams)
   if hit and math.abs(hit.Normal.Y)<.5 then wall=math.min(wall or 9,(hit.Position-from).Magnitude) end
  end
  -- slope or stairs under the body
  local y={}
  for i,z in {1.6,-1.2} do
   local hit=workspace:Raycast(at+go*z,-Vector3.yAxis*(humanoid.HipHeight+root.Size.Y*.5+1.5),ikParams)
   y[i]=hit and hit.Position.Y
  end
  local want=y[1] and y[2] and math.abs(y[1]-y[2])<1.6 and math.atan((y[1]-y[2])/2.8) or 0
  slideTilt+=(want-slideTilt)*math.min(1,dt*16)
  -- legs go back out gradually once the wall is gone
  if slideFrom.wall then wall=math.min(wall or 9,slideFrom.wall+8*dt) end
  slideFrom.wall=wall and wall<4 and wall or nil
  local elbow=slideMod==Slide03V3 and clock>.55 and ownView() and smooth((clock-.55)/.13)*(1-smooth((clock-.78)/.1)) or 0
  for n,cf in slider:enter(clock,before,moved.Magnitude,slideFrom.wall,slideTilt,slideYaw) do
   if elbow>0 then
    if n=="LeftUpperArm" then cf*=CFrame.Angles(-.65*elbow,0,0) elseif n=="LeftLowerArm" then cf*=CFrame.Angles(.5*elbow,0,0) end
   end
   last[n]=cf
   local j=joints[n]
   if j and j.Parent then j.Transform=cf end
  end
 end
 -- where the body will be after this physics step. While a move holds it, its speed is zero and it is there already
 local function here(dt) return root.CFrame+root.AssemblyLinearVelocity*dt end
 -- low vault final: after an angled landing he turns towards where he walks, the foot that is down has to know about it
 local function turned(dt)
  local cf=here(dt)
  local me=game:GetService("Players").LocalPlayer
  local to,look=humanoid.MoveDirection,cf.LookVector
  if not me or me.Character~=character then return cf end
  if to.Magnitude<.1 then return root.CFrame+root.AssemblyLinearVelocity*dt*.17 end -- no key: he stands almost at once
  if me.CameraMode==Enum.CameraMode.LockFirstPerson or not humanoid.AutoRotate then return cf end
  local a=math.atan2(-to.X,-to.Z)-math.atan2(-look.X,-look.Z)
  a=(a+math.pi)%(2*math.pi)-math.pi
  return cf*CFrame.Angles(0,a*(1-math.exp(-8.84*dt)),0)
 end
 local function vaultPose(dt)
  footAnchor=nil
  local f=vaultFrom
  local kind=f.final and LowVaultFinal or f.low and LowVault or f.two and SpeedVault2 or SpeedVault
  if not vaulters[kind] then vaulters[kind]=kind.new(character,humanoid,root,links) end
  vaulter=vaulters[kind]
  if not f.begun then
   local info=vaultInfo or kind.watch(character,humanoid,root,f.foot)
   if not info then return false end
   f.begun=true
   info.before=function(age)
    if f.name=="Run" then
     if not sprint then sprint=makeSprint(character,humanoid,root,links,read("Run")) end
     if sprint then return sprint:sample(f.clock+age*f.rate,f.rate,1/60,0) end
    end
    if f.low and f.name=="Walk" then return walk02(character,humanoid,root,links,read("Walk"),f.clock+age*f.rate) or f.pose end
    return f.pose
   end
   vaulter:begin(info)
  end
  local t=vaulter:pose(here(dt),clock%10,nil,dt)
  if sprint then sprint:off() end
  blend=1
  for n,cf in t do
   last[n]=cf
   local j=joints[n]
   if j and j.Parent then j.Transform=cf end
  end
  clock+=dt*rate
  return true
 end
 local conn=RunService.PreSimulation:Connect(function(dt)
  if not character.Parent or humanoid.Health<=0 then return end
  if not joints.LeftFoot or not joints.LowerTorso then refresh() end
  if active=="Jump and Land" and clip and clock>=10 then jumpPose(dt) return end
  if jumper and jumper.state.kind then jumper:reset() end
  if active=="Slide" and slideFrom then slidePose(dt) return end
  if active=="Vault" and vaultFrom and vaultPose(dt) then return end
  blend=math.min(1,blend+dt/math.max(.001,fade))
  local a,b,alpha
  if clip then
   clock+=dt*rate
   local pos=clip.loop and clock%clip.length or math.clamp(clock,0,clip.length)
   local i=2
   while i<#clip and clip[i].time<pos do i+=1 end
   a,b=clip[i-1],clip[i]
   alpha=math.clamp((pos-a.time)/math.max(.0001,b.time-a.time),0,1)
  end
  local runningPose
  local rest=not clip and idle(dt)
  if active=="Run" and clip then
   if not sprint then sprint=makeSprint(character,humanoid,root,links,clip) end
   if sprint then runningPose=sprint:sample(clock,rate,dt,blend) end
  elseif sprint then sprint:off() end
  -- The original clip ends at 1.05. Times 2.00 through 2.71 carry the running variant on the existing pose channel.
  local leaping=active=="Jump and Land" and clock>=2 and clock<2.8 and clip and #clip==22
  if leaping then
   if not sprint then sprint=makeSprint(character,humanoid,root,links,read("Run")) end
   if sprint then
    local since=clock-2.56
    local pos=Vector3.new(root.Position.X,0,root.Position.Z)
    if since<0 then footAnchor=nil
    elseif not footAnchor then footAnchor=pos+root.CFrame.LookVector*(math.min(since,.15)*13.5) end
    runningPose=sprint.leap(clip,clock-2,footAnchor and (pos-footAnchor).Magnitude or 0)
   end
  else footAnchor=nil end
  if active=="Walk" and clip then runningPose=walk02(character,humanoid,root,links,clip,clock) end
  local special=active=="Crouch Walk" or active=="Crouch Idle" or active=="Vault" or active=="Slide"
   or (active=="Ledge Hold" and clock>=2 and rate==0) or (active=="Jump and Land" and clock>=4 and clock<5.1)
  if special and clip then
   if not sprint then sprint=makeSprint(character,humanoid,root,links,read("Run")) end
   if sprint then
    traversal=traversal or sprint:traversal(read)
    runningPose=traversal(active,clock)
   end
  end
  for n,j in joints do
   if not j.Parent then continue end
   local cf=if runningPose and runningPose[n] then runningPose[n] elseif a and a[n] and b[n] then a[n]:Lerp(b[n],alpha) elseif rest then rest[n] or CFrame.identity else j.Transform
   if blend<1 then cf=(from[n] or j.Transform):Lerp(cf,blend) end
   last[n]=cf
  end
  if last.LowerTorso and not special and not leaping and not string.find(active or "","Ledge") then
   local gap=bottom(last)
   if gap then
    local planted=active=="Slide" or active=="Crouch Idle" or active=="Crouch Walk" or (active=="Jump and Land" and clock>=.749)
    local margin=(active=="Jump and Land" or active=="Vault" or not active) and .045 or .005
    -- Compensate for compression of the Humanoid suspension on impact.
    if active=="Jump and Land" then
     margin+=.135*math.clamp(1-math.abs(clock-.75)/.105,0,1)
    elseif not active then
     margin+=.055*(1-blend)
    end
    local shift=math.clamp(margin-gap,-(planted and .45 or 0),.65)
    last.LowerTorso=last.LowerTorso+Vector3.new(0,shift,0)
   end
  end
  footIK(dt)
  if lowExit then duckPose(dt) end
  if slideOut and slideMod==Slide03V3 then
   slideOut+=dt
   local time=active=="Run" and slideMod.LEAVE or lowTop and .45 or .24
   if lowTop and slideOut<time then for n,cf in slider:under(slideOut/time,last,slideTilt,slideYaw,slideEnd,lowTop) do last[n]=cf end
   elseif slideOut<time then for n,cf in slider:leave(slideOut,time,last,slideTilt,slideYaw,slideEnd) do last[n]=cf end end
   if active=="Run" and slideOut<.45 and ownView() then
    local w=.45*smooth((slideOut-.03)/.07)*smooth((.45-slideOut)/.1)
    for n,cf in SLIDE_ARM_DOWN do last[n]=last[n]:Lerp(cf,w) end
   elseif slideOut>=time then slideOut=nil end
  elseif slideOut then
   slideOut+=dt
   local time=active=="Run" and Slide03.LEAVE or .24
   if slideOut<time then for n,cf in slider:leave(slideOut,time,last,slideTilt,slideYaw) do last[n]=cf end end
   -- own view: the left arm swings down out of the picture before the sprint arms come in, so it never blinks out
   local me=game:GetService("Players").LocalPlayer
   if active=="Run" and slideOut<.5 and me and me.Character==character and me.CameraMode==Enum.CameraMode.LockFirstPerson then
    local w=smooth(slideOut/.15)*smooth((.5-slideOut)/.1)
    for n,cf in SLIDE_ARM_LOW do last[n]=last[n]:Lerp(cf,w) end
   elseif slideOut>=time then slideOut=nil end
  end
  if active=="Vault" and not runningPose then plant(clock/.8) end
  if vaultOut then
   vaultOut+=dt
   local t,_,done=vaulter:pose(vaulter==vaulters[LowVaultFinal] and turned(dt) or here(dt),1,last,dt)
   for n,cf in t do last[n]=cf end
   if done or vaultOut>.3 then vaultOut=nil end
  end
  -- Big drop (fall phase of the roll/hard-land clip): legs come forward and bend to brace,
  -- like DL1, so in first person you see your legs and feet below you on the way down.
  if active=="Jump and Land" and clock and clock>=4 and clock<4.5 then
   local w=.85
   local rot=CFrame.Angles
   local brace={
    LeftUpperLeg=rot(1.05,.05,-.08), LeftLowerLeg=rot(-.7,0,0), LeftFoot=rot(-.2,0,0),
    RightUpperLeg=rot(.8,-.05,.08), RightLowerLeg=rot(-1.0,0,0), RightFoot=rot(.05,0,0),
   }
   for n,cf in brace do if last[n] then last[n]=last[n]:Lerp(cf,w) end end
  end
  if active=="Slide" and clock then
   -- DL1 slide: sit up low with the right leg out in front, the left tucked under,
   -- the left hand back for balance and the right hand reaching down beside the knee.
   local u=math.clamp(clock/.9,0,1)
   local w=math.clamp(u/.16,0,1)*(1-math.clamp((u-.8)/.2,0,1))
   w=w*w*(3-2*w)
   if w>0 then
    local rot=CFrame.Angles
    local S=SLIDE_SEAT
    local seat={
     LowerTorso=CFrame.new(0,-S.DROP,0)*rot(S.LEAN_BACK,0,.04),
     UpperTorso=rot(-S.CURL,0,0),
     Head=rot(-S.HEAD,0,0),
     RightUpperLeg=rot(S.OUT_LEG,0,.06),
     RightLowerLeg=rot(-.15,0,0),
     RightFoot=rot(-.25,0,0),
     LeftUpperLeg=rot(S.TUCK_THIGH,.15,-.12),
     LeftLowerLeg=rot(-S.TUCK_KNEE,0,0),
     LeftFoot=rot(.45,0,0),
     LeftUpperArm=rot(-.55,0,-.3),
     LeftLowerArm=rot(.3,0,0),
     LeftHand=CFrame.identity,
     RightUpperArm=rot(.5,0,.15),
     RightLowerArm=rot(.25,0,0),
     RightHand=rot(.2,0,0),
    }
    for n,cf in seat do if last[n] then last[n]=last[n]:Lerp(cf,w) end end
    reach(root.CFrame*S.HAND,w)
   end
  end
  for n,cf in last do
   local j=joints[n]
   if j and j.Parent then j.Transform=cf end
  end
 end)
 function player:stop()
  if sprint then sprint:destroy() sprint=nil end
  conn:Disconnect()
  added:Disconnect()
  for _,j in joints do if j.Parent then j.Transform=CFrame.identity end end
 end
 return player
end