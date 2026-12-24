-- Jump 03. Third person jumping, falling and landing, built on the approved poses (JumpPoseData).
-- One instance per character. pose() gives the joint transforms for one frame.
-- The state is one number so it travels on the existing pose channel:
--  air      10*kind + a          a = seconds since takeoff (walking off an edge starts at the top of the arc)
--  landing  10*kind + level + u  u = seconds since contact, level = how hard (0 = level jump)
-- kinds: 1 standing, 2 run off the right foot, 3 run off the left foot, 4 and 5 the same at walking pace,
--        6 standing landing, 7 run landing on the left foot, 8 on the right foot, 9 and 10 at walking pace
local parkour=script.Parent
local Poses=require(parkour:WaitForChild("JumpPoses"))
local D=require(parkour:WaitForChild("JumpPoseData"))
local config=require(parkour:WaitForChild("Config"))
local G=config.Gravity
local V0=math.sqrt(2*G*config.JumpHeight)
local TOP=V0/G
local cf,rot,rad=CFrame.new,CFrame.Angles,math.rad
local M={TOP=TOP}
local HARD=config.Fall.RollMin

local PARENT={LowerTorso="HumanoidRootPart",UpperTorso="LowerTorso",Head="UpperTorso"}
local ORDER={"LowerTorso","UpperTorso","Head"}
for _,s in {"Left","Right"} do
 for i,n in {"UpperArm","LowerArm","Hand"} do PARENT[s..n]=i==1 and "UpperTorso" or s..({"UpperArm","LowerArm"})[i-1] table.insert(ORDER,s..n) end
 for i,n in {"UpperLeg","LowerLeg","Foot"} do PARENT[s..n]=i==1 and "LowerTorso" or s..({"UpperLeg","LowerLeg"})[i-1] table.insert(ORDER,s..n) end
end
M.order=ORDER
-- the hips and legs lead, the chest follows, then the arms from the shoulder out
local DELAY={UpperTorso=.012,Head=.022,LeftUpperArm=.018,RightUpperArm=.018,LeftLowerArm=.032,RightLowerArm=.032,LeftHand=.045,RightHand=.045}

local function smooth(a,b,x)
 local w=math.clamp((x-a)/(b-a),0,1)
 return w*w*w*(w*(w*6-15)+10)
end
M.smooth=smooth
local function level(h) return math.clamp(1+math.floor((h-2.5)/1.5+.5),1,9) end
local function heightOf(l) return l==0 and 3.1 or 2.5+(l-1)*1.5 end
M.level=level
-- how much of the heavy landing plays: nothing up to a 7 stud fall, all of it from 11.5
local function heavy(h) return math.clamp((h-7)/4.5,0,1) end

function M.links(character)
 local links={}
 for _,o in character:GetDescendants() do
  if o:IsA("AnimationConstraint") then
   local a,b=o.Attachment0,o.Attachment1
   if a and b and a.Parent.Parent==character and b.Parent.Parent==character then links[b.Parent.Name]={a.CFrame,b.CFrame:Inverse(),b.Parent,o} end
  elseif o:IsA("Motor6D") and o.Part0 and o.Part1 and o.Part1.Parent==character then
   links[o.Part1.Name]={o.C0,o.C1:Inverse(),o.Part1,o}
  end
 end
 return links
end

-- rotation as a vector (axis times angle)
local function log(c)
 local axis,ang=c:ToAxisAngle()
 if ang>math.pi then ang-=2*math.pi end
 return axis*ang
end
local function exp(v)
 local m=v.Magnitude
 return m<1e-6 and CFrame.identity or CFrame.fromAxisAngle(v/m,m)
end

