-- Speed Vault 02. Same approved poses as Speed Vault 01, with more time on the takeoff, the hand and the landing,
-- a free arm that balances with a soft elbow, and an arm that goes over the edge instead of through it.
-- Only shapes the body. The controller owns the path, this follows wherever the body really is:
-- the motion runs on distance to the barrier, not on a clock, so hand and feet stay where they were put.
-- Works in a frame that moves with the body: x to the right, y up from the floor, z backwards.
local D=require(script.Parent:WaitForChild("SpeedVault02Data"))
local V,cf,up=Vector3.new,CFrame.new,Vector3.yAxis
local M={DURATION=.72,RUN=22.2/30} -- the run goes on from the frame that matches the end of the landing
local ORDER=D.order
local PARENT={UpperTorso="LowerTorso",Head="UpperTorso"}
for _,s in {"Left","Right"} do
 PARENT[s.."UpperArm"]="UpperTorso" PARENT[s.."LowerArm"]=s.."UpperArm" PARENT[s.."Hand"]=s.."LowerArm"
 PARENT[s.."UpperLeg"]="LowerTorso" PARENT[s.."LowerLeg"]=s.."UpperLeg" PARENT[s.."Foot"]=s.."LowerLeg"
end
M.parent=PARENT
local HAND=V(-1.36,0,-.66) -- where the palm goes, from the body line and the front edge
local FAR=1.4 -- depth of the barrier the poses were made on
local MARGIN=.155 -- shoes and shins keep this much to the barrier
local TOUCH,OFF,GONE=.115,.345,.382 -- first touch, fingers off, arm free
local TOP,CONTACT,FLAT=.272,.63,.66 -- highest tilt, landing foot touches, landing foot flat
M.CONTACT=CONTACT
local function sm(a,b,x) local w=math.clamp((x-a)/(b-a),0,1) return w*w*(3-2*w) end
M.smooth=sm
-- distance to the front of the barrier on the path the poses were made on
local PACE=12.9
local function rz(t) return 3.10-PACE*t end

local function rows(text)
 local o={}
 for line in string.gmatch(text,"[^\n]+") do
  local r={} for x in string.gmatch(line,"%S+") do table.insert(r,tonumber(x)) end
  if #r>0 then table.insert(o,r) end
 end
 return o
end
local LEFT,RIGHT,PALM=rows(D.left),rows(D.right),rows(D.hand)
local POINTS={}
for n,text in D.points do
 POINTS[n]={}
 for p in string.gmatch(text,"[^|]+") do local q={} for x in string.gmatch(p,"%S+") do table.insert(q,tonumber(x)) end table.insert(POINTS[n],V(q[1],q[2],q[3])) end
end
local HANDS={Left=POINTS.LeftHand,Right={}}
for _,p in POINTS.LeftHand do table.insert(HANDS.Right,V(-p.X,p.Y,p.Z)) end
local function quat(a,b,w,i)
 local x,y,z,q=a[i]+(b[i]-a[i])*w,a[i+1]+(b[i+1]-a[i+1])*w,a[i+2]+(b[i+2]-a[i+2])*w,a[i+3]+(b[i+3]-a[i+3])*w
 local m=math.sqrt(x*x+y*y+z*z+q*q)
 return cf(0,0,0,x/m,y/m,z/m,q/m)
