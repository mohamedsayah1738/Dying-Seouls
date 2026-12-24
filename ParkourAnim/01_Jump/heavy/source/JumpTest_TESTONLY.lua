-- Test copy only: course, cameras and a frame log for the jump work. Nothing in the game reads this.
local T={}
local RS=game:GetService("RunService")
local P=game:GetService("Players").LocalPlayer
local cam=workspace.CurrentCamera
T.O=Vector3.new(0,400,0)
local V=Vector3.new
local function part(f,s,p,c,cf)
 local b=Instance.new("Part") b.Anchored=true b.Size=s b.CFrame=cf or CFrame.new(T.O+p) b.Color=c or Color3.fromRGB(120,122,126) b.Material=Enum.Material.Concrete b.TopSurface=Enum.SurfaceType.Smooth b.Parent=f return b
end
-- runs go toward -Z. Lanes along X: 0 flat, 100/200/300 drops of 3/6/12, 400 stairs up, 500 slope, 600 wall and corner, 700 roof gaps
function T.course()
 if T.f then T.f:Destroy() end
 local f=Instance.new("Folder") f.Name="JumpTestCourse" f.Parent=workspace T.f=f
 for i=0,4 do part(f,V(200,4,300),V(-60+200*i,-2,-100)) end
 local dark=Color3.fromRGB(92,95,100)
 for i=-10,60 do for k=0,4 do part(f,V(200,.02,.06),V(-60+200*k,.01,20-i*4),dark).CanCollide=false end end
 for i,h in {3,6,12} do part(f,V(12,h,24),V(100*i,h/2,-12),Color3.fromRGB(140,132,122)) end
 for i=1,12 do part(f,V(12,.8*i,1.6),V(400,.4*i,-24-i*1.6),Color3.fromRGB(140,132,122)) end
 part(f,V(12,9.6,14),V(400,4.8,-51.8),Color3.fromRGB(140,132,122))
 part(f,V(12,.5,40),nil,Color3.fromRGB(140,132,122),CFrame.new(T.O+V(500,4.5,-34))*CFrame.Angles(math.rad(14),0,0))
 part(f,V(16,14,2),V(600,7,-24),Color3.fromRGB(140,132,122))
 part(f,V(2,14,24),V(609,7,-12),Color3.fromRGB(140,132,122))
 for i=0,3 do part(f,V(12,8,16),V(700,4,-8-i*21),Color3.fromRGB(140,132,122)) end
 -- heavy landing work: 800 a 20 high roof over a lower roof whose near edge is right where a sprint comes down,
 -- 300 also gets 8 and 10 stud blocks beside it
 part(f,V(12,20,24),V(800,10,-12),Color3.fromRGB(140,132,122)) part(f,V(12,8,24),V(800,4,-31.2-12),Color3.fromRGB(140,132,122))
 for i,h in {8,10,12} do part(f,V(8,h,24),V(320+10*i,h/2,-12),Color3.fromRGB(140,132,122)) end
end
function T.go(x,y,z,look)
 local c=P.Character local r=c.HumanoidRootPart
 r.AssemblyLinearVelocity=Vector3.zero
 local p=T.O+V(x,y+3,z) if look=="world" then p=V(x,y,z) end
 local d=typeof(look)=="Vector3" and look or V(0,0,-1)
 c:PivotTo(CFrame.lookAt(p,p+d))
 local q=CFrame.lookAt(p+V(0,1.5,0),p+V(0,1.5,0)+d)
 cam.CFrame=q
end
function T.view(m)
 if (P.CameraMode==Enum.CameraMode.LockFirstPerson)~=(m=="fp") then
  P.CameraMinZoomDistance=m=="fp" and .5 or 8
  P.CameraMode=m=="fp" and Enum.CameraMode.LockFirstPerson or Enum.CameraMode.Classic
 end
