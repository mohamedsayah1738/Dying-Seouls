-- First person for Low Vault 01 with the final corrections. Client only, drawn from copies of the real arms and legs. The V5 camera is only read.
-- The supporting hand is on the same spot of the barrier as in third person. Its shoulder and the other limbs hang from the eye.
-- The real body is hidden meanwhile, in this player's own view only. Others see the normal body.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local LowVault=require(script.Parent:WaitForChild("LowVault01Final"))
local sm=LowVault.smooth
local M={}
M.__index=M
local PARTS={}
for _,s in {"Left","Right"} do for _,n in {"UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot"} do table.insert(PARTS,s..n) end end
table.insert(PARTS,"LowerTorso") -- closes the thighs when he looks straight down
M.Settings={
 legs=.75, -- the eye of V5 is ahead of the face, so the legs go this much further forward while they cross
 legsDown=-.25, -- the eye rule goes lower than the head does. The legs follow only this far, or the shoes would look inside the top
 free=Vector3.new(.12,-.10,.25), -- where the free arm sits, from its real place under the eye (out, up, forward)
 steady={1.02,1.20,1.36,1.53}, -- from when to when the free hand steadies him on the way down
 steadyAt=Vector3.new(.92,-.98,-1.55), -- where, seen from the eye
 near=.75, -- an upper arm closer to the eye than this is not drawn
}

function M.new(character,humanoid,root,state,links)
 local self=setmetatable({},M)
 self.character,self.humanoid,self.root,self.state,self.linksOf=character,humanoid,root,state,links
 self.id="LowVaultFirstPersonFinal"
 RunService:BindToRenderStep(self.id,Enum.RenderPriority.Last.Value+62,function(dt) self:draw(dt) end)
 return self
end

function M:build()
 local c=self.character
 local model=Instance.new("Model")
 model.Name="FirstPersonLowVaultFinal"
 local h=Instance.new("Humanoid")
 h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 h.RigType=Enum.HumanoidRigType.R15 -- clothes only draw on R15 limbs with this set
 h.RequiresNeck=false
 h.EvaluateStateMachine=false
 h.Parent=model
 for _,o in c:GetChildren() do
  if o:IsA("Shirt") or o:IsA("Pants") or o:IsA("BodyColors") then o:Clone().Parent=model end
 end
 self.parts={}
 for _,n in PARTS do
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
 if self.model then self.model:Destroy() end
 self.model=model
 self.links=self.linksOf(c)
 self.body=LowVault.new(c,self.humanoid,self.root,self.links)
 return true
end

local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return CFrame.identity end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end
-- shoulder moved by go, wrist where it is: the elbow finds its place between them, nothing gets longer
function M:arm(w,s,go)
 local l=self.links
 local U,L,E=s.."UpperArm",s.."LowerArm",s.."Hand"
 local ou,ol,oe=l[U][2]:Inverse().Position,l[L][2]:Inverse().Position,l[E][2]:Inverse().Position
 local top,mid,stop=w[U]*ou,w[L]*ol,w[E]*oe
 local A,B=(mid-top).Magnitude,(stop-mid).Magnitude
 local top2=top+go
 local d=stop-top2
 local len=math.clamp(d.Magnitude,math.abs(A-B)+.05,A+B-.003)
 local ax=d.Unit
 top2=stop-ax*len -- further away than the arm is long: the shoulder comes along, the hand stays
 local p=mid-top p-=ax*p:Dot(ax)
 if p.Magnitude<.05 then p=-Vector3.yAxis p-=ax*p:Dot(ax) end
 local x=(len*len+A*A-B*B)/(2*len)
 local mid2=top2+ax*x+p.Unit*math.sqrt(math.max(0,A*A-x*x))
 return CFrame.new(top2)*(turn(mid-top,mid2-top2)*w[U].Rotation)*CFrame.new(-ou),CFrame.new(mid2)*(turn(stop-mid,stop-mid2)*w[L].Rotation)*CFrame.new(-ol)
end

function M:hide()
 for _,p in self.character:GetChildren() do
  if p:IsA("Accessory") then p=p:FindFirstChild("Handle") or p end -- hair, when the view was just switched
  if p:IsA("BasePart") then p.LocalTransparencyModifier=1 end
 end
end