function M.new(character,humanoid,root,links)
 local self={}
 local H=humanoid.HipHeight+root.Size.Y*.5
 local scale=H/2.974
 Poses.setup(character)
 local size={}
 for _,n in ORDER do size[n]=character[n].Size end

 -- approved pose -> joint transforms
 local function joints(p,air)
  Poses.setup(character)
  p=table.clone(p)
  p.hip=air and H+(air-.714)*scale or p.hip*scale
  p.z=(p.z or 0)*scale
  for _,k in {"ll","rl"} do
   if p[k].f then p[k]=table.clone(p[k]) p[k].f*=scale p[k].x*=scale end
  end
  local v=Poses.solve(p)
  v.HumanoidRootPart=cf(0,H,0)
  local t={}
  for _,n in ORDER do
   local l=links[n]
   t[n]=l[1]:Inverse()*v[PARENT[n]]:ToObjectSpace(v[n])*l[2]:Inverse()
  end
  return t
 end
 local function mix(a,b,w)
  if w<=0 then return a elseif w>=1 then return b end
  local t={}
  for n,c in a do t[n]=c:Lerp(b[n],w) end
  return t
 end
 -- same pose with some angles changed
 local function with(p,change)
  p=table.clone(p)
  for k,c in change do
   if type(c)=="table" then p[k]=table.clone(p[k]) for kk,x in c do p[k][kk]=(p[k][kk] or 0)+x end else p[k]=(p[k] or 0)+c end
  end
  return p
 end

 -- keyed curve through poses, eased, no overshoot (Fritsch-Carlson), each body part on its own small delay
 local function curve(keys,push)
  local c={t={},q={}}
  for i,k in keys do c.t[i]=k[1] end
  for _,n in ORDER do
   local q={}
   for i,k in keys do
    local x,y,z,w
    local axis,ang=k[2][n]:ToAxisAngle()
    local s=math.sin(ang/2)
    x,y,z,w=axis.X*s,axis.Y*s,axis.Z*s,math.cos(ang/2)
    local o=q[i-1]
    if o and o[1]*x+o[2]*y+o[3]*z+o[4]*w<0 then x,y,z,w=-x,-y,-z,-w end
    local p=k[2][n].Position
    q[i]={x,y,z,w,p.X,p.Y,p.Z}
   end
   local m={}
   for i=1,#q do m[i]={0,0,0,0,0,0,0} end
   for i=2,#q-1 do
    local h0,h1=c.t[i]-c.t[i-1],c.t[i+1]-c.t[i]
    for j=1,7 do
     local d0,d1=(q[i][j]-q[i-1][j])/h0,(q[i+1][j]-q[i][j])/h1
     if d0*d1>0 then
      local a,b=2*h1+h0,h1+2*h0
      m[i][j]=(a+b)/(a/d0+b/d1)
     end
    end
   end
   -- a heavy landing starts at speed: the body is still coming down when the feet touch
   if push then for j=1,7 do m[1][j]=push*(q[2][j]-q[1][j])/(c.t[2]-c.t[1]) end end
   c.q[n]={q,m}
  end
  return c
 end
 local function sample(c,time)
  local out={}
  local T=c.t
  for _,n in ORDER do
   local t=math.clamp(time-(DELAY[n] or 0),T[1],T[#T])
   local i=1
   while i<#T-1 and T[i+1]<t do i+=1 end
   local q,m=c.q[n][1],c.q[n][2]
   local h=T[i+1]-T[i]
   local u=(t-T[i])/h
   local h00,h10,h01,h11=(1+2*u)*(1-u)^2,u*(1-u)^2*h,u*u*(3-2*u),u*u*(u-1)*h
   local r={}
   for j=1,7 do r[j]=h00*q[i][j]+h10*m[i][j]+h01*q[i+1][j]+h11*m[i+1][j] end
   local len=math.sqrt(r[1]^2+r[2]^2+r[3]^2+r[4]^2)
   out[n]=cf(r[5],r[6],r[7],r[1]/len,r[2]/len,r[3]/len,r[4]/len)
  end
  return out
 end

 -- air -----------------------------------------------------------------------------------------
 local C1=joints(D.C1,0)
 local C1L=joints(with(Poses.mirror(D.C1),{}),0)
 local A3=joints(D.A3,.03)
 local A3b=joints(with(D.A3,{ll={thigh=7,knee=8},rl={thigh=-4,knee=6},ra={out=7,fwd=-6},la={out=9,fwd=5},chest={lean=2}}),.02)
 local A2=joints(D.A2)
 local A2b=joints({hips=D.A2.hips,chest=D.A2.chest,head=D.A2.head,ra=with(D.A2,{ra={fwd=6,out=4}}).ra,la=with(D.A2,{la={fwd=6,out=4}}).la,
  ll={thigh=4,knee=10,pitch=52,spread=4},rl={thigh=-4,knee=8,pitch=54,spread=4}},.02)
 local air={}
 air[1]=curve({{0,A2},{.045,A2b},{.20,A3},{.345,A3b},{.56,C1},{1.1,C1L},{1.7,C1}})
 local prep,touch={},{}
 prep.two,touch.two=joints(D.A4,-.03),joints(D.A5)
 -- a hard landing with forward speed brakes: the feet arrive further ahead of the hips
 touch.brake=joints(with(D.A5,{ll={f=.34},rl={f=.34}}))
 local function runAir(s)
  local lead,push=s=="R" and "ll" or "rl",s=="R" and "rl" or "ll"
  local la,ta=s=="R" and "la" or "ra",s=="R" and "ra" or "la"
  local b2,b3=D["B2"..s],D["B3"..s]
  local p2=joints(b2)
  -- foot just off the ground: the push leg finishes straight behind, the free knee tops out
  local off=table.clone(b2)
  off[push]={thigh=-24,knee=12,pitch=64,spread=3}
  off[lead]=with(b2,{[lead]={thigh=2,knee=-14}})[lead]
  local p2b=joints(off,.03)
  local p3=joints(b3,.03)
  local p3b=joints(with(b3,{[lead]={thigh=-7,knee=-12,pitch=2},[push]={thigh=6,knee=4},[la]={fwd=-5,out=5},[ta]={fwd=4,out=5},chest={lean=-3}}),.02)
  return {{0,p2},{.045,p2b},{.19,p3},{.335,p3b},{.56,s=="R" and C1 or C1L},{1.1,s=="R" and C1L or C1},{1.7,s=="R" and C1 or C1L}},joints(D["B4"..s],-.03),joints(D["B5"..s])
 end
 for i,s in {"R","L"} do
  local keys,p,t=runAir(s)
  air[i+1]=curve(keys) prep[i+1]=p touch[i+1]=t
  -- walking pace: between the standing and the running version of the same pose
  local a={{0,A2},{.045,A2b},{.20,A3},{.345,A3b}}
  local w={}
  for k,key in keys do w[k]={key[1],a[k] and mix(a[k][2],key[2],.5) or key[2]} end
  air[i+3]=curve(w) prep[i+3]=mix(prep.two,p,.6) touch[i+3]=mix(touch.two,t,.65)
 end
 prep[1],touch[1]=prep.two,touch.two

 -- heavy fall: arms stay up and wide, legs reach out ahead, more so at speed because the body travels on
 local prepH,touchH={},{}
 prepH[1],touchH[1]=joints(with(D.HP,{ll={thigh=-6,knee=4},rl={thigh=-8,knee=4}}),-.03),joints(with(D.HT,{ll={f=-.22,x=-.03},rl={f=-.24,x=-.03}}))
 local far=joints(with(D.HT,{hip=-.05,ll={f=.42},rl={f=.40}}))
 local near=joints(with(D.HT,{ll={f=.10},rl={f=.10}}))
 local reachOut=joints(D.HP,-.03)
 for i=2,5 do prepH[i]=reachOut touchH[i]=i<=3 and far or near end

 -- landings ------------------------------------------------------------------------------------
 local land={}
 local LEGS={LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=true}
 -- legs and hips first, chest later, arms last
 local function lag(a,b,hips,chest,arms)
  local t={}
  for n,c in a do t[n]=c:Lerp(b[n],(LEGS[n] or n=="LowerTorso") and hips or (n=="UpperTorso" or n=="Head") and chest or arms) end
  return t
 end
 local function heavyLanding(kind,h)
  local w=heavy(h)
  if kind==6 then
   local deep=math.clamp((h-3)/9,0,1)
   local first=mix(touch.two,touchH[1],w)
   local was=mix(joints(D.A6),joints(D.C4),deep)
   local s1,s2=mix(was,joints(D.S1),w),mix(was,joints(D.S2),w)
   local s3=mix(mix(joints(D.A7),joints(D.A6),.6),joints(D.S3),w)
   local s4=mix(joints(D.A7),joints(D.S4),w)
   return {curve=curve({{0,first},{.05,lag(first,s1,.60,.30,.22)},{.105,lag(first,s1,.89,.68,.58)},{.17,s1},{.235,s2},{.41,s3},{.65,s4},{.88,joints(D.A7)}},1.35),out={.56+.12*w,.86+.10*w},len=.86+.10*w,settle=w}
  end
  local s=(kind==7 or kind==9) and "R" or "L"
  local flip=s=="L"
  local walk=kind>=9
  local first=mix(touch.brake,touchH[walk and 4 or 2],w)
  local function P(p) return flip and Poses.mirror(p) or p end
  -- a shorter fall stays higher and more upright
  local up={hip=.36*(1-w),hips={lean=-14*(1-w)},chest={lean=-16*(1-w)}}
  local h1,h2=joints(with(P(D.H1),up)),joints(with(P(D.H2),up))
  local h3=joints(with(P(D.H3),{hip=.16*(1-w),chest={lean=-8*(1-w)}}))
  local h4=joints(P(D.C5))
  local h5=joints(with(P(D.C5),{hip=.20,hips={lean=-9},chest={lean=-8}}))
  local h6=joints(with(P(D.C5),{hip=.44,hips={lean=-16},chest={lean=-14}}))
  return {hard=true,step=flip and "Left" or "Right",lift=.20,plant=.38,body=walk and {.40,.70} or {.38,.60+.04*w},
   curve=curve({{0,first},{.05,lag(first,h1,.60,.30,.22)},{.10,lag(first,h1,.89,.68,.58)},{.16,h1},{.22,h2},{.30,h3},{.38,h4},{.44,h5},{.52,h6}},1.35),
   out=walk and {.38,.60} or {.37,.49},len=walk and .70 or .62+.04*w}
 end
 local function landing(kind,lv)
  local key=kind*10+lv
  if land[key] then return land[key] end
  local h=heightOf(lv)
  local c
  if h>=HARD then c=heavyLanding(kind,h)
  elseif kind==6 then
   local deep=math.clamp((h-3)/9,0,1)
   local low=mix(joints(D.A6),joints(D.C4),deep)
   local up=mix(joints(D.A7),joints(D.A6),.22+.2*deep)
   c={curve=curve({{0,touch.two},{.17-.01*deep,low},{.20+.06*deep,low},{.38+.12*deep,up},{.54+.2*deep,joints(D.A7)}}),out={.40+.16*deep,.62+.24*deep},len=.62+.24*deep}
  else
   local s=(kind==7 or kind==9) and "R" or "L"
   local C2,C3=D.C2,table.clone(D.C3)
   -- at sprint speed the back toe rides just over the ground, touching would drag it along
   C3.rl=with(C3,{rl={h=.16}}).rl
   if s=="L" then C2,C3=Poses.mirror(C2),Poses.mirror(C3) end
   local low,tc
   if lv==0 then low,tc=joints(D["B6"..s]),.06
   else
    local w=math.clamp((h-3)/3,0,1)
    low,tc=mix(joints(C2),joints(C3),w),.06+.045*w
   end
   local first=touch[s=="R" and 2 or 3]
   local walk=kind>=9
   if walk then first=touch[s=="R" and 4 or 5] low=mix(low,joints(D.A6),.18) tc+=.05 end
   c={curve=curve({{0,first},{tc,low},{tc+.05,low}}),out=walk and {tc*.8,tc+.24} or {tc*.65,tc+.11},len=walk and tc+.24 or tc+.13}
  end
  land[key]=c
  return c
 end
 self.joints,self.with,self.mix=joints,with,mix
 self.data=D
 function self:rest() self.stand=self.stand or joints(D.A7) return self.stand end
 function self:length(kind,lv) return landing(kind,lv).len end
 -- frame of the run (or time of the walk) that belongs to this moment of the landing
 function self:phase(kind,lv,u,speed)
  local c=landing(kind,lv)
  local left=kind==7 or kind==9
  if c.hard then left=not left end
  local since=c.hard and u-c.plant or u
  if kind>=9 then return (left and (c.hard and .03 or .119) or (c.hard and .465 or .554))+since*math.clamp(speed/config.Walk,.2,1.6) end
  return (left and 0 or 8)+(c.hard and 4.75 or 5.25)+30*since*math.clamp(speed/13.5,.2,1.6)
 end
 M.isHard=function(lv) return heightOf(lv)>=HARD end

 -- world helpers -------------------------------------------------------------------------------
 local rays=RaycastParams.new()
 rays.FilterType=Enum.RaycastFilterType.Exclude
 rays.RespectCanCollide=true
 rays.FilterDescendantsInstances={character,workspace.CurrentCamera}
 local function floorAt(p,up,down)
  local hit=workspace:Raycast(p+Vector3.yAxis*up,Vector3.new(0,-up-down,0),rays)
  return hit and hit.Position.Y
 end
 -- time to contact on the way we are actually going, from the real height over what is below and ahead
 function self:timeToLand(base,vel,a)
  local v=(a-TOP)*G
  local pos=base.Position
  local flat=Vector3.new(vel.X,0,vel.Z)
  local t,y=9,nil
  for i=1,3 do
   y=floorAt(pos+flat*math.min(t<9 and t or .3,.9),0,70)
   if not y then t=9 break end
   local d=math.max(0,pos.Y-H-y)
   t=(math.sqrt(v*v+2*G*d)-v)/G
  end
  return t,y,(v+G*t)^2/(2*G)
 end

 -- how far the feet are above what is straight below
 function self:gap(base)
  local y=floorAt(base.Position,0,H+6)
  return y and base.Position.Y-H-y or 9
 end

 local function worlds(base,t)
  local w={HumanoidRootPart=base}
  for _,n in ORDER do local l=links[n] w[n]=w[PARENT[n]]*l[1]*t[n]*l[2] end
  return w
 end
 self.worlds=worlds
 local function between(a,b)
  local x=a:Cross(b)
  if x.Magnitude<1e-6 then return CFrame.identity end
  return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
 end
 -- put one ankle at goal, the foot keeps its angle
 local function reach(base,t,w,s,goal)
  local U,L,F=s.."UpperLeg",s.."LowerLeg",s.."Foot"
  local hipBase=w.LowerTorso*links[U][1]
  local hip=hipBase.Position
  local knee=(w[U]*links[L][1]).Position
  local ankle=(w[L]*links[F][1]).Position
  local A,B=(knee-hip).Magnitude,(ankle-knee).Magnitude
  local d=goal-hip
  local len=math.clamp(d.Magnitude,math.abs(A-B)+.05,A+B-.006)
  if d.Magnitude<.01 then return end
  local ax=d.Unit
  local pole=knee-hip+base.LookVector*.35
  pole-=ax*pole:Dot(ax)
  if pole.Magnitude<.001 then return end
  local x=(len*len+A*A-B*B)/(2*len)
  local mid=hip+ax*x+pole.Unit*math.sqrt(math.max(0,A*A-x*x))
  local foot=w[F].Rotation
  local up=between(knee-hip,mid-hip)*w[U].Rotation
  local lo=between(ankle-knee,hip+ax*len-mid)*w[L].Rotation
  t[U]=hipBase.Rotation:Inverse()*up*links[U][2].Rotation:Inverse()
  w[U]=hipBase*t[U]*links[U][2]
  t[L]=(w[U]*links[L][1]).Rotation:Inverse()*lo*links[L][2].Rotation:Inverse()
  w[L]=w[U]*links[L][1]*t[L]*links[L][2]
  t[F]=(w[L]*links[F][1]).Rotation:Inverse()*foot*links[F][2].Rotation:Inverse()
  w[F]=w[L]*links[F][1]*t[F]*links[F][2]
 end
 local function ankleOf(w,s) return (w[s.."LowerLeg"]*links[s.."Foot"][1]).Position end
 local function lowest(w,s,part)
  part=s..(part or "Foot")
  local c,z=w[part],size[part]
  return c.Y-(math.abs(c.RightVector.Y)*z.X+math.abs(c.UpVector.Y)*z.Y+math.abs(c.LookVector.Y)*z.Z)*.5
 end
 local function ball(s) local z=size[s.."Foot"] return Vector3.new(0,-z.Y*.5,-z.Z*.3) end

 -- state between frames
 local st={kind=nil,off={},vel={},prev=nil,prev2=nil,dt=1/60,lift=0,anchor={},ball={}}
 self.state=st
 function self:reset() st.kind=nil st.prev=nil st.prev2=nil table.clear(st.off) table.clear(st.vel) table.clear(st.anchor) table.clear(st.ball) end

 local EASE=21 -- how fast a state change is absorbed (1/s), keeps the limb speed it came in with

 -- target pose without contact work. exit = pose to end on (function of u), only for landings
 local function target(code,ttl,hit,exit)
  local kind=math.floor(code/10)
  if kind<=5 then
   local a=code-kind*10
   local p=sample(air[kind],a)
   -- the limbs keep moving on a long way down
   local drift=smooth(.45,.8,a)
   if drift>0 then
    local s1,s2=math.sin(a*8.2),math.sin(a*6.1+1)
    p.LeftUpperArm=rot(rad(5*s1)*drift,0,rad(-5*s2)*drift)*p.LeftUpperArm
    p.RightUpperArm=rot(rad(-5*s1)*drift,0,rad(5*s2)*drift)*p.RightUpperArm
    p.LeftUpperLeg=rot(rad(3*s2)*drift,0,0)*p.LeftUpperLeg
    p.RightUpperLeg=rot(rad(-3*s2)*drift,0,0)*p.RightUpperLeg
   end
   local two=kind==1 and 1 or smooth(HARD-1,HARD+.2,hit)
   local flat=kind==1 and touch.two or touch.brake
   local w4,w5=smooth(.27,.10,ttl),smooth(.115,0,ttl)
   local big=heavy(hit)*two
   if w4>0 then p=mix(p,mix(mix(prep[kind],prep.two,two),prepH[kind],big),w4) end
   if w5>0 then p=mix(p,mix(mix(touch[kind],flat,two),touchH[kind],big),w5) end
   return p,nil,0
  end
  local lv=math.floor(code-kind*10)
  local u=code-kind*10-lv
  local c=landing(kind,lv)
  local p=sample(c.curve,u)
  local w=smooth(c.out[1],c.out[2],u)
  if exit then
   -- the planted leg is on the stride before its foot lets go of the ground, so it leaves it in step
   local side=not c.hard and (kind==7 or kind==9) and "Left" or not c.hard and kind>=8 and "Right"
   local early=side and (kind<=8 and smooth(.03,.115,u) or smooth(.08,.26,u)) or 0
   if w>0 or early>0 then
    local e=exit(u,c)
    local q=mix(p,e,w)
    if c.body and w>0 then
     -- the legs are back in the stride first, the hips and the upper body come up after them
     local late=smooth(c.body[1],c.body[2],u)
     for n,x in p do if not LEGS[n] then q[n]=x:Lerp(e[n],late) end end
     q.LowerTorso=cf(q.LowerTorso.Position)*p.LowerTorso.Rotation:Lerp(e.LowerTorso.Rotation,w)
    end
    if early>w then
     q=table.clone(q)
     for _,n in {"UpperLeg","LowerLeg","Foot"} do q[side..n]=p[side..n]:Lerp(e[side..n],early) end
    end
    p=q
   end
  end
  return p,c,w
 end

 -- base: root CFrame. last: joint transforms on screen now (used when this takes over from another clip)
 function self:pose(code,dt,base,vel,last,exit)
  local kind=math.floor(code/10)
  local landingNow=kind>=6
  dt=math.clamp(dt,1/500,.05)
  local ttl,ground,hit=9,nil,3
  if not landingNow then
   ttl,ground,hit=self:timeToLand(base,vel,code-kind*10)
   -- at this speed the next frame can be guessed well under the floor. The body stops at its springs.
   if ground and hit>=HARD and base.Position.Y<ground+H-.22 then base+=Vector3.yAxis*(ground+H-.22-base.Position.Y) end
  else ground=floorAt(base.Position,0,H+1.5) end
  local t,c,out=target(code,ttl,hit,exit)
  if self.tweak then t=self.tweak(t,kind,landingNow and (code-kind*10)%1 or code-kind*10,ttl) or t end
  local u=landingNow and (code-kind*10)%1 or code-kind*10

  -- state change: carry the old pose and its speed over and let them die out
  if st.kind~=kind or not landingNow and u<(st.u or 0)-.08 then
   local fresh=st.kind==nil
   local now=st.prev or last
   if now then
    local before=target(code-math.min(dt,u),ttl+(landingNow and 0 or dt),hit,exit)
    for _,n in ORDER do
     if now[n] then
      st.off[n]=log(t[n].Rotation:Inverse()*now[n].Rotation)
      local own=st.prev2 and log(st.prev2[n].Rotation:Inverse()*now[n].Rotation)/st.dt or Vector3.zero
      local v=own-log(before[n].Rotation:Inverse()*t[n].Rotation)/dt
      if v.Magnitude>14 then v=v.Unit*14 end
      -- a heavy landing gives way at once, only the arms are left behind
      local gives=landingNow and heavy(heightOf(math.floor(code-kind*10)))*((n:find("Arm") or n:find("Hand")) and .3 or 1) or 0
      v*=1-gives
      st.vel[n]=v
      if n=="LowerTorso" then
       st.off.pos=now[n].Position-t[n].Position
       local pv=(st.prev2 and (now[n].Position-st.prev2[n].Position)/st.dt or Vector3.zero)-(t[n].Position-before[n].Position)/dt
       if pv.Magnitude>8 then pv=pv.Unit*8 end
       pv*=1-gives
       st.vel.pos=pv
      end
     end
    end
   end
   st.age=0
   st.stepped=nil
   st.lift=0
   st.raise=0
   table.clear(st.anchor)
   if landingNow then
    st.need=true
    local one=not c.hard and (kind==7 or kind==9) and "Left" or not c.hard and (kind==8 or kind==10) and "Right" or nil
    st.feet=one and {[one]=true} or {Left=true,Right=true}
   else
    st.need=u<.03
    st.feet=kind==1 and {Left=true,Right=true} or {[(kind==2 or kind==4) and "Right" or "Left"]=true}
   end
   if fresh then table.clear(st.ball) end
   st.kind=kind
  end
  st.u=u
  st.age+=dt
  local e=st.age-dt
  if e<.4 then
   local k=math.exp(-EASE*e)
   for _,n in ORDER do
    local o=st.off[n]
    if o then t[n]=t[n]*exp((o+(st.vel[n]+o*EASE)*e)*k) end
   end
   if st.off.pos then t.LowerTorso+=(st.off.pos+(st.vel.pos+st.off.pos*EASE)*e)*k end
  end

  -- height: on landing the pose stands on the real ground, not on the squashed suspension of the root
  local lift=0
  if landingNow then
   local want=ground and math.clamp(ground+H-base.Position.Y,-.5,.5) or 0
   st.lift+=(want-st.lift)*(1-math.exp(-dt*32))
   lift=st.lift*(1-out)
  elseif u<.26 and st.feet then
   -- takeoff: the body hangs back a moment so the legs are seen pushing it up. The root itself never waits.
   lift=-.34*smooth(0,.034,u)*(1-smooth(.036,.25,u))
  end
  t.LowerTorso+=Vector3.yAxis*lift

  local w=worlds(base,t)
  local fwd=base.LookVector
  for _,s in {"Left","Right"} do
   local F=s.."Foot"
   local hold=0
   if landingNow and c.hard and s==c.step and u>=c.plant and not st.stepped and st.feet[s] then
    st.stepped=true
    local at=st.ball[s] or w[F]*ball(s)
    local y=floorAt(at,1.1,1.6)
    st.anchor[s]=y and Vector3.new(at.X,y,at.Z)
   end
   if st.feet and st.feet[s] then
    if st.need then
     local want=w[F]*ball(s)
     local was=st.ball[s]
     local y=floorAt(want,1.1,1.6)
     if landingNow then
      if y then
       local p=was and (was-want)*Vector3.new(1,0,1)
       -- plant where the foot really is, not where the pose would like it
       if p and p.Magnitude<.6 then want+=p end
       st.anchor[s]=Vector3.new(want.X,y,want.Z)
      end
     elseif was and y and was.Y-y<.22 then st.anchor[s]=Vector3.new(was.X,y,was.Z) end
    end
    local a=st.anchor[s]
    if a then
     local behind=(a-base.Position):Dot(fwd)
     if landingNow then
      local gone=0
      if kind==7 or kind==8 then if not c.hard then gone=1-smooth(-1.28,-.86,behind) end
      elseif kind>=9 and not c.hard then gone=1-smooth(-1.0,-.62,behind) end
      if kind==6 then
       gone=out
       -- after a heavy landing the feet come back under the body one after the other, with a small step
       if c.settle then local m=(c.out[1]+c.out[2])*.5 if s=="Left" then gone=smooth(c.out[1]-.02,m,u) else gone=smooth(m,c.out[2],u) end end
      elseif c.hard and s==c.step then gone=u<c.lift+.09 and smooth(c.lift,c.lift+.06,u) or u<c.plant and 1 or 1-smooth(-1.28,-.86,behind)
      elseif c.hard then gone=1-smooth(-1.15,-.8,behind) end
      hold=1-gone
      if gone>=1 and not (c.hard and s==c.step and u<c.plant) then st.anchor[s]=nil st.feet[s]=nil end
     else
      hold=1-smooth(.034,.07,u)
      if hold<=0 then st.anchor[s]=nil end
     end
     if hold>0 then
      local goalFoot=a-w[F].Rotation*ball(s)
      local goal=goalFoot+w[F].Rotation*links[F][2]:Inverse().Position
      local from=ankleOf(w,s)
      local step=landingNow and kind==6 and c.settle and hold<1 and math.min(.16,((from-goal)*Vector3.new(1,0,1)).Magnitude*.5)*math.sin(math.pi*hold)*c.settle or 0
      reach(base,t,w,s,from:Lerp(goal,hold)+Vector3.yAxis*step)
     end
    end
   end
   -- the stepping foot is picked up, carried forward and set down where it will stay
   if landingNow and c.hard and s==c.step and u>c.lift and u<c.plant then
    reach(base,t,w,s,ankleOf(w,s)+Vector3.yAxis*.30*math.sin(math.pi*(u-c.lift)/(c.plant-c.lift))^.55)
   end
   -- never into the ground, whatever is under this foot
   if landingNow or ttl<.3 or u<.12 then
    local y=floorAt(w[F].Position,1.1,1.2)
    if y then
     local clear=.005
     -- the stepping foot of a heavy landing stays off the floor until it is set down
     if landingNow and c.body and s==c.step and u>c.lift and u<c.plant then clear+=.16*math.sin(math.pi*(u-c.lift)/(c.plant-c.lift))^.6 end
     local under=y+clear-lowest(w,s)
     if under>0 then reach(base,t,w,s,ankleOf(w,s)+Vector3.yAxis*under) end
    end
   end
  end
  -- a free leg swings its shin over the ground, a planted deep crouch keeps the knees out of it
  if landingNow then
   for try=1,4 do
    local up=0
    for _,s in {"Left","Right"} do
     local y=floorAt((w[s.."UpperLeg"]*links[s.."LowerLeg"][1]).Position,1.2,1)
     local under=y and y+.02-math.min(lowest(w,s,"LowerLeg"),lowest(w,s,"UpperLeg")) or 0
     if under>0 then
      if st.anchor[s] then up=math.max(up,under) else reach(base,t,w,s,ankleOf(w,s)+Vector3.yAxis*under*2) end
     end
    end
    if c.hard then
     -- eased, so the hips never hop when a knee comes near the floor
     st.raise=(st.raise or 0)+(up*1.3-(st.raise or 0))*(1-math.exp(-dt*34))
     up=st.raise/1.5
    end
    if up<=0 then break end
    local l,r=ankleOf(w,"Left"),ankleOf(w,"Right")
    local fl,fr=w.LeftFoot.Rotation,w.RightFoot.Rotation
    t.LowerTorso+=Vector3.yAxis*up*1.5
    w=worlds(base,t)
    w.LeftFoot,w.RightFoot=fl+w.LeftFoot.Position,fr+w.RightFoot.Position
    reach(base,t,w,"Left",l) reach(base,t,w,"Right",r)
    if c.hard then break end
   end
  end
  for _,s in {"Left","Right"} do st.ball[s]=w[s.."Foot"]*ball(s) end
  st.need=false
  st.prev2,st.prev,st.dt=st.prev,t,dt
  self.ttl,self.hit,self.out=ttl,hit,out
  return t,w
 end
 return self
end
return M