end
-- picture only camera: "side", "rear", "front" or nil
local saved
local function restore() if saved then cam.CFrame=saved.c cam.FieldOfView=saved.f saved=nil end end
RS:BindToRenderStep("JTundo",0,restore)
RS.PreSimulation:Connect(restore)
T.cam=nil
RS:BindToRenderStep("JTcam",Enum.RenderPriority.Last.Value+200,function()
 local r=P.Character and P.Character:FindFirstChild("HumanoidRootPart")
 if not T.cam or not r then return end
 saved={c=cam.CFrame,f=cam.FieldOfView}
 local p=r.Position
 local y=T.camY or p.Y
 local d=T.dir or V(0,0,-1)
 local s=d:Cross(V(0,1,0))
 local at=V(p.X,y,p.Z)
 local dist=T.dist or 17
 if T.cam=="side" then cam.CFrame=CFrame.lookAt(at+s*dist+V(0,1,0),at)
 elseif T.cam=="rear" then cam.CFrame=CFrame.lookAt(at-d*dist+V(0,2.2,0),at)
 else cam.CFrame=CFrame.lookAt(at+d*dist+V(0,1,0),at) end
 cam.FieldOfView=T.fov or 34
end)
-- frame log
local N={"LowerTorso","UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
T.N=N T.log={} T.on=false
RS:BindToRenderStep("JTlog",Enum.RenderPriority.Last.Value+100,function(dt)
 if not T.on then return end
 local c=P.Character local r=c.HumanoidRootPart
 local e={t=os.clock(),dt=dt,r=r.CFrame,v=r.AssemblyLinearVelocity,cam=cam.CFrame,fov=cam.FieldOfView,clip=c:GetAttribute("MovementClip"),st=c.Humanoid:GetState().Name,floor=c.Humanoid.FloorMaterial~=Enum.Material.Air,pose=c:GetAttribute("ParkourPose"),p={}}
 for i,n in N do e.p[i]=c[n].CFrame end
 local m=cam:FindFirstChild("FirstPersonJump")
 if m then e.f={} for _,n in N do local q=m:FindFirstChild(n) if q then e.f[n]={q.CFrame,q.LocalTransparencyModifier} end end end
 local a=cam:FindFirstChild("FirstPersonArms")
 if a then e.a={L=a.LeftHand.CFrame,R=a.RightHand.CFrame} end
 table.insert(T.log,e)
end)
function T.rec(b) if b then T.log={} end T.on=b end
local ray=RaycastParams.new() ray.RespectCanCollide=true
local function ground(p) ray.FilterDescendantsInstances={P.Character,cam} local h=workspace:Raycast(p+V(0,1.2,0),V(0,-9,0),ray) return h and h.Position.Y end
local function low(c,s) return c.Y-(math.abs(c.RightVector.Y)*s.X+math.abs(c.UpVector.Y)*s.Y+math.abs(c.LookVector.Y)*s.Z)*.5 end
-- foot slide, sink and jolts from the log. which="p" real body, "f" first person legs
function T.check(which)
 which=which or "p"
 local c=P.Character local o={} local res={slide=0,sinkFoot=0,sinkLeg=0,maxStep=0}
 local last,lv
 local jolt,jw=0,""
 local worst=""
 local idx={} for i,n in N do idx[n]=i end
 local function get(e,n) if which=="p" then return e.p[idx[n]] end return e.f and e.f[n] and e.f[n][1] end
 for k,e in T.log do
  local jumping=(e.pose and tonumber(e.pose:match("|([%d%.]+)|")) or 0)>=10 or e.f
  for _,s in {"Left","Right"} do
   local f=get(e,s.."Foot") if not f then last=nil break end
   local z=c[s.."Foot"].Size
   local b=f*V(0,-z.Y/2,-z.Z*.3)
   local g=ground(b)
   if g and jumping then
    local l=low(f,z)-g
    if l<res.sinkFoot then res.sinkFoot=l res.sinkAt=string.format("%s %.2f",s,e.t-T.log[1].t) end
    local q=low(get(e,s.."LowerLeg"),c[s.."LowerLeg"].Size)-g
    if q<res.sinkLeg then res.sinkLeg=q end
    local pe=T.log[k-1]
    local pf=pe and get(pe,s.."Foot")
    if pf then
     local pb=pf*V(0,-z.Y/2,-z.Z*.3)
     if b.Y-g<.05 and pb.Y-g<.05 then local d=((b-pb)*V(1,0,1)).Magnitude res.slide+=d if d>res.maxStep then res.maxStep=d res.stepAt=string.format("%s %.2f %s",s,e.t-T.log[1].t,tostring(e.pose):sub(1,24)) end end
    end
   end
  end
 end
 for k,v in res do table.insert(o,k.."="..(type(v)=="number" and string.format("%.3f",v) or v)) end
 return table.concat(o,"  ")
end
-- short state history
function T.hist()
 local o={} local last
 for _,e in T.log do
  local code=e.pose and e.pose:match("|([%d%.]+)|") or "?"
  local k=(tonumber(code) or 0)>=10 and tostring(math.floor(tonumber(code)/10)) or (e.pose and e.pose:match("^[^|]*") or "")
  if k~=last then last=k table.insert(o,string.format("%.3f %s code %s y%.2f v%.1f vy%.1f %s",e.t-T.log[1].t,k,code,e.r.Y,(e.v*V(1,0,1)).Magnitude,e.v.Y,e.st)) end
 end
 return table.concat(o,"\n")
end
local P0=P
function T.setup(x,y,z,view,camm,o)
 o=o or {}
 local l=P0.PlayerGui:FindFirstChild("ArmsVersionLabel") if l then l.Enabled=false end
 if not T.bar then for _,g in P0.PlayerGui:GetDescendants() do if g:IsA("Frame") and g.Parent:IsA("Frame") and g.Parent.BackgroundTransparency>.59 and g.Parent.BackgroundTransparency<.61 then T.bar=g end end end
 if not T.f then T.course() end
 T.view(view) T.go(x,y,z,o.look) T.cam=camm T.camY=o.camY T.dist=o.dist or 20 T.fov=o.fov or 34 T.dir=o.dir
 local t=os.clock() while T.bar and T.bar.Size.X.Scale<.99 and os.clock()-t<7 do task.wait() end
 if o.pitch then cam.CFrame=cam.CFrame*CFrame.Angles(math.rad(o.pitch),0,0) end
 task.wait(.3) T.rec(true) return "ok"
end
function T.report(n) T.rec(false) return n.."\n"..T.hist().."\nBODY "..T.check("p").."\nFP "..T.check("f") end
function T.seq() local o={} local last for _,e in T.log do local code=tonumber(e.pose and e.pose:match("|([%d%.]+)|") or 0) or 0 local k=(e.f and "fpjump" or "-")..(e.a and "+v5" or "").." "..tostring(e.clip).." "..(code>=10 and "J"..math.floor(code/10) or (e.pose or ""):match("^[^|]*")) if k~=last then last=k table.insert(o,string.format("%.2f %s y%.1f",e.t-T.log[1].t,k,e.r.Y)) end end return table.concat(o," | ") end
-- turn the view at T.spin degrees a second
RS:BindToRenderStep("JTspin",Enum.RenderPriority.Camera.Value-1,function(dt) if T.spin then local p=cam.CFrame.Position cam.CFrame=CFrame.new(p)*CFrame.Angles(0,math.rad(T.spin)*dt,0)*(cam.CFrame-p) end end)
-- how deep first person parts are in real geometry: rays from the body through each part
function T.deep()
 local c=P.Character local rp=RaycastParams.new() rp.RespectCanCollide=true rp.FilterDescendantsInstances={c,cam}
 local n,legs,arms,eyes,worst,at=0,0,0,0,0,""
 for _,e in T.log do if e.f then n+=1
  local o=e.r.Position
  local function past(p,from) local d=p-from local h=workspace:Raycast(from,d,rp) return h and (d.Magnitude-(h.Position-from).Magnitude)*math.abs(h.Normal:Dot(d.Unit)) or 0 end
  for k,q in e.f do if q[2]<.5 then
   local s=c[k].Size local cf=q[1] local m=0
   for x=-1,1,2 do for y=-1,1,2 do for z=-1,1,2 do local p=cf*V(x*s.X/2,y*s.Y/2,z*s.Z/2) m=math.max(m,past(p,V(o.X,math.max(p.Y,o.Y-2.4),o.Z))) end end end
   if m>.05 then if k:find("Leg") or k:find("Foot") then legs+=1 if m>worst then worst=m at=string.format("%s %.2f",k,e.t-T.log[1].t) end else arms+=1 end end
  end end
  if past(e.cam.Position,V(o.X,e.cam.Position.Y,o.Z))>0 then eyes+=1 end
 end end
 return string.format("fp frames %d  leg parts in a wall %d (worst %.2f %s)  arm parts %d  frames with the eye in a wall %d",n,legs,worst,at,arms,eyes)
end
-- stand on a thin plate h over the floor, T.release() takes it away
function T.plate(h)
 local r=P.Character.HumanoidRootPart
 if T.pl then T.pl:Destroy() end
 T.pl=part(T.f,V(4,.4,4),r.Position-T.O-V(0,3.2,0),Color3.fromRGB(150,150,155))
end
function T.release() if T.pl then T.pl:Destroy() T.pl=nil end end
-- numbers for one landing: hip and head height over the floor, torso lean, knees, feet, speed
function T.curve(t1)
 local idx={} for i,n in N do idx[n]=i end
 local t0,g for i,e in T.log do if not t0 and i>4 and e.v.Y>-3 and math.min(T.log[i-1].v.Y,T.log[i-2].v.Y,T.log[i-3].v.Y)<-8 then t0=e.t end end
 if not t0 then return "no landing" end
 local c=P.Character local o={}
 for _,e in T.log do local u=e.t-t0 if u>-.07 and u<(t1 or .9) then
  local p=function(n) return e.p[idx[n]] end
  local y=ground(e.r.Position) or 0
  local up=function(n) local v=e.r:VectorToObjectSpace(p(n).UpVector) return math.deg(math.atan2(-v.Z,v.Y)) end
  local function knee(s) return math.deg(math.acos(math.clamp(p(s.."UpperLeg").UpVector:Dot(p(s.."LowerLeg").UpVector),-1,1))) end
  local hz=e.r:PointToObjectSpace(p("LowerTorso").Position).Z
  local fl,fr=e.r:PointToObjectSpace(p("LeftFoot").Position),e.r:PointToObjectSpace(p("RightFoot").Position)
  table.insert(o,string.format("%.3f h%.2f z%.2f lean%d/%d hd%.2f k%d/%d f%.2f/%.2f low%.2f/%.2f v%.1f r%.2f %s",u,p("LowerTorso").Y-y,-hz,up("LowerTorso"),up("UpperTorso"),p("Head").Y-y,knee("Left"),knee("Right"),-fl.Z,-fr.Z,low(p("LeftFoot"),c.LeftFoot.Size)-y,low(p("RightFoot"),c.RightFoot.Size)-y,(e.v*V(1,0,1)).Magnitude,e.r.Y-y,tostring(e.pose):match("|([%d%.]+)|") or ""))
 end end
 return table.concat(o,"\n")
end
return T
