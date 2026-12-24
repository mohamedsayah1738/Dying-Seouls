-- First person jump arms and legs (Option B). Client only, drawn from copies under the camera.
-- FirstPersonV5 still owns the camera and the sprint arms. This only draws while the player is off the
-- ground or landing, and hands back to the real body and the sprint arms afterwards.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local Jump03=require(script.Parent:WaitForChild("Jump03"))
local cf,rad=CFrame.new,math.rad
local smooth=Jump03.smooth
local TOP=Jump03.TOP
local M={}
M.__index=M

-- wrist fit and forearm roll of the approved sprint left hand (FirstPersonV5 leftPeak and leftForePeak)
local HAND=CFrame.new(-1.7181739808,-1.5196704865,-2.4676132202,0.2655391991,-0.2394033074,-0.9339032173,-0.9238556027,-0.3401385546,-0.1754888296,-0.2756438255,0.9093911648,-0.3114939332)
local FORE=CFrame.new(-1.8183746338,-1.6870422363,-1.9832916260,0.9559333324,-0.2638676763,0.1287063062,0.0582134351,-0.2593304515,-0.9640325308,0.2877544463,0.9290438294,-0.2325419635)
local REL=FORE:Inverse()*HAND
local function flip(c) local x,y,z,a,b,d,e,g,h,i,j,k=c:GetComponents() return cf(-x,y,z,a,-b,-d,-e,g,h,-i,j,k) end
local RELR=flip(REL)
local function turn(a,b)
 a,b=a.Unit,b.Unit
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return CFrame.identity end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end

-- where each hand goes: screen x, y (0..1, 0,0 top left), distance, shoulder and elbow direction in camera space
local V=Vector3.new
local SPOT={
 L={
  enter={.15,1.42,1.8,V(-2.0,-1.9,.1),V(-1,-.7,.3)},
  jump={.29,.87,1.9,V(-2.2,-1.7,0),V(-1,-.5,.3)},
  leave={.37,1.42,1.9,V(-1.7,-1.9,.1),V(-1,-.8,.3)},
  fall={.33,.50,1.9,V(-2.4,-1.7,0),V(-1,-.3,.3)},
  light={.17,1.0,1.8,V(-1.3,-1.7,-.2),V(-1,-.8,.3)},
  heavy={.35,.90,2.0,V(-1.2,-1.8,.2),V(-1,-.6,.3)},
 },
 R={
  enter={.86,1.42,1.8,V(2.0,-1.9,.1),V(1,-.7,.3)},
  jump={.80,.98,1.9,V(2.2,-1.7,0),V(1,-.5,.3)},
  leave={.76,1.42,1.9,V(1.7,-1.9,.1),V(1,-.8,.3)},
  fall={.75,.66,1.9,V(2.3,-1.8,0),V(1,-.35,.3)},
  light={.74,.92,1.7,V(1.3,-1.7,-.2),V(1,-.8,.3)},
  heavy={.70,.78,2.0,V(1.2,-1.8,.2),V(1,-.6,.3)},
 },
}
M.SPOT=SPOT
local function blend(a,b,w)
 if w<=0 then return a elseif w>=1 then return b end
 return {a[1]+(b[1]-a[1])*w,a[2]+(b[2]-a[2])*w,a[3]+(b[3]-a[3])*w,a[4]:Lerp(b[4],w),a[5]:Lerp(b[5],w)}
end

local ARM={"UpperArm","LowerArm","Hand"}
local LEG={"UpperLeg","LowerLeg","Foot"}

function M.new(character,humanoid,root,v5,state)
 local self=setmetatable({},M)
 self.character,self.humanoid,self.root,self.v5,self.state=character,humanoid,root,v5,state
 self.show,self.shift=0,0
 self.hand={} self.away={}
 self.id="JumpFirstPerson"
 RunService:BindToRenderStep(self.id,Enum.RenderPriority.Last.Value+61,function(dt) self:draw(dt) end)
 return self
end

