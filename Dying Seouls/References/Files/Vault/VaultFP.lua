-- First person speed vault (Option B). Client only, drawn from copies of the real legs and left arm.
-- The V5 eye is ahead of the body, so the copies move forward under it. The camera is only read.
-- The real body is hidden meanwhile, in this player's own view only. Others see the normal body.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local SpeedVault=require(script.Parent:WaitForChild("SpeedVault01"))
local sm=SpeedVault.smooth
local M={}
M.__index=M
local LEGS={"LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
local ARM={"LeftUpperArm","LeftLowerArm","LeftHand"} -- the upper arm only shows on runs that look along the arm, see angled
M.Settings={behind=0,most=2,arm=.5,drop=0} -- hips this far behind the eye, most the legs move, how far the arm moves

function M.new(character,humanoid,root,v5,state,links)
 local self=setmetatable({},M)
 self.character,self.humanoid,self.root,self.v5,self.state,self.linksOf=character,humanoid,root,v5,state,links
 self.id="VaultFirstPerson"
 RunService:BindToRenderStep(self.id,Enum.RenderPriority.Last.Value+62,function(dt) self:draw(dt) end)
 return self
end

function M:build()
 local c=self.character
 local model=Instance.new("Model")
 model.Name="FirstPersonVault"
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
 for _,list in {LEGS,ARM} do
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
 self.tail=.1
 if self.model then self.model.Parent=nil end
end

function M:draw(dt)
 local s=self.state
 local I=s.info
 local fp=Players.LocalPlayer.CameraMode==Enum.CameraMode.LockFirstPerson and self.character.Parent and self.humanoid.Health>0
 if not fp or not I or not s.on then
  if self.info then self:drop() end
  -- the real arm is still in its vault pose for a frame. Keep it out of sight until the run has taken over
  if fp and (self.tail or 0)>0 then
   self.tail-=dt
   for _,n in ARM do local p=self.character:FindFirstChild(n) if p then p.LocalTransparencyModifier=1 end end
  end
  return
 end
 if not self.model or not self.parts.LeftFoot or self.model:FindFirstChild("LeftFoot")~=self.parts.LeftFoot then if not self:build() then return end end
 if self.info~=I then
  self.info=I
  local own=table.clone(I)
  local from={}
  for n,l in self.links do from[n]=l[4].Transform end
  own.before=function() return from end
  self.body:begin(own)
  self.age=0
  -- looking to the left of the barrier brings the elbow into view, so the arm needs its upper part there
  self.angled=I.dir:Cross(workspace.CurrentCamera.CFrame.LookVector).Y>.2
 end
 self.age=s.age
 local base=self.root.CFrame
 local _,w=self.body:pose(base,self.age,nil,dt)
 local t=self.body.t
 local cam=workspace.CurrentCamera
 local K=M.Settings
 -- under the eye while the legs go by, back on the body before and after
 local k=sm(.14,.22,t)*(1-sm(.46,.56,t))
 local eye=(cam.CFrame.Position-w.LowerTorso.Position):Dot(I.dir)
 local go=I.dir*(math.clamp(eye-K.behind,0,K.most)*k)-Vector3.yAxis*(K.drop*k)
 local arm=I.dir*(self.angled and 0 or K.arm*sm(.15,.22,t))
 self.shift=go
 self.model.Parent=cam
 for _,n in LEGS do self.parts[n].CFrame=w[n]+go end
 for _,n in ARM do self.parts[n].CFrame=w[n]+arm end
 local armGone=t>.36 and 1 or 0 -- by then it is far behind the eye
 for _,n in ARM do self.parts[n].LocalTransparencyModifier=(n=="LeftUpperArm" and not self.angled) and 1 or armGone end
 local legGone=(t<.10 or t>.60) and 1 or 0
 for _,n in LEGS do self.parts[n].LocalTransparencyModifier=legGone end
 for _,p in self.character:GetChildren() do if p:IsA("BasePart") then p.LocalTransparencyModifier=1 end end
 -- the sprint arms come back on the step that follows the left foot. Set while they are faded out
 local left=I.time-s.age
 if left<.12 and self.v5.weight<.05 then self.v5.phase=(.07-left/self.v5.Settings.stride)%1 end
end

function M:destroy()
 RunService:UnbindFromRenderStep(self.id)
 if self.model then self.model:Destroy() self.model=nil end
end
return M