end
local function row(T,from,t)
 local x=math.clamp((t-from)/D.step,0,#T-1)
 local i=math.min(math.floor(x),#T-2)
 return T[i+1],T[i+2],x-i
end
local function sample(t,side)
 local T=side=="Right" and t<TOP and RIGHT or LEFT
 local a,b,w=row(T,D.from,t)
 local o={}
 for k,n in ORDER do o[n]=quat(a,b,w,k*4) end
 return V(a[1]+(b[1]-a[1])*w,a[2]+(b[2]-a[2])*w,a[3]+(b[3]-a[3])*w),o
end
local function palm(t)
 local a,b,w=row(PALM,0,(t-TOUCH)/(GONE-TOUCH)*(#PALM-1)*D.step)
 return cf(a[1]+(b[1]-a[1])*w,a[2]+(b[2]-a[2])*w,a[3]+(b[3]-a[3])*w)*quat(a,b,w,4)
end
local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return cf() end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end

-- another player's vault: only the palm spot and the foot are sent, the rest is read from the barrier itself
function M.watch(character,humanoid,root,foot)
 local contact=character:GetAttribute("RemoteVaultContact") or character:GetAttribute("VaultContact")
 if not contact then return end
 local H=humanoid.HipHeight+root.Size.Y*.5
 local rays=RaycastParams.new()
 rays.FilterType=Enum.RaycastFilterType.Exclude
 rays.RespectCanCollide=true
 rays.FilterDescendantsInstances={character}
 local dir=(root.CFrame.LookVector*V(1,0,1)).Unit
 local face=workspace:Raycast(contact-dir*3-up*.1,dir*4,rays)
 if not face then return end
 local n=-face.Normal*V(1,0,1)
 if n.Magnitude>.5 then dir=n.Unit end
 local front=V(face.Position.X,contact.Y,face.Position.Z)
 local depth=0
 for x=.05,4.6,.05 do
  local r=workspace:Raycast(front+dir*x+up*.5,-up,rays)
  if not r or math.abs(r.Position.Y-contact.Y)>.2 then break end
  depth=x
 end
 local z0=(front-root.Position):Dot(dir)
 local finish=root.Position+dir*math.max(8.1,z0+depth+2.4)
 local function floor(p) local r=workspace:Raycast(p,-up*14,rays) return r and r.Position.Y or p.Y-H end
 local f0,f1=floor(root.Position),floor(finish+up*2)
 return {front=front,dir=dir,top=contact.Y,depth=depth,z0=z0,finish=V(finish.X,f1+H,finish.Z),floor0=f0,floor1=f1,contact=contact,turn=root.CFrame.Rotation,foot=foot,down=false,plant=.05,speed=12.9,time=.72}
end

function M.new(character,humanoid,root,links)
 local self={}
 local H=humanoid.HipHeight+root.Size.Y*.5
 local at,own={},{}
 for _,n in ORDER do at[n]=links[n][1].Position own[n]=links[n][2]:Inverse().Position end
 local size=character.LeftFoot.Size
 local BALL=V(0,-size.Y*.5,-size.Z*.3)
 local LEN={}
 for _,s in {"Left","Right"} do
  LEN[s.."Leg"]={(at[s.."LowerLeg"]-own[s.."UpperLeg"]).Magnitude,(at[s.."Foot"]-own[s.."LowerLeg"]).Magnitude}
  LEN[s.."Arm"]={(at[s.."LowerArm"]-own[s.."UpperArm"]).Magnitude,(at[s.."Hand"]-own[s.."LowerArm"]).Magnitude}
 end
 local function put(v,t,from) for i=from or 2,#ORDER do local n=ORDER[i] local p=v[PARENT[n]] v[n]=cf(p*at[n])*(p.Rotation*t[n])*cf(-own[n]) end end
 local function build(hips,t)
  local r=t.LowerTorso.Rotation
  local v={LowerTorso=cf(hips)*r*cf(-own.LowerTorso)}
  put(v,t)
  return v
 end
 local function joint(v,n) return v[n]*own[n] end
 -- put the end of a limb on a spot. The middle joint keeps pointing where it points, the end keeps its turn
 local function reach(v,s,leg,goal,rot,pole)
  local U,L,E=s..(leg and "UpperLeg" or "UpperArm"),s..(leg and "LowerLeg" or "LowerArm"),s..(leg and "Foot" or "Hand")
  local top,mid,stop=joint(v,U),joint(v,L),joint(v,E)
  local A,B=(mid-top).Magnitude,(stop-mid).Magnitude
  local d=goal-top
  if d.Magnitude<.05 then return end
  local len=math.clamp(d.Magnitude,math.abs(A-B)+.05,A+B-.003)
  local ax=d.Unit
  local p=pole or mid-top
  p-=ax*p:Dot(ax)
  if p.Magnitude<.02 then p=V(0,0,leg and -1 or 1) p-=ax*p:Dot(ax) end
  local x=(len*len+A*A-B*B)/(2*len)
  local mid2=top+ax*x+p.Unit*math.sqrt(math.max(0,A*A-x*x))
  local stop2=top+ax*len
  v[U]=cf(top)*(turn(mid-top,mid2-top)*v[U].Rotation)*cf(-own[U])
  -- the bend plane decides the roll, so the joint folds and never twists
  v[L]=cf(mid2)*(turn(stop-mid,stop2-mid2)*v[L].Rotation)*cf(-own[L])
  v[E]=cf(stop2)*(rot or v[E].Rotation)*cf(-own[E])
 end
 local function lowest(n,c) local y=math.huge for _,p in POINTS[n] do y=math.min(y,(c*p).Y) end return y end

 local I -- the vault that is playing
 local map
 local function lane(t) -- where the body is when the motion is at t, for this barrier and landing
  local z=rz(t)-I.deep*sm(TOP,OFF,t)-I.far*sm(.36,.60,t)
  if I.late and t<.19 then z=I.z0+(rz(.19)-I.z0)*math.clamp((t-.02)/.17,-1,1) end
  return z
 end
 function self:time(z)
  if z>=map[1] then return -.1 end
  for i=2,#map do
   if z>=map[i] then return -.1+.01*(i-2+(map[i-1]-z)/math.max(map[i-1]-map[i],1e-5)) end
  end
  return -.1+.01*(#map-1)
 end
 -- q: front (point on the front face), dir, top, depth, z0 (distance at the start), finish (body centre at the end),
 --    floor0, floor1, contact (palm spot on the top), foot (that takes off), air (both feet had left the ground already), rise (how high the body was then), down (it is on the ground now),
 --    plant (seconds until it is, when it is not), speed, turn (the way the body faced), before(age) (joint turns of the move it comes from)
 function self:begin(q)
  I=q
  I.frame=CFrame.lookAt(Vector3.zero,I.dir)
  I.z1=(I.front-I.finish):Dot(I.dir)
  I.deep=math.max(0,I.depth-FAR)
  I.far=rz(CONTACT)-I.deep-I.z1
  I.high=I.top-I.floor0-3
  I.step=I.floor1-I.floor0
  I.late=I.z0<2.8
  I.zEnd=I.zEnd or I.z1
  map={}
  for i=0,105 do table.insert(map,lane(-.1+.01*i)) end
  for i=2,#map do map[i]=math.min(map[i],map[i-1]-.002) end
  self.anchor,self.left,self.tail,self.sink=nil,nil,nil,nil
  self.elbowUp,self.handUp=nil,nil
  self.freed=I.air and 0 or nil -- seconds at which the take-off foot let go
  local hips,t=sample(FLAT)
  local v=build(hips,t)
  local b=v.LeftFoot*BALL
  self.land=I.frame*V(b.X,0,b.Z-PACE*(FLAT-CONTACT))+V(I.finish.X,I.floor1,I.finish.Z)
 end
 function self:info() return I end

 local function hipHeight(t,z,tab)
  if t<=OFF then return tab+I.high*sm(.02,.20,t) end
  if t>=CONTACT then return tab+I.step end
  local z0,z1=lane(OFF),lane(CONTACT)
  local a=sample(OFF).Y+I.high
  local b=sample(CONTACT).Y+I.step
  local u=math.clamp((z0-z)/(z0-z1),0,1)
  local time=(z0-z1)/math.max(I.speed,7)
  local m0,m1=math.max(-4.5*time,1.6*(b-a)),math.max(-12*time,2.2*(b-a))
  return (2*u^3-3*u^2+1)*a+(u^3-2*u^2+u)*m0+(3*u^2-2*u^3)*b+(u^3-u^2)*m1
 end
 -- joint turns seen from a root that stands at base -> parts in the moving frame
 local function bodyOf(t,rel)
  local v={HumanoidRootPart=rel}
  for _,n in ORDER do local l=links[n] v[n]=v[PARENT[n] or "HumanoidRootPart"]*l[1]*(t[n] or cf())*l[2] end
  return v
 end
 local function turns(v)
  local t={LowerTorso=v.LowerTorso.Rotation}
  for i=2,#ORDER do local n=ORDER[i] t[n]=v[PARENT[n]].Rotation:Inverse()*v[n].Rotation end
  return t
 end
 local function cross(a,b,w) -- a to b, hips and turns. w per part
  local ta,tb,t=turns(a),turns(b),{}
  for _,n in ORDER do t[n]=ta[n]:Lerp(tb[n],w(n)) end
  return build(joint(a,"LowerTorso"):Lerp(joint(b,"LowerTorso"),w("Hips")),t)
 end
 -- how far a leg part is inside the barrier with its margin, and which way out is shortest
 local function inside(v,n,z,top,back,margin)
  local MARGIN=margin or MARGIN
  local most,way=0,nil
  for _,p in POINTS[n] do
   local w=v[n]*p
   local q=w.Z+z -- distance to the front face
   local a,b,c=top+MARGIN-w.Y,MARGIN-q,q+back+MARGIN
   local d=math.min(a,b,c)
   if d>most then most=d way=a<=b and a<=c and V(0,a,0) or b<=c and V(0,0,b) or V(0,0,-c) end
  end
  return most,way
 end

 -- base: root CFrame. age: seconds since the vault began. after: joint turns of the move that follows (only once it is over)
 -- returns joint turns, parts in the world, and true when nothing of the vault is left
 function self:pose(base,age,after,dt)
  local floor=I.floor0
  local B=I.frame+V(base.X,floor,base.Z)
  local z=(I.front-base.Position):Dot(I.dir)
  local t=self:time(z)
  self.t,self.z=t,z
  local hips,turnsNow=sample(t,I.foot)
  hips=V(hips.X,hipHeight(t,z,hips.Y),hips.Z)
  local v=build(hips,turnsNow)
  local rel=B:Inverse()*base
  -- out of the run
  if age<.16 and I.before then
   -- the run stays on the ground while the body centre is already on its way up
   local old=bodyOf(I.before(age),B:Inverse()*(I.turn+V(base.X,floor+H+(I.rise or 0),base.Z)))
   v=cross(old,v,function(n)
    return sm(0,(n=="Hips" or string.find(n,"Leg") or string.find(n,"Foot")) and .105 or n=="Head" and .16 or .145,age) end)
  end
  local top=I.top-floor
  -- a start very close to the barrier: the hips go up as far as the thighs need
  if t>.09 and t<.47 then
   local most=0
   for _,n in {"LeftUpperLeg","RightUpperLeg"} do local d,way=inside(v,n,z,top,I.depth) if d>most and way.Y>0 then most=d end end
   most=math.min(most,.45)
   if most>0 then for _,n in ORDER do v[n]+=V(0,most,0) end end
  end
  -- take-off foot: stays on its spot and pushes until the leg is long
  local S=I.foot
  local F=S.."Foot"
  local max=LEN[S.."Leg"][1]+LEN[S.."Leg"][2]
  if not self.freed then
   if not self.anchor then
    if I.down then
     local p=B*(v[F]*BALL)
     self.anchor=V(p.X,floor+.005,p.Z)
    else
     local ahead=I.speed*I.plant+.40
     ahead=math.min(ahead,z-.62) -- not into the barrier
     self.anchor=B*V(S=="Left" and -.24 or .34,.005,-ahead)
    end
   end
   local a=B:PointToObjectSpace(self.anchor)
   local rot=v[F].Rotation
   local goal=a+V(0,-(lowest(F,rot)-(rot*BALL).Y),0)-rot*BALL+rot*own[F]
   local w=I.down and 1 or sm(0,I.plant,age)
   local need=(goal-joint(v,S.."UpperLeg")).Magnitude
   if w>=1 and need>max*.985 and t<.105 then
    -- still loading: the hips stay low enough for the foot to be on the ground
    local hip=joint(v,S.."UpperLeg")
    local flat=V(goal.X-hip.X,0,goal.Z-hip.Z).Magnitude
    local h=math.sqrt(math.max(.2,(max*.985)^2-flat*flat))
    self.sink=math.clamp(goal.Y+h-hip.Y,-.3,0)
    for _,n in ORDER do v[n]+=V(0,self.sink,0) end
    need=(goal-joint(v,S.."UpperLeg")).Magnitude
   end
   self.stretch=need/max
   if w>=1 and t>.05 and (need>max*1.004 or t>.17 or goal.Z-joint(v,S.."UpperLeg").Z>1.4) then
    self.freed=age
   else
    local ankle=joint(v,F)
    local g=ankle:Lerp(goal,w)
    self.left=g-ankle
    reach(v,S,true,g,rot)
   end
  end
  if self.freed and self.sink then
   local k=1-sm(0,.09,age-self.freed)
   if k<1 then for _,n in ORDER do v[n]+=V(0,self.sink*k,0) end end
   if k<=0 then self.sink=nil end
  end
  if self.freed and self.left then
   local k=1-sm(0,.075,age-self.freed)
   if k>0 then reach(v,S,true,joint(v,F)+self.left*k) else self.left=nil end
  end
  -- supporting hand
  if t<GONE+.03 and I.contact then
   local hold=palm(math.clamp(t,TOUCH,GONE))
   local goal=cf(B:PointToObjectSpace(I.contact))*hold
   local w=math.min(sm(-.02,TOUCH-.01,t),sm(0,I.late and .085 or .11,age))*(1-sm(OFF,GONE+.02,t))
   local wrist=goal*own.LeftHand
   local full=LEN.LeftArm[1]+LEN.LeftArm[2]
   local far=(wrist-joint(v,"LeftUpperArm")).Magnitude/full
   if t>.215 then w*=1-sm(.995,1.10,far) end
   self.hold,self.far=w,far
   if w>0 then
    local rot=v.LeftHand.Rotation:Lerp(goal.Rotation,w)
    local p=v.LeftHand.Position:Lerp(goal.Position,w)+V(0,1.5,.7)*(t<TOUCH and w*(1-w) or 0)
    -- on its way forward the elbow stays out to the side, so the arm swings round and never flips
    local pole=joint(v,"LeftLowerArm")-joint(v,"LeftUpperArm")
    pole=pole:Lerp(V(-1,.15,.25)*pole.Magnitude,t<TOUCH and math.min(1,4*w*(1-w)) or 0)
    reach(v,"Left",false,p+rot*own.LeftHand,rot,pole)
   end
  end
  -- both hands come over the edge from above, never through the front
  if t<.255 then
   for _,s in {"Left","Right"} do
    local low,near=math.huge,math.huge
    for _,p in HANDS[s] do local q=v[s.."Hand"]*p low=math.min(low,q.Y) near=math.min(near,q.Z+z) end
    local miss=top+(s=="Left" and .0 or .05)-1.25*math.max(near,0)-low
    miss*=sm(-.02,I.late and .03 or .06,age)
    if miss>.002 then
     local rot=v[s.."Hand"].Rotation
     local pole=joint(v,s.."LowerArm")-joint(v,s.."UpperArm")
     reach(v,s,false,joint(v,s.."Hand")+V(0,miss,0),rot,I.late and pole+V(0,1,.3) or pole)
    end
   end
  end
  -- the supporting arm goes over the near edge: the elbow swings up and out as far as it has to, then the hand waits higher
  if t<TOP and age>0 then
   local function deep()
    return math.max((inside(v,"LeftLowerArm",z,top,I.depth,.035)),(inside(v,"LeftUpperArm",z,top,I.depth,.035)))
   end
   local up0=v.LeftUpperArm
   local low0,hand0=v.LeftLowerArm,v.LeftHand
   local stop,rot=joint(v,"LeftHand"),v.LeftHand.Rotation
   local pole=joint(v,"LeftLowerArm")-joint(v,"LeftUpperArm")
   local function try(k,h)
    v.LeftUpperArm,v.LeftLowerArm,v.LeftHand=up0,low0,hand0
    if k>0 or h>0 then reach(v,"Left",false,stop+V(0,h,0),rot,pole+V(-.55,1.1,.35)*k) end
    return deep()
   end
   local k,h=0,0
   if try(0,0)>.002 then
    local a,b=0,2.4
    if try(b,0)<=.002 then for _=1,8 do k=(a+b)*.5 if try(k,0)>.002 then a=k else b=k end end k=b
    else
     k=b
     a,b=0,.7
     for _=1,8 do h=(a+b)*.5 if try(k,h)>.002 then a=h else b=h end end
     h=b
    end
   end
   -- it comes down again no faster than an arm moves
   local s=dt or 1/60
   k=math.max(k,(self.elbowUp or 0)-14*s) h=math.max(h,(self.handUp or 0)-9*s)
   self.elbowUp,self.handUp=k,h
   try(k,h)
  end
  -- shoes and shins stay clear of the barrier
  self.push=0
  if t>.09 and z>I.z1+.4 then
   for _,s in {"Right","Left"} do
    if s~=S or self.freed then
     for _=1,5 do
      local most,way=0,nil
      for _,n in {"Foot","LowerLeg"} do local d,q=inside(v,s..n,z,top,I.depth) if d>most then most,way=d,q end end
      if most<=.001 then break end
      self.push=math.max(self.push,most)
      reach(v,s,true,joint(v,s.."Foot")+way*1.05)
     end
    end
   end
  end
  local function plant(k)
   -- landing foot: down on its spot, flat, and it stays there
   local foot=v.LeftFoot
   local rot=foot.Rotation
   local spot=B:PointToObjectSpace(self.land)
   local ball=foot*BALL
   local low=lowest("LeftFoot",rot)-(rot*BALL).Y
   local goal=V(spot.X,spot.Y+.005-low,spot.Z)-rot*BALL+rot*own.LeftFoot
   local d=goal-joint(v,"LeftFoot")
   if d.Magnitude<1.2 then reach(v,"Left",true,joint(v,"LeftFoot")+d*k) end
   return d.Magnitude
  end
  local done=false
  if after then
   self.tail=(self.tail or 0)+(dt or 1/60)
   local gone=(I.zEnd-z)/1.3
   local w=math.max(sm(.05,1,gone),sm(.05,.19,self.tail))
   local run=bodyOf(after,rel)
   v=cross(v,run,function() return w end)
   local k=1-sm(.55,1,math.max(gone,self.tail/.1))
   if k>0 then plant(k) end
   done=w>=1 and k<=0
  elseif t>.58 then plant(sm(.585,.628,t)) end
  -- nothing through the floor
  for _,s in {"Left","Right"} do
   if t<.13 and (s~=S or self.freed) or t>.45 then
    local y=lowest(s.."Foot",v[s.."Foot"])-(t>.45 and I.step or 0)
    if y<.004 then reach(v,s,true,joint(v,s.."Foot")+V(0,.004-y,0)) end
   end
  end
  local o,w={},{HumanoidRootPart=base}
  v.HumanoidRootPart=rel
  for _,n in ORDER do
   local l=links[n]
   o[n]=l[1]:Inverse()*v[PARENT[n] or "HumanoidRootPart"]:ToObjectSpace(v[n])*l[2]:Inverse()
   w[n]=B*v[n]
  end
  return o,w,done
 end
 return self
end
return M
