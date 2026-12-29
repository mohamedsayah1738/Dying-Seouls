-- First person for Speed Vault 02 (Option B). Client only, drawn from copies of the real legs and arms.
-- New here: after the legs the right arm stays low in view while he balances, and turns into the sprint arm on the landing.
-- The V5 eye is ahead of the body, so the copies move forward under it. The camera is only read.
-- The real body is hidden meanwhile, in this player's own view only. Others see the normal body.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local SpeedVault=require(script.Parent:WaitForChild("SpeedVault02"))
local sm=SpeedVault.smooth
local M={}
M.__index=M
local LEGS={"LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
local RIGHT={"RightLowerArm","RightHand"}
local ARM={"LeftLowerArm","LeftHand"}
M.Settings={behind=0,most=2,arm=.5,drop=0, -- hips this far behind the eye, most the legs move, how far the arm moves
 longer=2, -- length of the left forearm copy on those runs
 sink=Vector3.new(-.55,-1.7,0),
 armOff=.335, -- the left hand is behind the eye from here on
 legsBack=.40,legsGone=.56, -- the legs go back under the body and out of view
 rightIn=.36,rightLow=.50, -- the right forearm comes up from below while the legs leave
 rightAt=Vector3.new(.80,-.98,-1.35), -- where that hand balances, seen from the eye
 sprintFrom=.35,sprintAt=.52, -- it turns into the approved sprint arm (V5 works out where that is, V5 is only read)
 rightOut=.25} -- seconds after the vault it waits at most for the sprint arms (they come back after about .13 to .18)

function M.new(character,humanoid,root,v5,state,links)
 local self=setmetatable({},M)
 self.character,self.humanoid,self.root,self.v5,self.state,self.linksOf=character,humanoid,root,v5,state,links
 self.id="VaultFirstPerson02"
 RunService:BindToRenderStep(self.id,Enum.RenderPriority.Last.Value+62,function(dt) self:draw(dt) end)
 return self
end

function M:build()
 local c=self.character
 local model=Instance.new("Model")
 model.Name="FirstPersonVault02"
 local h=Instance.new("Humanoid")
 h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 h.RigType=Enum.HumanoidRigType.R15 -- trousers only draw on R15 legs with this set
 h.RequiresNeck=false
 h.EvaluateStateMachine=false
 h.Parent=model
 for _,o in c:GetChildren() do
  if o:IsA("Shirt") or o:IsA("Pants") or o:IsA("BodyColors") then o:Clone().Parent=model end
 end
 self.parts={}
 for _,list in {LEGS,ARM,RIGHT} do
  for _,n in list do
   local r=c:FindFirstChild(n)
   if not r then model:Destroy() return false end
   local p=r:Clone()
   for _,v in p:GetChildren() do
    if not (v:IsA("DataModelMesh") or v:IsA("SurfaceAppearance")) then v:Destroy() end
   end
   p.Anchored,p.CanCollide,p.CanQuery,p.CanTouch,p.CastShadow,p.Massless=true,false,false,false,false,true
   p.LocalTransparencyModifier=0
   p.Parent=model
   self.parts[n]=p
  end
 end
 if self.model then self.model:Destroy() end
 self.model=model
 self.links=self.linksOf(c)
 self.body=SpeedVault.new(c,self.humanoid,self.root,self.links)
 return true
end

function M:drop()
 self.info=nil
 self.tail=0
end

-- where the approved sprint arm has its right hand at this moment of the stride. V5 is asked, nothing in it is changed:
-- it draws these parts itself only while running, and starts fresh each time
function M:sprintArm(cam)
 local v5=self.v5
 if not v5.chain or v5.armsOn then return end
 for _,ch in v5.chain do
  if ch.k==1 then
   local keep=v5.v7
   v5.v7=nil
   local ok=pcall(v5._solveV7,v5,cam,1)
   v5.v7=keep
   if not ok then return end
   return cam.CFrame:ToObjectSpace(ch.parts[ch.l].CFrame),cam.CFrame:ToObjectSpace(ch.parts[ch.h].CFrame),ch.parts[ch.l].Size
  end
 end
end

function M:hide()
 for _,p in self.character:GetChildren() do if p:IsA("BasePart") then p.LocalTransparencyModifier=1 end end
end

function M:draw(dt)
 local s=self.state
 local I=s.info
 local K=M.Settings
 local cam=workspace.CurrentCamera
 local fp=Players.LocalPlayer.CameraMode==Enum.CameraMode.LockFirstPerson and self.character.Parent and self.humanoid.Health>0
 if not fp or not I or not s.on then
  if self.info then self:drop() end
  local tail=self.tail
  if tail then
   -- between the vault and the sprint arms: the right hand finishes its swing. Never both sets of arms
   self.tail=tail+dt
   local mine=fp and tail<K.rightOut and not self.v5.armsOn and self.character:GetAttribute("MovementClip")=="Run"
   local l,h=nil,nil
   if mine then l,h=self:sprintArm(cam) end
   if l then
    for _,n in LEGS do self.parts[n].LocalTransparencyModifier=1 end
    for _,n in ARM do self.parts[n].LocalTransparencyModifier=1 end
    self.parts.RightLowerArm.CFrame,self.parts.RightHand.CFrame=cam.CFrame*l,cam.CFrame*h
    self.model.Parent=cam
    self:hide()
   else
    self.tail=nil
    if self.model then self.model.Parent=nil end
   end
  end
  return
 end
 if not self.model or not self.parts.LeftFoot or self.model:FindFirstChild("LeftFoot")~=self.parts.LeftFoot then if not self:build() then return end end
 if self.info~=I then
  self.info=I
  self.tail=nil
  local own=table.clone(I)
  local from={}
  for n,l in self.links do from[n]=l[4].Transform end
  own.before=function() return from end
  self.body:begin(own)
  -- looking to the left of the barrier brings the elbow end of the forearm into view. The forearm copy is drawn longer
  -- there, back past the edge of the screen, as V5 does for its own arms. The real body is not touched
  local turn=I.dir:Cross(cam.CFrame.LookVector).Y
  self.angled=turn>.3
  self.sinkFrom=.095-.04*math.clamp((turn-.42)/.2,0,1)
  self.long=turn>.1 and K.longer or 1
  local real=self.character:FindFirstChild("LeftLowerArm")
  if real then self.parts.LeftLowerArm.Size=real.Size*Vector3.new(1,self.long,1) end
 end
 local base=self.root.CFrame
 local _,w=self.body:pose(base,s.age,nil,dt)
 local t=self.body.t
 -- under the eye while the legs go by, back on the body before and after
 local k=sm(.12,.19,t)*(1-sm(K.legsBack,K.legsGone,t))
 local eye=(cam.CFrame.Position-w.LowerTorso.Position):Dot(I.dir)
 local go=I.dir*(math.clamp(eye-K.behind,0,K.most)*k)-Vector3.yAxis*(K.drop*k)
 local arm=I.dir*(self.angled and 0 or K.arm*sm(.13,.19,t))
 -- on those runs the arm goes down out of view as he passes over the hand, so its open end never shows
 if self.angled then arm=cam.CFrame:VectorToWorldSpace(K.sink)*sm(self.sinkFrom,self.sinkFrom+.08,t) end
 self.shift=go
 self.model.Parent=cam
 for _,n in LEGS do self.parts[n].CFrame=w[n]+go end
 for _,n in ARM do self.parts[n].CFrame=w[n]+arm end
 if self.long>1 then local p=self.parts.LeftLowerArm p.CFrame*=CFrame.new(0,p.Size.Y*(1-1/self.long)*.5,0) end
 local armGone=t>K.armOff and 1 or 0
 for _,n in ARM do self.parts[n].LocalTransparencyModifier=armGone end
 local legGone=(t<.09 or t>K.legsGone+.02) and 1 or 0
 for _,n in LEGS do self.parts[n].LocalTransparencyModifier=legGone end
 -- the stride the run goes on with: the right hand is at its highest as the left foot lands
 local v5=self.v5
 local left=I.contactTime-s.age
 if v5.weight<.05 then v5.phase=(.06-left/v5.Settings.stride)%1 end
 -- right arm: turns like the real one, sits low beside the way ahead, then follows the sprint arm
 local show=t>K.rightIn
 if show then
  local fore,hand=w.RightLowerArm,w.RightHand
  local rise=sm(K.rightIn,K.rightLow,t)
  local cf=cam.CFrame
  local real=cf:ToObjectSpace(hand)
  local at=K.rightAt-Vector3.new(0,1.1*(1-rise),0)+(real.Position-K.rightAt)*Vector3.new(.12,.18,.10)*rise
  local move=cf:PointToWorldSpace(at)-hand.Position
  local L,H=cf:ToObjectSpace(fore+move),cf:ToObjectSpace(hand+move)
  local q=sm(K.sprintFrom,K.sprintAt,t)
  if q>0 then
   local l,h=self:sprintArm(cam)
   if l then
    -- the hand leads, the forearm stays joined to it
    local joint=H:ToObjectSpace(L):Lerp(h:ToObjectSpace(l),q)
    H=H:Lerp(h,q)
    L=H*joint
   end
  end
  self.parts.RightLowerArm.CFrame,self.parts.RightHand.CFrame=cf*L,cf*H
 end
 for _,n in RIGHT do self.parts[n].LocalTransparencyModifier=show and 0 or 1 end
 self:hide()
end

function M:destroy()
 RunService:UnbindFromRenderStep(self.id)
 if self.model then self.model:Destroy() self.model=nil end
end
return M
