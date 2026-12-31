local parkour=game:GetService("ReplicatedStorage"):WaitForChild("Parkour")
local config=require(parkour:WaitForChild("Config"))
local makePlayer=require(parkour:WaitForChild("PosePlayer"))
local remote=parkour:WaitForChild("MotionState")
local Jump03=require(parkour:WaitForChild("Jump03"))
local Slide03=require(parkour:WaitForChild("Slide03"))
local Slide03V3=require(parkour:WaitForChild("Slide03V3"))
local SpeedVault=require(parkour:WaitForChild("SpeedVault01"))
local SpeedVault2=require(parkour:WaitForChild("SpeedVault02"))
local LowVault=require(parkour:WaitForChild("LowVault01"))
local LowVaultFinal=require(parkour:WaitForChild("LowVault01Final"))
local localPlayer=game:GetService("Players").LocalPlayer
local jumpVelocity=math.sqrt(2*config.Gravity*config.JumpHeight)
return function(humanoid)
 local character=humanoid.Parent
 local player=makePlayer(character)
 local last,airborne,landing,sendTime,elapsed=nil,false,0,0,0
 local controller={}
 -- Jump 03 state, shared with the first person jump arms and legs. kind is nil when no jump is playing.
 local jump={kind=nil}
 controller.jump=jump
 local track=Jump03.new(character,humanoid,humanoid.RootPart or character:WaitForChild("HumanoidRootPart"),Jump03.links(character))
 local out,outClock,outRate=nil,0,1
 local root=character:WaitForChild("HumanoidRootPart")
 local impactHard,impactRolled=nil,nil
 local sprintInput=false
 local function walkSide(t) t=t/1.2667%1 return (t<.375 or t>.875) and 5 or 4 end
 local function runSide(t) t=t*30%16 return (t>=3.5 and t<11.5) and 3 or 2 end
 -- picks the jump, fall or landing for this frame. It only looks at the body, it never moves or delays it.
 local function jumpState(dt,mode,ground,crouch,input,speed,vertical,lifting,vaulting,legacy,drop)
  jump.blocked=mode~="Normal"
  if mode~="Normal" or vaulting then jump.kind=nil return end
  local launch=vertical>jumpVelocity*.48 and lifting
  local inAir=jump.kind and jump.kind<=5
  local start
  -- jumped a moment after running off an edge: that is a takeoff again
  if inAir and launch and not jump.launched and not crouch then start=true end
  if not inAir and not crouch then
   if launch then start=true
   elseif not ground and vertical<=1 then
    -- walked off an edge. A kerb or a stair is over too quickly to need its own fall.
    local base,vel=root.CFrame,root.AssemblyLinearVelocity
    local left=track:timeToLand(base,vel,Jump03.TOP-math.min(vertical,0)/config.Gravity)
    if left>.15 or jump.kind and vertical<-5 and left>.08 then start=true end
   end
  end
  if start then
   local look=root.CFrame.LookVector
   local v=root.AssemblyLinearVelocity
   local forward=v:Dot(look)>.6*math.max(speed,.1)
   local kind=1
   if speed>1.5 and forward then
    local fast=speed>config.Walk+2
    -- push off the foot that is on the ground
    if inAir then kind=jump.kind
    elseif jump.kind and jump.kind>=7 then kind=(jump.kind==7 or jump.kind==9) and (fast and 3 or 5) or (fast and 2 or 4)
    elseif out=="Run" then kind=runSide(outClock)+(fast and 0 or 2)
    elseif out=="Walk" then kind=walkSide(outClock)-(fast and 2 or 0)
    else kind=fast and 2 or 4 end
   end
   jump.kind,jump.launched,jump.time,jump.hard,jump.level=kind,launch,0,nil,nil
   jump.a=launch and math.clamp(Jump03.TOP-vertical/config.Gravity,0,.05) or Jump03.TOP-math.min(vertical,0)/config.Gravity
   jump.touch=0
   jump.v,jump.u=vertical,nil
   jump.top=root.Position.Y
   impactHard,impactRolled=nil,nil
  elseif inAir then
   jump.time+=dt
   local real=Jump03.TOP-vertical/config.Gravity
   jump.a+=math.clamp(real-jump.a,0,dt*2.2)
   jump.top=math.max(jump.top,root.Position.Y)
   -- the edge of a kerb or a box can hold the body up for a frame or two on the way past. That is not the landing yet.
   local down=ground and vertical<=4 and (jump.time>.12 or not jump.launched and jump.time>.03)
   jump.touch=down and jump.touch+dt or 0
   if down and (track:gap(root.CFrame)<.45 or jump.touch>.07) then
    local h=math.max(jump.v*jump.v/(2*config.Gravity),0)
    local hard=h>=config.Fall.RollMin-.3
    if impactHard~=nil then hard=impactHard elseif impactRolled then hard=false end
    local moving=input>.1 and speed>.5
    local kind=jump.kind
    if crouch then jump.kind=nil return end
    local level=Jump03.level(h)
    if hard then level=math.max(level,5) else level=math.min(level,4) end
    if jump.launched and h<3.7 then level=0 end
    local fast=speed>config.Walk+2 or (kind==2 or kind==3) and hard and sprintInput
    if not moving then kind=6
    elseif kind==1 then kind=fast and 7 or 9
    else kind=((kind==2 or kind==4) and 7 or 8)+(fast and 0 or 2) end
    jump.kind,jump.level,jump.u,jump.hard,jump.moving=kind,level,0,hard,moving
   else jump.v=math.min(vertical,jump.v) end
  elseif jump.kind then
   jump.u+=dt
   -- a hard landing the body reported a moment after the contact
   if impactHard and not jump.hard and jump.u<.1 then jump.hard=true jump.level=math.max(jump.level,5) end
   local moving=input>.1 and speed>.5
   local done=jump.u>=track:length(jump.kind,jump.level)
   local early
   if crouch and jump.u>.04 then early=.1
   elseif jump.kind==6 and moving and jump.u>(jump.hard and .3 or .14) then early=.16
   elseif jump.kind>=7 and not moving and jump.u>.16 then early=.2 end
   if (done or early) and legacy~="Jump and Land" then
    local kind,level,u=jump.kind,jump.level,jump.u
    jump.kind=nil
    if early then return nil,nil,nil,early end
    if kind==6 then return nil,nil,nil,.09 end
    local running=legacy=="Run"
    local clip=running and (kind>=9 and kind-2 or kind) or (kind<=8 and kind+2 or kind)
    if clip==kind then return nil,running and track:phase(kind,level,u,speed)/30 or track:phase(kind,level,u,speed),nil,.03 end
    local same=track:phase(clip,level,u,speed)
    return nil,running and same/30 or same,nil,.14
   end
  end
  if jump.kind then
   jump.code=10*jump.kind+(jump.kind<=5 and math.min(jump.a,9.9) or jump.level+math.min(jump.u,.985))
   return jump.code
  end
 end
 -- Speed Vault 01: info of the vault that is playing (nil for the old vault), shared with the first person legs
 local speedVault={info=nil,on=false,age=0}
 controller.speedVault=speedVault
 local speedVault2={info=nil,on=false,age=0} -- Speed Vault 02 has its own, so the two never mix
 controller.speedVault2=speedVault2
 local lowVault={info=nil,on=false,age=0} -- Low Vault 01, at walking speed
 controller.lowVault=lowVault
 local lowVaultFinal={info=nil,on=false,age=0} -- the same vault with the final corrections
 controller.lowVaultFinal=lowVaultFinal
 -- walk clip frame that is playing, nil when he does not walk
 function controller:walkFrame() return out=="Walk" and outClock*LowVault.PACE/.115%38 or nil end
 controller.links=Jump03.links
 function controller:beginVault(info)
  local low=info and info.low and info or nil
  local final=low and low.final and low or nil
  local first=low and not final and low or nil
  lowVault.info,lowVault.on,lowVault.age=first,first~=nil,0
  lowVaultFinal.info,lowVaultFinal.on,lowVaultFinal.age=final,final~=nil,0
  local one,two=info and not low and not info.v2 and info or nil,info and info.v2 and info or nil
  speedVault.info,speedVault.on,speedVault.age=one,one~=nil,0
  speedVault2.info,speedVault2.on,speedVault2.age=two,two~=nil,0
  player:vault(info)
 end
 -- which foot pushes off: the one on the ground, or the next one that comes down. longest: seconds it may take
 function controller:takeoff(longest)
  if out=="Run" then
   local c=outClock*30%16
   if c>=3.9 and c<7.3 then return "Left",true,0 end
   if c>=12 and c<15.4 then return "Right",true,0 end
   local right=c>=7.3 and c<12
   local wait=((right and 12.2 or 4.1)-c)%16/30
   return right and "Right" or "Left",false,math.clamp(wait,.025,math.clamp(longest,.03,.06))
  end
  local l,r=character:FindFirstChild("LeftFoot"),character:FindFirstChild("RightFoot")
  if not l or not r then return "Left",false,.05 end
  local floor=root.Position.Y-humanoid.HipHeight-root.Size.Y*.5
  local side=l.Position.Y<r.Position.Y and "Left" or "Right"
  return side,math.min(l.Position.Y,r.Position.Y)-floor<.36,.05
 end
 local vaultExit=0
 local leapTime,contactTime
 local wasRunning=false
 local hardTime
 function controller:impact(distance,rolled)
  impactRolled=rolled
  impactHard=distance>=config.Fall.RollMin and not rolled
  if distance>=config.Fall.RollMin and not rolled then
   hardTime=0
   leapTime,contactTime=nil,nil
  else hardTime=nil end
 end
 function controller:update(dt,mode,ground,crouch,sprint,input,speed,vertical,direction,catch,vault,slideTime,pull,drop,slideRate)
  vaultExit=math.max(0,vaultExit-dt)
  if mode=="Move" and (vault or pull) then vaultExit=.14 end
  -- Count as airborne from the first jump frame. The floor sensor keeps reporting ground for a few
  -- frames after takeoff, which held the standing pose while the body was already in the air.
  local st=humanoid:GetState()
  local lifting=st==Enum.HumanoidStateType.Jumping or (st==Enum.HumanoidStateType.Freefall and vertical>1)
  local air=mode=="Normal" and (not ground or lifting) and vaultExit==0
  local name,t,rate,fade=nil,nil,1,.1
  landing=math.max(0,landing-dt)
  if mode~="Normal" then landing=0 end
  if mode=="Hang" then
   name=direction==0 and "Ledge Hold" or direction>0 and "Ledge Shuffle Right" or "Ledge Shuffle Left"
   rate=direction==0 and 1 or config.ShimmySpeed/1.55
  elseif mode=="Move" and pull then
   name,t,rate,fade="Ledge Hold",2+pull,0,.035
  elseif mode=="Move" and vault then
   name,t,rate,fade="Vault",vault*.8,0,.055
  elseif mode=="Move" and catch then
   name,rate,fade="Ledge Catch",1.375/catch,.055
  elseif mode=="Slide" then
   name,t,rate,fade="Slide",.9*(slideTime or 0)/config.SlideTime,parkour:GetAttribute("OldSlide") and 0 or slideRate or 1,.06
  elseif air then
   landing=0
   name,t,rate,fade="Jump and Land",.375*(1-math.clamp(vertical/jumpVelocity,-1,1)),0,.055
  elseif mode=="Normal" then
   if airborne then landing=.24 end
   local moving=input>.1 and speed>.5
   if landing>0 then
    name,t,rate,fade="Jump and Land",.75+(.24-landing)*1.25,0,.05
   elseif crouch then
    name=moving and "Crouch Walk" or "Crouch Idle"
    rate=moving and math.clamp(speed/config.Crouch,.25,1.25) or 1
   elseif moving then
    local run=(sprint or vaultExit>0) and speed>config.Walk+2
    name=run and "Run" or "Walk"
    rate=math.clamp(speed/(run and 13.5 or config.Walk),.2,1.6)
   end
  end
  -- Only forward running jumps enter Jump 02. Preserve falls, standing jumps and traversal.
  local launch=mode=="Normal" and vaultExit==0 and vertical>jumpVelocity*.48 and wasRunning and not crouch
  if mode~="Normal" or crouch or vaultExit>0 then leapTime,contactTime=nil,nil end
  if launch and not leapTime then leapTime=0 end
  if leapTime then
   leapTime+=dt
   if not contactTime and ground and vertical<=0 and leapTime>.12 then
    contactTime=math.clamp(vertical/config.Gravity*.10,-.03,0)
   end
   if contactTime then
    landing=0
    if contactTime<.145 then
     name,t,rate,fade="Jump and Land",2.56+contactTime,1,.055
     contactTime+=dt
    else
     if sprint and input>.1 and speed>config.Walk+2 then
      name,t,rate,fade="Run",13/30+contactTime,math.clamp(speed/13.5,.2,1.6),.025
     elseif input>.1 and speed>.5 then
      name,t,rate,fade="Walk",0,math.clamp(speed/config.Walk,.2,1.6),.09
     else name,t,rate,fade=nil,nil,1,.09 end
     leapTime,contactTime=nil,nil
    end
   else
    local phase=math.clamp(.28*(1-vertical/jumpVelocity),0,.55)
    name,t,rate,fade="Jump and Land",2+phase,1,.075
   end
  end
  -- Use reserved phases on the existing replicated clips. No new remote or server authority.
  if mode~="Normal" or launch then hardTime=nil end
  if air and vertical<0 and (drop or 0)>=config.Fall.RollMin then
   leapTime,contactTime=nil,nil
   name,t,rate,fade="Jump and Land",4+math.clamp((-vertical-34)/35,0,.42),0,.08
  elseif hardTime then
   landing=0
   local limit=(sprint and input>.1) and .46 or .31
   if hardTime<limit then
    name,t,rate,fade="Jump and Land",4.55+hardTime,0,.04
    hardTime+=dt
   else hardTime=nil end
  end
  if name=="Run" and last~="Run" and not t then
   if last=="Slide" then t=parkour:GetAttribute("OldSlide") and 14/30 or parkour:GetAttribute("SlideVersion")=="V2" and Slide03.runStart or Slide03V3.runStart
   elseif last=="Vault" and lowVault.info then t=LowVault.RUN[lowVault.info.foot]
   elseif last=="Vault" and lowVaultFinal.info then t=LowVaultFinal.RUN[lowVaultFinal.info.foot]
   elseif last=="Vault" then t=speedVault.info and SpeedVault.RUN or speedVault2.info and SpeedVault2.RUN or 13/30
   elseif last=="Ledge Hold" then t=8/30
   elseif last=="Jump and Land" then t=14/30 end
  end
  if last=="Vault" and lowVault.info and not t then
   if name=="Walk" then t=LowVault.walkAt(LowVault.FREE,lowVault.info.foot) elseif name=="Run" then t=LowVault.RUN[lowVault.info.foot] end
  end
  if last=="Vault" and lowVaultFinal.info and not t and name=="Walk" then
   t=LowVaultFinal.walkAt(LowVaultFinal.FREE+(lowVaultFinal.info.over or 0),lowVaultFinal.info.foot)
  end
  wasRunning=name=="Run"
  airborne=air
  if name~=last then
   elapsed=t or 0
   character:SetAttribute("MovementClip",name or "Idle")
  end
  sprintInput=sprint
  local playing=jump.kind
  local code,phase,_,ease=jumpState(dt,mode,ground,crouch,input,speed,vertical,lifting,vaultExit>0,name,drop)
  local showName,showTime,showRate,showFade=name,t,rate,fade
  if code then showName,showTime,showRate,showFade="Jump and Land",code,1,.05
  elseif playing and ease then showTime,showFade=phase,ease end
  speedVault.on=speedVault.info~=nil and name=="Vault"
  speedVault2.on=speedVault2.info~=nil and name=="Vault"
  if speedVault2.on then
   speedVault2.age=vault*speedVault2.info.time
   showName,showTime,showRate,showFade="Vault",(speedVault2.info.foot=="Right" and 40 or 30)+speedVault2.age,1,.03
  end
  if speedVault.on then
   speedVault.age=vault*speedVault.info.time
   showName,showTime,showRate,showFade="Vault",(speedVault.info.foot=="Right" and 20 or 10)+speedVault.age,1,.03
  end
  lowVault.on=lowVault.info~=nil and name=="Vault"
  if lowVault.on then
   lowVault.age=lowVault.info.age or lowVault.info.time
   showName,showTime,showRate,showFade="Vault",(lowVault.info.foot=="Right" and 60 or 50)+lowVault.age,1,.03
  end
  lowVaultFinal.on=lowVaultFinal.info~=nil and name=="Vault"
  if lowVaultFinal.on then
   lowVaultFinal.age=lowVaultFinal.info.age or lowVaultFinal.info.time
   showName,showTime,showRate,showFade="Vault",(lowVaultFinal.info.foot=="Right" and 80 or 70)+lowVaultFinal.age,1,.03
  end
  -- in first person the real body keeps the clips it had, because the V5 camera rides on that head.
  -- Other players and the third person view get the new ones.
  local firstPerson=localPlayer.CameraMode==Enum.CameraMode.LockFirstPerson
  if firstPerson then player:set(name,t,rate,fade) else player:set(showName,showTime,showRate,showFade) end
  if out~=showName or showTime then outClock=showTime or 0 end
  if out~=showName or playing~=jump.kind or (showName=="Slide" and showRate~=outRate) or (showName and os.clock()>=sendTime) then
   remote:FireServer(showName or "",outClock,showRate,showName=="Vault" and character:GetAttribute("VaultContact") or nil)
   sendTime=os.clock()+((showRate==0 or leapTime or code) and .06 or .4)
  end
  outRate=showRate -- others are told at once when the slide pose waits under something low, or goes on
  outClock=(outClock+dt*showRate)%120
  out=showName
  elapsed=(elapsed+dt*rate)%120
  last=name
 end
 function controller:stop() player:stop() end
 return controller
end