function M:build()
 local c=self.character
 local model=Instance.new("Model")
 model.Name="FirstPersonJump"
 local h=Instance.new("Humanoid")
 h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 h.RigType=Enum.HumanoidRigType.R15 -- trousers only draw on R15 legs with this set
 h.RequiresNeck=false
 h.EvaluateStateMachine=false
 h.Parent=model
 for _,o in c:GetChildren() do
  if o:IsA("Shirt") or o:IsA("Pants") or o:IsA("BodyColors") then o:Clone().Parent=model end
 end
 self.parts,self.real={},{}
 for _,s in {"Left","Right"} do
  for _,list in {ARM,LEG} do
   for _,n in list do
    local r=c:FindFirstChild(s..n)
    if not r then model:Destroy() return false end
    local p=r:Clone()
    for _,v in p:GetChildren() do
     if not (v:IsA("DataModelMesh") or v:IsA("SurfaceAppearance")) then v:Destroy() end
    end
    p.Anchored,p.CanCollide,p.CanQuery,p.CanTouch,p.CastShadow,p.Massless=true,false,false,false,false,true
    p.LocalTransparencyModifier=0
    p.Parent=model
    self.parts[s..n],self.real[s..n]=p,r
   end
  end
 end
 local function att(p,n) return c[p][n].Position end
 self.arm={}
 for _,s in {"Left","Right"} do
  self.arm[s]={sh=att(s.."UpperArm",s.."ShoulderRigAttachment"),el=att(s.."UpperArm",s.."ElbowRigAttachment"),
   fe=att(s.."LowerArm",s.."ElbowRigAttachment"),wr=att(s.."LowerArm",s.."WristRigAttachment")}
 end
 if self.model then self.model:Destroy() end
 self.model=model
 self.links=Jump03.links(c)
 self.body=Jump03.new(c,self.humanoid,self.root,self.links)
 -- falling with the view tipped down: the front thigh comes up into view, the other hangs
 local D=self.body.data
 self.fall={}
 for lead,p in {Left={ll={thigh=72,knee=52,pitch=4,spread=4},rl={thigh=22,knee=40,pitch=20,spread=4}},Right={rl={thigh=72,knee=52,pitch=4,spread=4},ll={thigh=22,knee=40,pitch=20,spread=4}}} do
  local q=table.clone(D.C1) q.ll,q.rl=p.ll,p.rl
  self.fall[lead]=self.body.joints(q,0)
 end
 self.body.tweak=function(t,kind,a,ttl)
  if kind>=6 then return end
  local w=smooth(.44,.78,a)*smooth(.10,.27,ttl)
  if w<=0 then return end
  local lead=(kind==3 or kind==5) and "Right" or "Left"
  local goal=self.fall[lead]
  local sway=math.sin(a*6.3)*.05
  for _,s in {"Left","Right"} do
   for _,n in LEG do
    local g=goal[s..n]
    if n=="UpperLeg" then g=CFrame.Angles(s==lead and sway or -sway,0,0)*g end
    t[s..n]=t[s..n]:Lerp(g,w)
   end
  end
 end
 self.cast=RaycastParams.new()
 self.cast.FilterType=Enum.RaycastFilterType.Exclude
 self.cast.RespectCanCollide=true
 self.cast.FilterDescendantsInstances={c,workspace.CurrentCamera}
 return true
end

function M:realPose()
 local t={}
 for _,n in Jump03.order do local l=self.links[n] t[n]=l[4].Transform end
 return t
end

-- a sprint hand that is still on its way down gives way to the jump hand of the same side
function M:sprintHand(s,hide)
 for _,ch in self.v5.chain or {} do
  if (ch.k==1)==(s=="Right") then
   for _,n in {ch.l,ch.h} do ch.parts[n].LocalTransparencyModifier=hide and 1 or 0 end
  end
 end
end

function M:sprintHandSeen(s,cam,t)
 for _,ch in self.v5.chain or {} do
  if (ch.k==1)==(s=="Right") then
   local p=cam.CFrame:PointToObjectSpace(ch.parts[ch.h].Position)
   return p.Z<-.05 and .5-p.Y/(-p.Z*t)/2<1.25
  end
 end
 return false
end

function M:drop()
 table.clear(self.away)
 self:sprintHand("Left",false) self:sprintHand("Right",false)
 if self.model then self.model.Parent=nil end
 self.show,self.shift,self.kind,self.was,self.headZ,self.move=0,0,nil,nil,nil,nil
 self.pose=nil
 table.clear(self.hand)
 if self.body then self.body:reset() end
end

