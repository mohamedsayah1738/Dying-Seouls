local lp=game.Players.LocalPlayer
local RS=game:GetService("RunService")
local parkour=game.ReplicatedStorage.Parkour
local H={L={},on=true}
local N={"HumanoidRootPart","Head","UpperTorso","LowerTorso","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
local Z0=900
local T0=0
RS.PostSimulation:Connect(function(dt) T0+=dt
 local c=lp.Character local r=c and c:FindFirstChild("HumanoidRootPart") if not r or not H.on then return end
 local e={t=T0,clip=c:GetAttribute("MovementClip") or "?",st=c.Humanoid:GetState().Name,P={}}
 for i,n in N do e.P[i]=c[n].CFrame end
 local v=c:GetAttribute("VaultContact") e.c=v
 table.insert(H.L,e) if #H.L>6000 then table.remove(H.L,1) end
end)
-- what the player sees each drawn frame
H.F={}
RS:BindToRenderStep("VHFP",Enum.RenderPriority.Last.Value+20,function()
 local c=lp.Character if not c or not c:FindFirstChild("LeftHand") then return end
 local cam=workspace.CurrentCamera local e={t=T0,cf=cam.CFrame,fov=cam.FieldOfView,clip=c:GetAttribute("MovementClip") or "?",h={}}
 for i,n in N do e.h[i]=c[n].LocalTransparencyModifier end
 table.insert(H.F,e) if #H.F>6000 then table.remove(H.F,1) end
end)
function H.at(back,x) local c=lp.Character c.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero c:PivotTo(CFrame.new(x or 0,3502.97,Z0+(back or 24))) local cam=workspace.CurrentCamera cam.CFrame=CFrame.lookAt(cam.CFrame.Position,cam.CFrame.Position-Vector3.zAxis) H.L={} H.F={} end
local saved
RS.PreAnimation:Connect(function() if saved then workspace.CurrentCamera.CFrame=saved[1] workspace.CurrentCamera.FieldOfView=saved[2] saved=nil end end)
RS:BindToRenderStep("VHCAM",3000,function()
 if not H.cam then return end
 local r=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") if not r then return end
 local c=workspace.CurrentCamera saved={c.CFrame,c.FieldOfView}
 local p=Vector3.new(0,3500,(H.track and r.Position.Z or math.clamp(r.Position.Z,Z0-7.5,Z0+4.5)))
 local V={wideR={Vector3.new(24,4,-1),Vector3.new(0,2.6,-1)},side={Vector3.new(15,2.9,-.6),Vector3.new(0,2.5,-.6)},left={Vector3.new(-15,2.9,-.6),Vector3.new(0,2.5,-.6)},rear={Vector3.new(6.5,5,11),Vector3.new(0,2.2,-1.5)},rearL={Vector3.new(-6.5,5,11),Vector3.new(0,2.2,-1.5)},front={Vector3.new(-6.5,4.6,-11),Vector3.new(0,2.2,0)},top={Vector3.new(.01,17,.4),Vector3.new(0,2,-.5)}}
 local q=V[H.cam] c.CFrame=CFrame.lookAt(p+q[1],p+q[2]) c.FieldOfView=H.fov or 38
end)
RS.RenderStepped:Connect(function() if H.cam and lp.Character then for _,p in lp.Character:GetDescendants() do if p:IsA("BasePart") or p:IsA("Decal") then p.LocalTransparencyModifier=0 end end end end)
local g=Instance.new("ScreenGui") g.IgnoreGuiInset=true g.DisplayOrder=99 g.Name="VHMARK" g.ResetOnSpawn=false g.Parent=lp.PlayerGui
local m=Instance.new("Frame",g) m.Size=UDim2.fromOffset(14,14) m.BorderSizePixel=0
RS.RenderStepped:Connect(function() local c=lp.Character m.BackgroundColor3=c and c:GetAttribute("MovementClip")=="Vault" and (H.v=="02" and Color3.new(0,1,0) or H.v=="01" and Color3.new(1,1,0) or Color3.new(1,0,0)) or Color3.new(0,0,1) end)
function H.hud(on) for _,x in lp.PlayerGui:GetChildren() do if x:IsA("ScreenGui") and x~=g then x.Enabled=on end end end
local function num(x) return string.format("%.3f",x) end
local function cf(c) local x,y,z,a,b,d,e,f,g2,h,i,j=(c-Vector3.new(0,3500,Z0)):GetComponents() return table.concat({num(x),num(y),num(z),num(a),num(b),num(d),num(e),num(f),num(g2),num(h),num(i),num(j)},",") end
function H.dump(pre,post)
 local s,en for i,e in H.L do if e.clip=="Vault" then s=s or i en=i end end
 if not s then return "no vault "..(lp.Character:GetAttribute("ParkourLast") or "") end
 local o={"names,"..table.concat(N,",")} local t0=H.L[s].t
 for i=math.max(1,s-(pre or 25)),math.min(#H.L,en+(post or 40)) do local e=H.L[i] local q={num(e.t-t0),e.clip,e.st} for _,c in e.P do table.insert(q,cf(c)) end table.insert(o,table.concat(q,",")) end
 local c=H.L[en].c if c then table.insert(o,"contact,"..num(c.X)..","..num(c.Y-3500)..","..num(c.Z-Z0)) end
 for _,e in H.F do if e.t>t0-.3 and e.t<H.L[en].t+.6 then local q={"F",num(e.t-t0),num(e.fov),cf(e.cf)}  table.insert(o,table.concat(q,",")) end end
 return table.concat(o,"\n")
end
function H.sum()
 local s,en for i,e in H.L do if e.clip=="Vault" then s=s or i en=i end end
 if not s then return "no vault "..tostring(lp.Character:GetAttribute("ParkourLast")) end
 local a,b=H.L[s],H.L[en+1] or H.L[en]
 return string.format("vault %.3fs z %.2f > %.2f h=%s next %s frames %d",b.t-a.t,a.P[1].Z-Z0,b.P[1].Z-Z0,tostring(lp.Character:GetAttribute("ParkourLast")),b.clip,en-s+1)
end

function H.sum2()
 local s,en for i,e in H.L do if e.clip=="Vault" then s=s or i en=i end end
 if not s then return "no vault "..tostring(lp.Character:GetAttribute("ParkourLast")) end
 local o={tostring(lp.Character:GetAttribute("VaultStats"))}
 local q={}
 for i=math.max(2,s-3),math.min(#H.L,en+30) do local a,b=H.L[i-1],H.L[i] local d=(b.P[1].Position-a.P[1].Position)*Vector3.new(1,0,1) local dt=math.max(b.t-a.t,1e-3) table.insert(q,string.format("%.1f",d.Magnitude/dt)) end
 table.insert(o,"frames "..(en-s+1).." time "..string.format("%.3f",H.L[en].t-H.L[s].t).." speed "..table.concat(q," "))
 return table.concat(o,"\n")
end
-- barrier size, seen by this client only. extra: more barriers behind it, gap apart
local lane=workspace:WaitForChild("SpeedVaultLane_TESTONLY")
function H.dim(top,depth,extra,gap,width)
 local b=lane.Barrier b.Size=Vector3.new(width or 14,top,depth) b.Position=Vector3.new(0,3500+(H.base or 0)+top/2,Z0-depth/2)
 for _,x in lane:GetChildren() do if x.Name=="Extra" then x:Destroy() end end
 for i=1,extra or 0 do local c=b:Clone() c.Name="Extra" c.Position-=Vector3.new(0,0,gap*i) c.Parent=lane end
end
function H.ver(v) H.v=v or "02" parkour:SetAttribute("OldVault",v=="old" or nil) if v~="old" then parkour:SetAttribute("SpeedVaultVersion",H.v) end end
-- extra blocks, seen by this client only: {x,y,z,width,height,depth} from the front of the barrier, z runs forward
function H.blocks(t) for _,x in lane:GetChildren() do if x.Name=="Block" then x:Destroy() end end for _,b in t or {} do local p=lane.Barrier:Clone() p.Name="Block" p.Size=Vector3.new(b[4],b[5],b[6]) p.Position=Vector3.new(b[1],3500+b[2]+b[5]/2,Z0-b[3]-b[6]/2) p.Parent=lane end end
-- plays the recorded run again on a still copy, at any speed and from any side
function H.replay(rate,cam,pre,post,fov)
 local s,en for i,e in H.L do if e.clip=="Vault" then s=s or i en=i end end
 if not s then return "none" end
 local L=table.clone(H.L) H.on=false
 local c=lp.Character c.Archivable=true
 local g2=c:Clone() for _,x in g2:GetDescendants() do if x:IsA("LuaSourceContainer") or x:IsA("Constraint") or x:IsA("Motor6D") or x:IsA("WeldConstraint") then x:Destroy() elseif x:IsA("BasePart") then x.CanCollide=false x.CanQuery=false x.LocalTransparencyModifier=0 end end
 g2.Name="REPLAY" for _,n in N do g2[n].Anchored=true end
 local extra={} for _,p in g2:GetDescendants() do if p:IsA("BasePart") and p.Parent~=g2 then p.Anchored=true local head=c.Head table.insert(extra,{p,head.CFrame:ToObjectSpace(c:FindFirstChild(p.Parent.Name) and c[p.Parent.Name]:FindFirstChild(p.Name) and c[p.Parent.Name][p.Name].CFrame or head.CFrame)}) end end
 g2.Parent=workspace
 c:PivotTo(CFrame.new(0,3502.97,Z0+28)) H.track=false
 local t0=L[s].t local a,b=t0-(pre or .2),L[en].t+(post or .25)
 H.ghost=true local t=a local i=1
 local V=cam
 while t<b do
  local dt=RS.RenderStepped:Wait() t+=dt*rate
  while i<#L-1 and L[i+1].t<t do i+=1 end
  local w=math.clamp((t-L[i].t)/math.max(L[i+1].t-L[i].t,1e-4),0,1)
  for k,n in N do g2[n].CFrame=L[i].P[k]:Lerp(L[i+1].P[k],w) end
  for _,e in extra do e[1].CFrame=g2.Head.CFrame*e[2] end
  H.view={V[1],V[2],fov or 34,V[3] and g2.HumanoidRootPart.Position.Z}
  H.rt=t-t0
 end
 H.ghost=false H.view=nil g2:Destroy() H.on=true
 return "done"
end
RS:BindToRenderStep("VHCAM2",3001,function()
 if not H.view then return end
 local c=workspace.CurrentCamera saved=saved or {c.CFrame,c.FieldOfView}
 local o=Vector3.new(0,3500,H.view[4] or Z0) c.CFrame=CFrame.lookAt(o+H.view[1],o+H.view[2]) c.FieldOfView=H.view[3]
end)
-- list of runs. KeypadZero goes to the next one and keeps the numbers of the last
H.R={} H.plan={} H.n=0
function H.setup(p)
 H.ver(p.v) H.blocks(p.blocks) H.cam=p.cam H.fov=p.fov H.track=p.track
 H.base=p.base H.dim(p.top or 3,p.depth or 1.4,p.extra,p.gap)
 local yaw=math.rad(p.yaw or 0)
 local fp=p.cam==nil
 if lp.CameraMode~=(fp and Enum.CameraMode.LockFirstPerson or Enum.CameraMode.Classic) then
  if fp then lp.CameraMinZoomDistance=.5 lp.CameraMode=Enum.CameraMode.LockFirstPerson else lp.CameraMinZoomDistance=8 lp.CameraMode=Enum.CameraMode.Classic end
 end
 local d=Vector3.new(-math.sin(yaw),0,-math.cos(yaw))
 local at=Vector3.new(p.x or 0,3502.97+(p.base or 0),Z0)-d*p.back
 local c=lp.Character c.HumanoidRootPart.AssemblyLinearVelocity=Vector3.zero c:PivotTo(CFrame.lookAt(at,at+d))
 local cam=workspace.CurrentCamera cam.CFrame=CFrame.lookAt(cam.CFrame.Position,cam.CFrame.Position+d)
 H.L={} H.F={}
end
function H.keep() if H.n>0 then local p=H.plan[H.n] H.R[H.n]={sum=H.sum2(),dump=H.dump(8,30)} end end
game:GetService("UserInputService").InputBegan:Connect(function(k)
 if k.KeyCode==Enum.KeyCode.KeypadZero then H.keep() H.n+=1 local p=H.plan[H.n] if p then H.setup(p) end end
end)
function H.report() local o={} for i,r in H.R do table.insert(o,i.." "..string.sub(r.sum,1,H.long or 330)) end return table.concat(o,"\n") end

-- LOW VAULT helpers -------------------------------------------------------
local HULL={}
for n,t in require(game.ReplicatedStorage.TMP_HULL) do local o={} for q in string.gmatch(t,"[^|]+") do local v=string.split(q," ") table.insert(o,Vector3.new(tonumber(v[1]),tonumber(v[2]),tonumber(v[3]))) end HULL[n]=o end
H.HULL=HULL
local function span() local s,en for i,e in H.L do if e.clip=="Vault" then s=s or i en=i end end return s,en end
local function low(e,n) local c for i,x in N do if x==n then c=e.P[i] end end local y,z,x=9,0,0 for _,p in HULL[n] do local w=c*p if w.Y-3500<y then y=w.Y-3500 z=w.Z-Z0 x=w.X end end return y,z,x end
-- worst clearance to the barrier per part, + free, - inside, with the time
function H.clear(p,a,b)
 local s,en=span() if not s then return "no vault" end local t0=H.L[s].t local best={}
 local top,dep=(p.base or 0)+(p.top or 3),p.depth or 1.4
 for i=s,math.min(#H.L,en+12) do local e=H.L[i] for k,n in N do if HULL[n] then for _,q in HULL[n] do local w=e.P[k]*q local d=math.max(w.Z-Z0,Z0-dep-w.Z,w.Y-3500-top) if not best[n] or d<best[n][1] then best[n]={d,e.t-t0,w.Y-3500-top} end end end end end
 local o={} for n,e in best do if e[1]<.35 then table.insert(o,string.format("%s %.2f@%.2f",(string.gsub(string.gsub(n,"Left","L."),"Right","R.")),e[1],e[2])) end end table.sort(o) return table.concat(o,", ")
end
-- compact time line, every k-th frame: time clip rootz rooty speed hip | left hand low,z | left foot low,z | right foot low,z
function H.line(k,pre,post)
 local s,en=span() if not s then return "no vault, last "..tostring(lp.Character:GetAttribute("ParkourLast")) end local o={} local t0=H.L[s].t
 for i=math.max(4,s-(pre or 12)),math.min(#H.L,en+(post or 20)),k or 3 do local e,b=H.L[i],H.L[i-3] local d=(e.P[1].Position-b.P[1].Position)*Vector3.new(1,0,1)
  local hy,hz=low(e,"LeftHand") local ry,rz=low(e,"RightHand") local ly,lz=low(e,"LeftFoot") local fy,fz=low(e,"RightFoot")
  table.insert(o,string.format("%.3f %s z%.2f y%.2f v%.1f pel%.2f | LH %.2f z%.2f RH %.2f z%.2f | LF %.2f z%.2f | RF %.2f z%.2f",e.t-t0,string.sub(e.clip,1,5),e.P[1].Z-Z0,e.P[1].Y-3500,d.Magnitude/math.max(e.t-b.t,1e-3),e.P[4].Y-3500,hy,hz,ry,rz,ly,lz,fy,fz)) end
 return table.concat(o,"\n")
end
-- all parts, position and quaternion
function H.pack(k,a,b)
 local s,en=span() if not s then return "none" end local t0=H.L[s].t local o={} local cnt=0
 for i=1,#H.L do local e=H.L[i] local t=e.t-t0 if t>=a and t<=b then cnt+=1 if cnt%k==0 then local q={string.format("%.3f",t),e.clip} for _,c in e.P do local ax,an=c:ToAxisAngle() local r=ax*an local p=c.Position-Vector3.new(0,3500,Z0) table.insert(q,string.format("%.2f %.2f %.2f %.2f %.2f %.2f",p.X,p.Y,p.Z,r.X,r.Y,r.Z)) end table.insert(o,table.concat(q,";")) end end end
 return table.concat(o,"\n")
end
function H.cams(k) local o={} local s,en=span() if not s then return "none" end local t0=H.L[s].t for i,e in H.F do local t=e.t-t0 if t>-.3 and t<1.5 and i%(k or 4)==0 then local p=e.cf.Position-Vector3.new(0,3500,Z0) local l=e.cf.LookVector local _,_,r=e.cf:ToOrientation() table.insert(o,string.format("%.3f p %.2f %.2f %.2f look %.3f %.3f %.3f roll %.2f fov %.1f",t,p.X,p.Y,p.Z,l.X,l.Y,l.Z,math.deg(r),e.fov)) end end return table.concat(o,"\n") end
H.LOG={}
function H.watch() local c=lp.Character local T=os.clock() c:GetAttributeChangedSignal("MovementClip"):Connect(function() local v=c.HumanoidRootPart.AssemblyLinearVelocity*Vector3.new(1,0,1) table.insert(H.LOG,string.format("%d %.2f %s last %s y %.1f",H.n,os.clock()-T,tostring(c:GetAttribute("MovementClip")),tostring(c:GetAttribute("ParkourLast")),c.HumanoidRootPart.Position.Y-3500)) end) end
function H.keep() if H.n>0 then local p=H.plan[H.n] H.R[H.n]={sum=H.sum(),dump="",line=H.line(p.k or 3),clear=H.clear(p),pack=p.pack and H.pack(p.pack,-.25,1.35),cams=p.cams and H.cams(4)} end end
return H