function M:draw(dt)
 local s=self.state
 local I=s.info
 local K=M.Settings
 local cam=workspace.CurrentCamera
 local fp=Players.LocalPlayer.CameraMode==Enum.CameraMode.LockFirstPerson and self.character.Parent and self.humanoid.Health>0
 if not fp or not I or not s.on then
  self.info=nil
  if self.model then self.model.Parent=nil end
  return
 end
 if not self.model or self.parts.LeftFoot.Parent~=self.model then if not self:build() then return end end
 if self.info~=I then
  self.info=I
  self.body:begin(I)
 end
 local _,w=self.body:pose(self.root.CFrame,s.age,nil,dt)
 local u=self.body.u
 self.u=u
 local head=self.character:FindFirstChild("Head")
 local eye=w.Head*Vector3.new(0,.12,-(head and head.Size.Z*.5 or .6)+.03)
 local go=cam.CFrame.Position-eye
 self.go=go
 local S=I.foot -- the hand on the barrier is on the side of the foot that pushes
 local O=S=="Left" and "Right" or "Left"
 local side=I.dir:Cross(Vector3.yAxis)*(O=="Right" and 1 or -1)
 -- legs
 local cross=sm(.45,.66,u)*(1-sm(1.20,1.44,u))
 local legs=Vector3.new(go.X,math.max(go.Y,K.legsDown),go.Z)+I.dir*K.legs*cross
 for _,a in {"Left","Right"} do for _,n in {"UpperLeg","LowerLeg","Foot"} do self.parts[a..n].CFrame=w[a..n]+legs end end
 self.parts.LowerTorso.CFrame=w.LowerTorso+legs
 -- the free arm
 local free=go+(side*K.free.X+Vector3.yAxis*K.free.Y+I.dir*K.free.Z)*sm(.2,.5,u)*(1-sm(1.3,1.5,u))
 for _,n in {"UpperArm","LowerArm","Hand"} do self.parts[O..n].CFrame=w[O..n]+free end
 -- coming down, that hand steadies him low at the edge of the picture and sinks away as the walk goes on
 local bal=sm(K.steady[1],K.steady[2],u)*(1-sm(K.steady[3],K.steady[4],u))
 if bal>0 then
  -- seen from the eye: wrist low beside the way ahead, elbow below the edge of the picture
  local e=O=="Right" and 1 or -1
  local l=self.links
  local wrist=Vector3.new(e*K.steadyAt.X,K.steadyAt.Y-.8*(1-bal),K.steadyAt.Z)
  local dir=Vector3.new(e*.30,-.62,.72).Unit -- from the wrist to the elbow
  local x=(Vector3.xAxis-dir*dir.X).Unit
  local fore=CFrame.fromMatrix(Vector3.zero,x,dir,x:Cross(dir))*CFrame.Angles(0,-e*.35,0)
  local ol,oe=l[O.."LowerArm"][2]:Inverse().Position,l[O.."Hand"][2]:Inverse().Position
  local at=l[O.."Hand"][1].Position -- the wrist in the forearm
  self.parts[O.."LowerArm"].CFrame=cam.CFrame*(CFrame.new(wrist)*fore*CFrame.new(-at))
  self.parts[O.."Hand"].CFrame=cam.CFrame*(CFrame.new(wrist)*fore*CFrame.Angles(.25,0,0)*CFrame.new(-oe))
  self.steady=true
 else self.steady=false end
 -- the supporting arm: on the barrier the hand stays where it really is
 local hold=self.body.hold or 0
 local hand=w[S.."Hand"]+go*(1-hold)
 local v={[S.."UpperArm"]=w[S.."UpperArm"]+go,[S.."LowerArm"]=w[S.."LowerArm"]+go,[S.."Hand"]=w[S.."Hand"]+go}
 if hold>0 then
  local move=go*hold -- same as moving the wrist back by this under a shoulder that stays with the eye
  local w2={[S.."UpperArm"]=v[S.."UpperArm"]-move,[S.."LowerArm"]=v[S.."LowerArm"]-move,[S.."Hand"]=hand}
  v[S.."UpperArm"],v[S.."LowerArm"]=self:arm(w2,S,move)
  v[S.."Hand"]=hand
 end
 for n,c in v do self.parts[n].CFrame=c end
 for _,a in {"Left","Right"} do
  local p=self.parts[a.."UpperArm"]
  p.LocalTransparencyModifier=((p.Position-cam.CFrame.Position).Magnitude<K.near or self.steady and a==O) and 1 or 0
 end
 self.model.Parent=cam
 self:hide()
end

function M:destroy()
 RunService:UnbindFromRenderStep(self.id)
 if self.model then self.model:Destroy() self.model=nil end
end
return M