function M:legs(dt,on,code)
 local base=self.root.CFrame
 local cam=workspace.CurrentCamera
 local look=base.LookVector
 local real=self:realPose()
 local k=self.show
 local out=on and self.kind==self.was and self.body.out or 0
 self.was=self.kind
 -- the V5 eye sits in front of the face, so the legs move forward by the same amount to stay under it
 local eye=base:PointToObjectSpace(cam.CFrame.Position)
 local head=self.headZ or eye.Z+.35
 -- looking steeply down they stay back a little, so the tops of the thighs are not seen
 local steep=.6*math.max(0,-cam.CFrame.LookVector.Y-.35)
 -- on the spot the real feet are already in view when looking down, so these stay close to them
 local share=(self.kind==1 or self.kind==6) and .3 or 1
 self.move=self.move and self.move+(share-self.move)*(1-math.exp(-dt*12)) or share
 local want=math.clamp(head-.35-eye.Z-steep,0,1.7)*k*(1-out)*self.move
 -- keep them out of walls, steps and ledges: only go as far forward as every leg part has room for
 -- right against a wall that can also mean a little further back than the real legs (the raised knee)
 local near=self.body.worlds(base,self.pose or real)
 local free=want
 for _,s in {"Left","Right"} do
  for _,n in LEG do
   local p=near[s..n]
   local size=self.parts[s..n].Size
   local hit=workspace:Blockcast(p+Vector3.yAxis*.08-look*.9,size*.9,look*(want+1.08),self.cast)
   if hit then free=math.min(free,math.max(-.9*k*(1-out),hit.Distance-1.08)) end
  end
 end
 want=free
 self.shift=math.min(want,self.shift+9*dt)
 local at=base+look*self.shift
 local t=self.pose or real
 if on then
  local w
  t,w=self.body:pose(code,dt,at,self.root.AssemblyLinearVelocity,real,function() return real end)
  self.pose=t
  self.headZ=at:ToObjectSpace(w.Head).Position.Z
 end
 if k<1 then t=self.body.mix(real,t,k) end
 local w=self.body.worlds(at,t)
 for _,s in {"Left","Right"} do for _,n in LEG do self.parts[s..n].CFrame=w[s..n] end end
end

function M:arms(dt,on,kind,u,hard,flight)
 local cam=workspace.CurrentCamera
 local vp=cam.ViewportSize
 local aspect=vp.X/vp.Y
 local t=math.tan(rad(cam.FieldOfView/2))
 for _,s in {"Left","Right"} do
  local k=s=="Right" and 1 or -1
  local S=SPOT[s=="Right" and "R" or "L"]
  local spot,w=S.enter,0
  if on and kind<=5 then
   local time,ttl=flight,self.body.ttl or 0
   local total=time+math.min(ttl,3)
   -- long way down: hand height and size follow the falling speed, not a clock
   local fall=smooth(.46,.80,u)
   local out=smooth(.02,.24,ttl)
   if s=="Left" then
    w=smooth(-.02,.15,time)*smooth(.30,.44,total)
    spot=blend(S.jump,S.fall,fall)
   else
    -- the right arm only answers when the fall goes on
    w=smooth(.56,.80,u)*smooth(.10,.30,ttl)
    spot=blend(S.jump,S.fall,smooth(.60,.95,u))
   end
   if fall>0 then
    local a=u*7+(k==1 and 2.1 or 0)
    spot={spot[1]+.018*math.sin(a)*fall,spot[2]+.03*math.sin(a*.8+.6)*fall,spot[3],spot[4],spot[5]}
   end
   spot=blend(blend(S.enter,spot,w),S.leave,(1-out)*w)
   w=w*out
  elseif on then
   if hard then
    w=smooth(0,.12,u)*(1-smooth(.34,.56,u))
    spot=blend(blend(S.enter,S.heavy,smooth(0,.12,u)),S.leave,smooth(.34,.56,u))
    -- they press down with the crouch and come up a little as the body rises, never parked
    local press=.10*smooth(.09,.20,u)-.07*smooth(.21,.36,u)
    spot={spot[1]-k*.03*smooth(.08,.22,u),spot[2]+press*(k==1 and 1 or .8),spot[3],spot[4],spot[5]}
   else
    local low=blend(S.light,S.heavy,(self.level or 0)*.12)
    -- the hand that swings next in the sprint stays lower and goes first, so it does not come up twice
    local nextUp=(kind==7 or kind==9) and "Left" or (kind==8 or kind==10) and "Right"
    local e1,e2=.11,.25
    if s==nextUp then low={low[1],low[2]+.09,low[3],low[4],low[5]} e1,e2=.07,.18 end
    w=smooth(0,.07,u)*(1-smooth(e1,e2,u))
    spot=blend(blend(S.leave,low,smooth(0,.07,u)),S.enter,smooth(e1,e2,u))
   end
  end
  local d=spot[3]
  local goal=V((2*spot[1]-1)*d*t*aspect,(1-2*spot[2])*d*t,-d)
  -- a wall right in front: the hands stay down instead of going into it
  -- (measured from the body, the V5 eye itself can be inside a wall it runs into)
  local from=self.root.Position+Vector3.yAxis*1.3
  local to=cam.CFrame*(goal.Unit*(goal.Magnitude+.6))
  local room=workspace:Raycast(from,to-from,self.cast)
  self.block=self.block or {}
  self.block[s]=(self.block[s] or 0)+((room and 1 or 0)-(self.block[s] or 0))*(1-math.exp(-dt*18))
  goal-=Vector3.yAxis*1.9*self.block[s]
  local h=self.hand[s]
  if not h then h={p=goal,v=Vector3.zero} self.hand[s]=h end
  -- a slightly loose spring, so the hand has weight and follows through
  local left=dt
  while left>1e-5 do
   local q=math.min(left,1/120)
   h.v+=((goal-h.p)*(31*31)-h.v*(2*.74*31))*q
   h.p+=h.v*q
   left-=q
  end
  local a=self.arm[s]
  local wrist,shoulder=h.p,spot[4]
  local a1,a2=(a.el-a.sh).Magnitude,(a.wr-a.fe).Magnitude
  local dd=wrist-shoulder
  local dl=math.clamp(dd.Magnitude,math.abs(a1-a2)+.01,a1+a2-.01)
  local ax=dd.Unit
  shoulder=wrist-ax*dl
  local al=(dl*dl+a1*a1-a2*a2)/(2*dl)
  local pp=(spot[5]-ax*spot[5]:Dot(ax)).Unit
  local elbow=shoulder+ax*al+pp*math.sqrt(math.max(0,a1*a1-al*al))
  local up=(elbow-wrist).Unit
  local ref=FORE.RightVector
  if k==1 then ref=V(ref.X,-ref.Y,-ref.Z) end
  local rv=(ref-up*ref:Dot(up)).Unit
  local fr=CFrame.fromMatrix(Vector3.zero,rv,up,rv:Cross(up))
  local eye=cam.CFrame
  local fore=cf(wrist)*fr*cf(-a.wr)
  self.parts[s.."UpperArm"].CFrame=eye*cf(shoulder)*turn(a.el-a.sh,elbow-shoulder)*cf(-a.sh)
  self.parts[s.."LowerArm"].CFrame=eye*fore
  self.parts[s.."Hand"].CFrame=eye*fore*(k==1 and RELR or REL)
  -- drawn only while there is something to see, so a hand can never double up with the sprint hands
  local y=.5-h.p.Y/(-h.p.Z*t)/2
  local seen=y<1.38 and 0 or 1
  for _,n in ARM do self.parts[s..n].LocalTransparencyModifier=seen end
  -- a sprint hand that has left the view after takeoff stays away until the landing,
  -- otherwise the other arm of the stride flashes in for a few frames
  if on and kind<=5 then
   if not self.away[s] and not self:sprintHandSeen(s,cam,t) then self.away[s]=true end
  else self.away[s]=nil end
  self:sprintHand(s,seen==0 or self.away[s]==true)
 end
end

function M:draw(dt)
 local j=self.state
 local player=Players.LocalPlayer
 local fp=player.CameraMode==Enum.CameraMode.LockFirstPerson and self.character.Parent and self.humanoid.Health>0
 local on=j.kind~=nil
 -- climbing, vaulting, hanging and sliding need the real arms and legs at once
 if not fp or (j.blocked and not on) then if self.show>0 or self.kind then self:drop() end return end
 if not on and self.show<=0 then return end
 if not self.model or self.real.LeftFoot.Parent~=self.character then if not self:build() then return end end
 dt=math.clamp(dt,1/500,.05)
 self.show=on and math.min(1,self.show+dt/.11) or math.max(0,self.show-dt/.11)
 -- a landing that ran to its end is already on the real legs
 if self.show<=0 or not on and self.kind and self.kind>=6 and self.body.out and self.body.out>.9 then self:drop() return end
 local ttl=self.body.ttl or 9
 if on and (j.kind==2 or j.kind==3) and self.kind==j.kind and ttl<.12 and self.v5.weight<.05 then
  -- the sprint arms come back on the stride that follows the foot about to land. Set while the
  -- running motion is fully faded out, so the view itself never jumps.
  self.v5.phase=((j.kind==2 and .07 or .57)-ttl/self.v5.Settings.stride)%1
 end
 self.kind=on and j.kind or self.kind
 self.level=j.level
 self.model.Parent=workspace.CurrentCamera
 for _,r in self.real do r.LocalTransparencyModifier=1 end
 self:legs(dt,on,j.code)
 self:arms(dt,on,j.kind,on and (j.kind>=6 and j.u or j.a) or 0,j.hard,j.time or 0)
end

function M:destroy()
 RunService:UnbindFromRenderStep(self.id)
 if self.model then self.model:Destroy() self.model=nil end
end
return M
