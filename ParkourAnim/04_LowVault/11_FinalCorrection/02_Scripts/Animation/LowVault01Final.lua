-- Low Vault 01, final corrections. The vault at walking speed. One hand, one leg after the other.
-- Pressed at a normal distance it goes the same way as lowvault01-anim1. Pressed late it starts further into the motion.
-- M.plan works out the way over the ground, the height and the times from the real barrier and the real stride.
-- M.new shapes the body along that way. The controller only follows the plan, so body and picture always agree.
-- Everything is worked out for the left foot pushing and the left hand. For the right foot the lane is mirrored.
-- Lane: x to the right, y up from the floor, z back from the front of the barrier.
local D=require(script.Parent:WaitForChild("LowVault01FinalData"))
local V,cf,up=Vector3.new,CFrame.new,Vector3.yAxis
local M={}
local ORDER=D.order
local PARENT={UpperTorso="LowerTorso",Head="UpperTorso"}
local SWAP={LowerTorso="LowerTorso",UpperTorso="UpperTorso",Head="Head",HumanoidRootPart="HumanoidRootPart"}
for _,s in {"Left","Right"} do
 PARENT[s.."UpperArm"]="UpperTorso" PARENT[s.."LowerArm"]=s.."UpperArm" PARENT[s.."Hand"]=s.."LowerArm"
 PARENT[s.."UpperLeg"]="LowerTorso" PARENT[s.."LowerLeg"]=s.."UpperLeg" PARENT[s.."Foot"]=s.."LowerLeg"
 for _,n in {"UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot"} do SWAP[s..n]=(s=="Left" and "Right" or "Left")..n end
end
-- moments of the motion, in its own seconds
local TOUCH,PUSH,LET,GONE,LAND,FREE,TAIL=.35,.475,1.03,1.12,1.449,1.545,1.76
M.TOUCH,M.PUSH,M.LET,M.LAND,M.FREE=TOUCH,PUSH,LET,LAND,FREE
local PACE=4.8 -- the walk the poses were made on
local FRAMES=4.8/.115 -- walk clip frames a second
local TOE,FAR=1.92,-4.05 -- toe tip of the pushing foot and of the landing foot
local HANDX,HANDZ=-1.22,-.62
local TOP,DEEP=3,1.4
local PEAK=3.887 -- highest hips over that
local MARGIN=.22
local MARGIN_ARM=.03
local MARGIN_BEHIND=.175 -- the leg behind passes between the top and the other thigh
local LONG,HEELUP=.988,1.42 -- how straight the pushing leg gets, and how far its heel comes up
-- how much closer to the front than usual the body still fits, at each moment of the motion
local FITS={{0,2.3},{.15,1.90},{.25,1.50},{.35,1.07},{.42,.80},{.48,.56},{.56,.30},{.60,.21},{.76,.18},{.90,1}}
local EASY=3.3 -- studs a second. Slower than this while crossing means he was pressed late
M.PACE=PACE
-- walk clip time that goes on from here. Left is the version with the left foot pushing
function M.walkAt(u,side) return ((30+(u-1.612)*FRAMES)%38+(side=="Right" and 19 or 0))%38/FRAMES end
M.RUN={Left=14.2/30,Right=22.2/30}
local function sm(a,b,x) local w=math.clamp((x-a)/(b-a),0,1) return w*w*(3-2*w) end
M.smooth=sm
local function rows(text)
 local o={}
 for line in string.gmatch(text,"[^\n]+") do
  local r={} for x in string.gmatch(line,"%S+") do table.insert(r,tonumber(x)) end
  if #r>0 then table.insert(o,r) end
 end
 return o
end
local BODY,LANE,PALM=rows(D.body),rows(D.lane),rows(D.hand)
local POINTS={}
for n,text in D.points do
 POINTS[n]={}
 for p in string.gmatch(text,"[^|]+") do local q={} for x in string.gmatch(p,"%S+") do table.insert(q,tonumber(x)) end table.insert(POINTS[n],V(q[1],q[2],q[3])) end
end
POINTS.RightHand={} for _,p in POINTS.LeftHand do table.insert(POINTS.RightHand,V(-p.X,p.Y,p.Z)) end
local function row(T,from,t)
 local x=math.clamp((t-from)/D.step,0,#T-1)
 local i=math.min(math.floor(x),#T-2)
 return T[i+1],T[i+2],x-i
end
local function quat(a,b,w,i)
 local x,y,z,q=a[i]+(b[i]-a[i])*w,a[i+1]+(b[i+1]-a[i+1])*w,a[i+2]+(b[i+2]-a[i+2])*w,a[i+3]+(b[i+3]-a[i+3])*w
 local m=math.sqrt(x*x+y*y+z*z+q*q)
 return cf(0,0,0,x/m,y/m,z/m,q/m)
end
local function lane3(u) -- the lane the poses were made on
 if u<0 then return LANE[1][1]-PACE*u end
 local a,b,w=row(LANE,0,u)
 return a[1]+(b[1]-a[1])*w
end
local function flip(c)
 local x,y,z,a,b,d,e,f,g,h,i,j=c:GetComponents()
 return cf(-x,y,z,a,-b,-d,-e,f,g,-h,i,j)
end
local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return cf() end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end

local function fits(u)
 for i=2,#FITS do
  local a,b=FITS[i-1],FITS[i]
  if u<b[1] then return a[2]+(b[2]-a[2])*(u-a[1])/(b[1]-a[1]) end
 end
 return FITS[#FITS][2]
end
-- pressed late the motion runs faster until the hips are up
local function pace(u,quick) return 1+(quick-1)*(1-sm(.52,.74,u)) end
-- how the hips go up and down for this barrier
local function hips(P,u)
 local a,b,w=row(BODY,0,math.max(u,0))
 local y=a[2]+(b[2]-a[2])*w
 -- another height: the same rise, only shorter or longer, so the hips never turn round on the way up
 return y+P.high*math.clamp((y-1.9)/(PEAK-1.9),0,1)+P.step*sm(P.step<0 and 1.25 or 1.08,LAND,u)
end
-- q: front (point on the front of the top edge), dir, top, depth, from (body centre), floor0, floor1, velocity,
--    walking (walk clip frame, nil when he does not walk), toes ({Left=,Right=} toe tips, for standing), contact(x,z,side) -> palm spot or nil
-- returns nil when it does not fit. Then the older vault plays
function M.plan(q)
 local P={}
 for k,v in q do P[k]=v end
 local right=q.dir:Cross(up)
 local z0=(q.front-q.from):Dot(q.dir)
 local x0=(q.from-q.front):Dot(right)
 local vz=math.max(0,q.velocity:Dot(q.dir))
 local vx=math.clamp(q.velocity:Dot(right),-5,5)
 if z0<.55 or z0>5 then return end
 P.z0,P.x0,P.v0=z0,x0,vz
 -- which foot pushes: the one that stands, if it is close enough. Otherwise the next one that comes down
 local stands,at0,age
 if q.walking then
  local f=q.walking%38
  stands=f<19.5 and f>=.8 and "Left" or "Right"
  age=stands=="Left" and f or (f-19)%38
  at0=z0-1.63+.115*age
 else
  -- standing: the foot in front
  local l,r=(q.front-q.toes.Left):Dot(q.dir),(q.front-q.toes.Right):Dot(q.dir)
  stands=l<=r+.05 and "Left" or "Right"
  at0=stands=="Left" and l or r
 end
 P.now=stands
 local function choose(near,far,step)
  local side,toe=stands,at0
  if q.walking and toe<near then -- that toe is right at the barrier: the foot behind it still pushes
   side=side=="Left" and "Right" or "Left"
   toe+=2.185
  end
  P.foot,P.toe,P.down,P.plant,P.stand=side,toe,true,0,nil
  if q.walking and toe>far then
   P.foot=side=="Left" and "Right" or "Left"
   P.stand=toe
   P.toe=math.clamp(toe-2.185,step,2)
   P.down=false
   P.plant=math.clamp((19.5-age)/FRAMES*PACE/math.max(vz,2.5),.03,.34)
  end
 end
 choose(.4,2.3,.95)
 P.high=q.top-q.floor0-TOP
 P.step=q.floor1-q.floor0
 P.deep=math.max(q.depth-DEEP,-.45)
 local back=math.min(-HANDZ,q.depth*.5+.02)
 local off=-HANDZ-back -- a thin top: the hand is nearer, so the body stays back by as much
 if P.high>.3 or P.high<-1.75 or math.abs(P.step)>1.5 then return end
 -- over a deeper top it takes longer, over a thin one it is quicker
 local win0,win1=.76,1.02
 local slow=math.clamp(P.deep/4.2/(win1-win0),-.35,1.8)
 local function lane(u) return lane3(u)-P.deep*sm(win0,win1,u)+off*(1-sm(.62,1,u)) end
 -- time until the hand is on it
 local reach=math.clamp((z0-lane3(TOUCH))/math.max((vz+4.35)*.5,2.2),.24,.9)
 if not P.down then reach=math.max(reach,P.plant+.10) end
 -- from where he is into the lane: straight away when he comes from far enough, later when he stands close to it
 local us,join=TOUCH-reach,TOUCH
 while join<.64 and (z0-lane(join))/(join-us)<math.min(2.7,.6*math.max(vz,2.4)+.4) do join+=.01 end
 local tj=join-us
 local z1,v1=lane(join),(lane(join-.02)-lane(join+.02))/.04
 v1=math.min(v1,3*math.max(0,z0-z1)/tj)
 local v00=math.min(vz,3*math.max(0,z0-z1)/tj)
 local quick=1 -- how fast the motion runs until the hips are up
 local function way(t) local s=t/tj return (2*s^3-3*s^2+1)*z0-(s^3-2*s^2+s)*tj*v00+(3*s^2-2*s^3)*z1-(s^3-s^2)*tj*v1 end
 local least=math.huge -- the slowest moment of that way, and whether he fits
 for i=0,20 do
  local t=tj*i/20
  least=math.min(least,(way(math.max(0,t-.004))-way(math.min(tj,t+.004)))/(math.min(tj,t+.004)-math.max(0,t-.004)))
  if way(t)<lane3(us+t)-fits(us+t) then least=-1 end
 end
 P.late=least<math.min(vz,EASY)-.02
 if P.late then
  -- pressed late. The full approach does not fit in what is left, so he starts further into the motion:
  -- the hand goes there sooner, the push is shorter and quicker, and he eases down to one even speed
  choose(.12,2.45,.12)
  local best
  for c=0,1,.125 do
   local r,go=math.max(.24,(z0-1.68)/4.6)-.10*c,1+.22*c -- further out he needs a little longer to get near enough for the arm
   if not P.down then r=math.max(r,P.plant+.06) end
   local u0=TOUCH-r*go
   -- when he gets to each moment
   local when,at={0},{u0}
   while at[#at]<.76 do table.insert(at,at[#at]+pace(at[#at],go)*(1/240)) table.insert(when,when[#when]+1/240) end
   for _,a in {math.min(.12,r),.06} do for i=1,#at do
    local j,time=at[i],when[i]
    if j<.5 or i%3>0 then continue end
    local e=math.min(.14,time*.4)
    local v2=(lane(j-.02)-lane(j+.02))/.04*pace(j,go)
    local v=(z0-lane(j)-a*vz*.5-e*v2*.5)/(time-a*.5-e*.5)
    if v>=0 and v<=math.max(v2,vz) then
     local function go2(t)
      local x=v*t
      local s=math.min(t/a,1) x+=(vz-v)*a*(s-s^3+s^4*.5) -- eases from the walk to v
      s=math.max(0,(t-time+e)/e) x+=(v2-v)*e*(s^3-s^4*.5)
      return z0-x
     end
     local ok=true
     for n=4,i,4 do if go2(when[n])<lane3(at[n])-fits(at[n]) then ok=false break end end
     if ok and (not best or v>best.v+(a<.1 and .25 or .01)) then best={v=v,us=u0,quick=go,join=j,way=go2,reach=r} end
    end
   end end
   if best and best.v>=math.min(vz,EASY) then break end
  end
  if not best then return end
  us,quick,join,way,reach=best.us,best.quick,best.join,best.way,best.reach
  P.pace=best.v
 end
 P.us,P.reach=us,reach
 P.tight=P.late or z0<1.9 -- close to it: chest, hands and thigh are kept off the front
 P.side=P.foot
 local k=P.foot=="Left" and 1 or -1
 -- where the palm goes
 local lat=x0+vx*.15
 for _,x in {1.22,1.08,.95} do P.contact=q.contact(lat-k*x,back) if P.contact then break end end
 if not P.contact then return end
 P.lat=lat
 -- the whole way, 240 steps a second
 local T,U,Z,Y,X={}, {}, {}, {}, {}
 local t,u=0,P.us
 local h=1/240
 while true do
  local z
  if u<join then z=way(t) else z=lane(u) end
  table.insert(T,t) table.insert(U,u) table.insert(Z,z)
  local e=sm(0,math.min(.2,reach*.8),t)
  local e2=sm(LAND,FREE,u) -- the body centre is back at walking height when the walk takes over
  table.insert(Y,((q.from.Y-q.floor0)*(1-e)+(hips(P,u)+1)*e)*(1-e2)+(P.step+q.stand)*e2)
  local c=math.min(t,.3)
  table.insert(X,x0+vx*(c-c*c/.6)*1) -- the drift from an angled walk dies out while he reaches
  if u>=FREE then break end
  local rate=pace(u,quick)
  if u>win0 and u<win1 then rate/=(1+slow*math.min(1,(u-win0)/.06,(win1-u)/.06)) end
  t+=h u+=rate*h
 end
 P.T,P.U,P.Z,P.Y,P.X=T,U,Z,Y,X
 P.time=t
 local function at(A,x) local i=math.clamp(x/h,0,#A-1) local j=math.min(math.floor(i),#A-2) return A[j+1]+(A[j+2]-A[j+1])*(i-j) end
 function P.u(x) if x>=P.time then return FREE+(x-P.time) end return at(U,x) end
 function P.pos(x) return q.front*V(1,0,1)+up*(q.floor0+at(Y,x))-q.dir*at(Z,x)+right*at(X,x) end
 function P.when(m) for i,x in U do if x>=m then return T[i] end end return P.time end
 -- 0 to 1 for the view, from the reach until the landing
 local ca,cb=P.when(math.max(.20,P.us)),P.when(LAND)
 function P.look(x) return math.clamp((x-ca)/(cb-ca),0,1) end
 -- the time that belongs to where the body is. near: about when
 function P.at(place,near)
  local z=(q.front-place):Dot(q.dir)
  local a=math.clamp(near,0,P.time)
  local v=(at(Z,a)-at(Z,a+.02))/.02
  if v<1 then return a end
  local d=(at(Z,a)-z)/v
  return math.abs(d)<.07 and math.clamp(a+d,0,P.time) or a
 end
 P.finish=P.pos(P.time)
 P.land=q.front*V(1,0,1)+up*q.floor1-q.dir*(FAR-P.deep)+right*(X[#X]+k*.36)
 P.enter=math.min(.2,reach*.8)
 P.exit=q.dir*PACE
 P.low=true
 P.final=true
 P.events={push=P.when(PUSH),touch=P.when(TOUCH),let=P.when(LET),land=P.when(LAND)}
 return P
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
 local function floor(p) local r=workspace:Raycast(p,-up*14,rays) return r and r.Position.Y or p.Y-H end
 local from=root.Position
 local over=(front-from):Dot(dir)+depth+2
 local toes={}
 for _,s in {"Left","Right"} do toes[s]=from+dir*(s==foot and .7 or .4) end
 return M.plan({front=front,dir=dir,top=contact.Y,depth=math.max(depth,.2),from=from,floor0=floor(from),floor1=floor(from+dir*over+up*2),stand=H,velocity=dir*PACE,toes=toes,
  contact=function() return contact end,turn=root.CFrame.Rotation})
end

function M.new(character,humanoid,root,links)
 local self={}
 local at,own={},{}
 for _,n in ORDER do at[n]=links[n][1].Position own[n]=links[n][2]:Inverse().Position end
 local size=character.LeftFoot.Size
 local TIP,HEEL=V(0,-size.Y*.5,-size.Z*.5),V(0,-size.Y*.5,size.Z*.5)
 local LEN={}
 for _,s in {"Left","Right"} do
  LEN[s.."Leg"]=(at[s.."LowerLeg"]-own[s.."UpperLeg"]).Magnitude+(at[s.."Foot"]-own[s.."LowerLeg"]).Magnitude
  LEN[s.."Arm"]=(at[s.."LowerArm"]-own[s.."UpperArm"]).Magnitude+(at[s.."Hand"]-own[s.."LowerArm"]).Magnitude
 end
 -- how a leg part sits on its bone, so the knee folds like a hinge and never twists
 local BONE={}
 local function frame(y,x) y=y.Unit x=(x-y*x:Dot(y)).Unit return CFrame.fromMatrix(Vector3.zero,x,y,x:Cross(y)) end
 for _,s in {"Left","Right"} do
  BONE[s.."UpperLeg"]=frame(at[s.."LowerLeg"]-own[s.."UpperLeg"],Vector3.xAxis):Inverse()
  BONE[s.."LowerLeg"]=frame(at[s.."Foot"]-own[s.."LowerLeg"],Vector3.xAxis):Inverse()
 end
 local MID=(at.LeftUpperLeg+at.RightUpperLeg)*.5 -- middle of the hip joints in the pelvis
 local function put(v,t,from) for i=from or 2,#ORDER do local n=ORDER[i] local p=v[PARENT[n]] v[n]=cf(p*at[n])*(p.Rotation*t[n])*cf(-own[n]) end end
 local function build(mid,t)
  local r=t.LowerTorso.Rotation
  local v={LowerTorso=cf(mid)*r*cf(-MID)}
  put(v,t)
  return v
 end
 local function joint(v,n) return v[n]*own[n] end
 -- put the end of a limb on a spot. The middle joint keeps pointing where it points
 local function reach(v,s,leg,goal,rot,pole)
  local U,L,E=s..(leg and "UpperLeg" or "UpperArm"),s..(leg and "LowerLeg" or "LowerArm"),s..(leg and "Foot" or "Hand")
  local top,mid,stop=joint(v,U),joint(v,L),joint(v,E)
  local A,B=(mid-top).Magnitude,(stop-mid).Magnitude
  local d=goal-top
  if d.Magnitude<.05 then return end
  local len=math.clamp(d.Magnitude,math.abs(A-B)+.05,A+B-.003)
  local ax=d.Unit
  local p=pole or leg and (v[U].Rotation*Vector3.xAxis):Cross(ax) or mid-top -- a knee always folds the way its hinge goes
  p-=ax*p:Dot(ax)
  if p.Magnitude<.02 then p=V(0,0,leg and -1 or 1) p-=ax*p:Dot(ax) end
  local x=(len*len+A*A-B*B)/(2*len)
  local mid2=top+ax*x+p.Unit*math.sqrt(math.max(0,A*A-x*x))
  local stop2=top+ax*len
  if leg then
   local foot=v[E].Rotation
   local hinge=ax:Cross(p.Unit)
   v[U]=cf(top)*(frame(mid2-top,hinge)*BONE[U])*cf(-own[U])
   v[L]=cf(mid2)*(frame(stop2-mid2,hinge)*BONE[L])*cf(-own[L])
   v[E]=cf(stop2)*(rot or foot)*cf(-own[E])
   return
  end
  v[U]=cf(top)*(turn(mid-top,mid2-top)*v[U].Rotation)*cf(-own[U])
  v[L]=cf(mid2)*(turn(stop-mid,stop2-mid2)*v[L].Rotation)*cf(-own[L])
  v[E]=cf(stop2)*(rot or v[E].Rotation)*cf(-own[E])
 end
 local function lowest(n,c) local y=math.huge for _,p in POINTS[n] do y=math.min(y,(c*p).Y) end return y end
 local function turns(v)
  local t={LowerTorso=v.LowerTorso.Rotation}
  for i=2,#ORDER do local n=ORDER[i] t[n]=v[PARENT[n]].Rotation:Inverse()*v[n].Rotation end
  return t
 end
 local function cross(a,b,w) -- a to b, hips and turns. w per part
  local ta,tb,t=turns(a),turns(b),{}
  for _,n in ORDER do t[n]=ta[n]:Lerp(tb[n],w(n)) end
  return build((a.LowerTorso*MID):Lerp(b.LowerTorso*MID,w("Hips")),t)
 end
 local P,Lane,Inv
 local function toLane(c) c=Inv*c return P.side=="Right" and flip(c) or c end
 local function toWorld(c) return Lane*(P.side=="Right" and flip(c) or c) end
 local function pointIn(p) p=Inv*p return P.side=="Right" and V(-p.X,p.Y,p.Z) or p end
 local function name(n) return P.side=="Right" and SWAP[n] or n end
 -- joint turns of another move, seen from a root in the world -> parts in the lane
 local function bodyOf(t,rootCF)
  local w={HumanoidRootPart=rootCF}
  local v={}
  for _,n in ORDER do local l=links[n] w[n]=w[PARENT[n] or "HumanoidRootPart"]*l[1]*(t[n] or cf())*l[2] v[name(n)]=toLane(w[n]) end
  return v
 end
 -- how far a part is inside the barrier with its margin, and the shortest way out
 local function inside(v,n,top,back,margin)
  local most,way=0,nil
  for _,p in POINTS[n] do
   local w=v[n]*p
   local a,b,c=top+margin-w.Y,margin-w.Z,w.Z+back+margin
   local d=math.min(a,b,c)
   if d>most then most=d way=a<=b and a<=c and V(0,a,0) or b<=c and V(0,0,b) or V(0,0,-c) end
  end
  return most,way
 end
 -- how far a part reaches past the front, below the top
 local function past(v,n,top,margin)
  local most=0
  for _,p in POINTS[n] do local w=v[n]*p if w.Y<top-.04 and w.Z>-1 then most=math.max(most,margin-w.Z) end end
  return most
 end
 -- a knee that would go into the front turns out to the side instead. The foot stays
 local function clear(v,s,go,rot,was,dt)
  local top=P.top-P.floor0
  local up0,low0,foot0=v[s.."UpperLeg"],v[s.."LowerLeg"],v[s.."Foot"]
  local pole=joint(v,s.."LowerLeg")-joint(v,s.."UpperLeg")
  local side=V(s=="Left" and -1 or 1,0,.15)
  local function try(k)
   v[s.."UpperLeg"],v[s.."LowerLeg"],v[s.."Foot"]=up0,low0,foot0
   if k>0 then
    local ax=(go-joint(v,s.."UpperLeg")).Unit
    local p=pole-ax*pole:Dot(ax)
    reach(v,s,true,go,rot,p.Unit*(1-k)+side*k)
   end
   local a,b=inside(v,s.."UpperLeg",top,P.depth,.13) local c,d=inside(v,s.."LowerLeg",top,P.depth,.13)
   return math.max(b and b.Z>0 and a or 0,d and d.Z>0 and c or 0)
  end
  local k=0
  if try(0)>.002 then
   local lo,hi=0,.8
   if try(hi)>.002 then local best,m=0,math.huge for i=0,8 do local d=try(i*.1) if d<m-.002 then best,m=i*.1,d end end k=best
   else for _=1,7 do k=(lo+hi)*.5 if try(k)>.002 then lo=k else hi=k end end k=hi end
  end
  was=was or 0
  k=math.clamp(k,was-5*dt,was+14*dt) -- turns out and back in, no jump
  try(k)
  return k
 end
 function self:begin(plan)
  P=plan
  Lane=CFrame.lookAt(V(P.front.X,P.floor0,P.front.Z),V(P.front.X,P.floor0,P.front.Z)+P.dir)
  Inv=Lane:Inverse()
  self.anchor,self.lead,self.left,self.freed,self.tail,self.roll,self.handAt,self.tip,self.out,self.back,self.up,self.elbowUp,self.handUp=nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil
  self.land=pointIn(P.land)
  self.contact=pointIn(P.contact)
  self.floor1=P.floor1-P.floor0
 end
 function self:info() return P end
 -- foot flat or on its toe with the toe tip on a spot
 local function planted(v,s,spot,rot)
  local pitch=rot.LookVector.Y -- toe up is positive
  local pivot=pitch>.002 and HEEL or TIP
  local yaw=CFrame.Angles(0,math.atan2(-rot.LookVector.X,-rot.LookVector.Z),0)
  local goal=spot+V(0,.004,0)+yaw*(pivot-TIP)-rot*pivot
  -- the lowest corner touches, whatever the turn
  local y=lowest(s.."Foot",cf(goal)*rot)-spot.Y
  goal-=V(0,y-.004,0)
  return goal+rot*own[s.."Foot"]
 end
 -- root: its place in the world. t: seconds since the vault began. after: turns of the move that follows (only once it is over)
 -- returns joint turns, parts in the world and true when nothing of the vault is left
 function self:pose(rootCF,t,after,dt)
  dt=dt or 1/60
  if after then self.tail=(self.tail or 0)+dt end
  if not after then t=P.at(rootCF.Position,P.age or t) end
  local u=after and FREE+self.tail or P.u(t)
  self.u=u
  local a,b,w=row(BODY,0,math.max(u,0))
  local rel=toLane(rootCF)
  local now={}
  for k,n in ORDER do now[n]=quat(a,b,w,k*4) end
  local mid=V(rel.X+a[1]+(b[1]-a[1])*w,hips(P,u),rel.Z+a[3]+(b[3]-a[3])*w)
  local v=build(mid,now)
  local top=P.top-P.floor0
  -- out of the walk
  if t<P.enter+.02 and P.before and not after then
   local old=bodyOf(P.before(t),P.turn+V(rootCF.X,P.floor0+humanoid.HipHeight+root.Size.Y*.5,rootCF.Z))
   self.old=old
   v=cross(old,v,function(n) return sm(0,n=="Head" and P.enter+.02 or n=="Hips" and P.enter*.9 or P.enter,t) end)
  end
  -- a lower barrier: the chest goes down as far as the hand needs
  local hold=u<GONE and sm(.10,TOUCH-.06,u)*(1-sm(LET,GONE,u)) or 0
  hold=math.min(hold,sm(0,math.min(.18,P.reach*.95),t))
  local grip
  if hold>0 then
   local pa,pb,pw=row(PALM,D.handFrom,u)
   local palm=cf(pa[1]+(pb[1]-pa[1])*pw,pa[2]+(pb[2]-pa[2])*pw,pa[3]+(pb[3]-pa[3])*pw)*quat(pa,pb,pw,4)
   grip=cf(self.contact+V(0,.003,0))*palm
   local wrist=grip*own.LeftHand
   local want=LEN.LeftArm*(u<LET-.2 and P.high<-.3 and .95 or u<LET and .985 or 1.02)
   local function miss(k)
    local pivot=joint(v,"UpperTorso")
    local r=CFrame.Angles(-k,0,k*.22)
    return (pivot+r*(joint(v,"LeftUpperArm")-pivot)-wrist).Magnitude-want
   end
   if u>.1 and miss(0)>0 then
    local lo,hi=0,P.high<-.3 and .95 or .12
    if miss(hi)>0 then lo=hi else for _=1,9 do local m=(lo+hi)*.5 if miss(m)>0 then lo=m else hi=m end end end
    local k=lo*sm(P.high<-.3 and .12 or .28,TOUCH,u)*(1-sm(LET-.05,GONE+.05,u))
    self.lean=k
    local pivot=joint(v,"UpperTorso")
    local r=cf(pivot)*CFrame.Angles(-k,0,k*.22)*cf(-pivot)
    for _,n in {"UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand"} do v[n]=r*v[n] end
    local neck=joint(v,"Head") -- the eyes stay on the way
    v.Head=cf(neck)*CFrame.Angles(k*.6,0,0)*cf(-neck)*v.Head
   end
  end
  -- pressed close to it: the chest stays upright enough to keep off the front
  if P.tight and u<.62 and not after then
   local list={"UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand"}
   local pivot=joint(v,"UpperTorso")
   local was={} for _,n in list do was[n]=v[n] end
   local function try(k) local r=cf(pivot)*CFrame.Angles(k,0,0)*cf(-pivot) for _,n in list do v[n]=r*was[n] end return past(v,"UpperTorso",top,.06) end
   local k=0
   if try(0)>.002 then local lo,hi=0,.8 for _=1,7 do k=(lo+hi)*.5 if try(k)>.002 then lo=k else hi=k end end k=hi end
   k=math.max(k,(self.up or 0)-4*dt) self.up=k
   local d=math.min(try(k),.3)
   if d>0 then for _,n in ORDER do v[n]+=V(0,0,d) end end
  elseif u<.6 and not after and rel.Z<1.75 then
   local function deep() local d,way=inside(v,"UpperTorso",top,P.depth,.03) return way and way.Z>0 and d or 0 end
   local list={"UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand"}
   for _=1,11 do
    if deep()<=.002 then break end
    local pivot=joint(v,"UpperTorso")
    local r=cf(pivot)*CFrame.Angles(.07,0,0)*cf(-pivot)
    for _,n in list do v[n]=r*v[n] end
   end
   -- still too close: the whole body stands back a little, the feet are set after this
   local d=math.max((inside(v,"UpperTorso",top,P.depth,.03)),(inside(v,"LeftUpperLeg",top,P.depth,.03)))
   d=math.min(d,.3)*(1-sm(.5,.6,u))
   if d>0 then for _,n in ORDER do v[n]+=V(0,0,d) end end
  end
  -- the pushing foot: the toe stays where it stands. The hips never come down for it, the heel comes up instead,
  -- as far as the leg needs. When even that is not enough the push is over
  local max=LEN.LeftLeg
  if not self.freed and not after then
   if not self.anchor then
    local x=self.old and P.down and (self.old.LeftFoot*TIP).X or mid.X-.33
    self.anchor=V(x,0,P.toe)
    if P.down and self.old then self.anchor=V(x,0,(self.old.LeftFoot*TIP).Z) end
   end
   local clip=v.LeftFoot.Rotation
   local hip=joint(v,"LeftUpperLeg")
   local function stand(k) local r=clip*CFrame.Angles(-k,0,0) local g=planted(v,"Left",self.anchor,r) return g,r,(g-hip).Magnitude end
   local now=-math.asin(math.clamp(clip.LookVector.Y,-1,1)) -- how far the heel is up already
   local h=0
   local go,rot,need=stand(0)
   if need>max*LONG and self.anchor.Z>hip.Z-.3 then
    local lo,hi=0,math.max(0,HEELUP-now)
    if select(3,stand(hi))>max*LONG then h=hi else for _=1,9 do h=(lo+hi)*.5 if select(3,stand(h))>max*LONG then lo=h else hi=h end end h=hi end
    go,rot,need=stand(h)
   end
   if self.anchor.Z<.6 and now+h>0 then -- close to the front the shoe can only tip as far as there is room
    local function hits(x) local g,r=stand(x) local d,way=inside({LeftFoot=cf(g)*r*cf(-own.LeftFoot)},"LeftFoot",top,P.depth,.03) return way and way.Z>0 and d>.001 end
    if hits(h) then
     local lo,hi=-now,h
     for _=1,8 do local x=(lo+hi)*.5 if hits(x) then hi=x else lo=x end end
     h=lo go,rot,need=stand(h)
    end
   end
   local k=P.down and 1 or sm(0,1,t/P.plant)
   if k<1 then
    -- on its way down to the last step
    local from=joint(v,"LeftFoot")
    go=from:Lerp(go,k)
    go=V(go.X,math.max(go.Y,from.Y*(1-k)+go.Y*k),go.Z)
   end
   if k>=1 and t>P.enter*.6 and (u>PUSH or need>max*1.004) then self.freed=t
   else
    self.left,self.tip=go-joint(v,"LeftFoot"),h
    reach(v,"Left",true,go,rot)
    self.out=clear(v,"Left",go,rot,self.out,dt)
   end
  end
  if self.freed then
   local k=1-sm(0,.10,t-self.freed)
   if self.left and k>0 then
    local rot=v.LeftFoot.Rotation*CFrame.Angles(-(self.tip or 0)*k,0,0)
    local go=joint(v,"LeftFoot")+self.left*k
    reach(v,"Left",true,go,rot)
   end
   if u<.85 then
    -- over something low he hardly rises: the shoe comes off the floor before it goes forward
    local shoe=v.LeftFoot*TIP
    local far=V(shoe.X-self.anchor.X,0,shoe.Z-self.anchor.Z).Magnitude
    local up=math.min(.3,far*1.5)-lowest("LeftFoot",v.LeftFoot)
    if up>0 then reach(v,"Left",true,joint(v,"LeftFoot")+V(0,up,0),v.LeftFoot.Rotation) end
   end
   if P.tight and u<.85 then
    self.out=clear(v,"Left",joint(v,"LeftFoot"),v.LeftFoot.Rotation,self.out,dt)
    -- the thigh behind stays behind until the hips are over the edge
    local hip=joint(v,"LeftUpperLeg")
    local up0,low0,foot0=v.LeftUpperLeg,v.LeftLowerLeg,v.LeftFoot
    local function try(k) local r=cf(hip)*CFrame.Angles(-k,0,0)*cf(-hip) v.LeftUpperLeg,v.LeftLowerLeg,v.LeftFoot=r*up0,r*low0,r*foot0 return past(v,"LeftUpperLeg",top,.07) end
    local k=0
    if try(0)>.002 then local lo,hi=0,.4 for _=1,6 do k=(lo+hi)*.5 if try(k)>.002 then lo=k else hi=k end end k=hi end
    k=math.clamp(k,(self.back or 0)-3*dt,(self.back or 0)+6*dt) self.back=k
    try(k)
   end
  end
  -- the other foot was still standing when he pressed: it stays until the last step is down
  if P.stand and t<P.plant+.12 and self.old then
   if not self.lead then self.lead=V((self.old.RightFoot*TIP).X,0,(self.old.RightFoot*TIP).Z) end
   local k=1-sm(P.plant-.02,P.plant+.12,t)
   local rot=v.RightFoot.Rotation:Lerp(self.old.RightFoot.Rotation,k)
   local go=planted(v,"Right",self.lead,rot)
   reach(v,"Right",true,joint(v,"RightFoot"):Lerp(go,k),rot)
  end
  -- the hand
  self.hold,self.far=hold,0
  if grip then
   local rot=v.LeftHand.Rotation:Lerp(grip.Rotation,hold)
   local p=v.LeftHand.Position:Lerp(grip.Position,hold)
   if P.tight and t<P.reach and self.old then -- close to the front the hand goes up first, then over the edge
    self.handAt=self.handAt or self.old.LeftHand.Position-rel.Position
    local from=self.handAt+rel.Position
    local r=P.reach
    local x,y,z=sm(0,r,t),sm(0,r*.66,t),sm(r*.40,r,t)
    local edge=math.min(from.Z,.50)
    local ahead=from.Z+(edge-from.Z)*sm(0,r*.5,t)
    p=V(from.X+(grip.Position.X-from.X)*x,from.Y+(grip.Position.Y-from.Y)*y+1.2*y*(1-z)*z,ahead+(grip.Position.Z-ahead)*z)
    -- round the outside of the shoulder, never through it
    local d=p+rot*own.LeftHand-joint(v,"LeftUpperArm")
    local room=.80^2-d.Y^2-d.Z^2
    if room>0 then p-=V(math.max(0,math.sqrt(room)+d.X)*math.min(1,t/.03),0,0) end
   end
   local wrist=grip*own.LeftHand
   self.far=(wrist-joint(v,"LeftUpperArm")).Magnitude/LEN.LeftArm
   if u>LET-.25 and self.far>.995 then -- too far to hold on: it lets go early
    local k=1-sm(.995,1.10,self.far)
    rot=v.LeftHand.Rotation:Lerp(rot,k) p=v.LeftHand.Position:Lerp(p,k) self.hold*=k
    p+=V(0,.3*(1-k)*(1-sm(LET-.05,GONE,u)),0) -- and passes above the top
   end
   local pole=joint(v,"LeftLowerArm")-joint(v,"LeftUpperArm")
   pole=pole:Lerp(V(-1,.3,.2)*pole.Magnitude,u<TOUCH and math.min(1,4*hold*(1-hold)) or 0)
   if P.tight then
    pole=pole:Lerp(V(-1,.45,.25)*pole.Magnitude,1-sm(TOUCH+.05,TOUCH+.2,u))
    pole=pole:Lerp(V(-.6,1,.35)*pole.Magnitude,sm(P.reach*.2,P.reach*.45,t)*(1-sm(P.reach*.8,P.reach*1.2,t))) -- elbow up while the hand passes the shoulder
   elseif P.z0<1.95 then pole=pole:Lerp(V(-1,.45,.25)*pole.Magnitude,1-sm(TOUCH+.05,TOUCH+.2,u)) end
   reach(v,"Left",false,p+rot*own.LeftHand,rot,pole)
  end
  -- hands come over the edge from above, never through the front
  if P.tight and u<.62 and not after then
   for _,s in {"Left","Right"} do
    local d=past(v,s.."Hand",top,.03)
    if d>.002 then reach(v,s,false,joint(v,s.."Hand")+V(0,0,math.min(d,1)),v[s.."Hand"].Rotation,joint(v,s.."LowerArm")-joint(v,s.."UpperArm")+V(s=="Left" and -.3 or .3,.1,.3)) end
   end
  elseif u<.5 and not after then
   for _,s in {"Left","Right"} do
    local low,near=math.huge,math.huge
    for _,p in POINTS[s.."Hand"] do local q=v[s.."Hand"]*p low=math.min(low,q.Y) near=math.min(near,q.Z) end
    local miss=top+(s=="Left" and 0 or .05)-1.25*math.max(near-.02,0)-low
    if u>TOUCH and s=="Left" then miss=0 end
    miss*=sm(0,.10,t)
    if miss>.002 then
     local pole=joint(v,s.."LowerArm")-joint(v,s.."UpperArm")
     reach(v,s,false,joint(v,s.."Hand")+V(0,math.min(miss,1.2),0),v[s.."Hand"].Rotation,pole+V(0,.4,.2))
    end
   end
  end
  -- let go, the hand lifts off and swings down behind him, clear of the back edge
  if u>LET and not after then
   local by=sm(1.10,1.24,u)*(1-sm(1.28,1.44,u))
   if by>0 then reach(v,"Left",false,joint(v,"LeftHand")+V(-.04,.10,-.36)*by,v.LeftHand.Rotation) end
   for _=1,4 do
    local d,way=inside(v,"LeftHand",top,P.depth,.10*sm(LET,LET+.06,u))
    if d<=.002 or not way then break end
    if way.Z>0 then way=V(0,top+.02-(v.LeftHand.Position.Y-.2),0) end
    reach(v,"Left",false,joint(v,"LeftHand")+way,v.LeftHand.Rotation)
   end
  end
  -- the supporting arm stays over the near edge: the elbow goes up and out as far as it has to
  if u<LET and u>.08 and not after then
   local function deep() return math.max((inside(v,"LeftLowerArm",top,P.depth,MARGIN_ARM)),(inside(v,"LeftUpperArm",top,P.depth,MARGIN_ARM))) end
   local up0,low0,hand0=v.LeftUpperArm,v.LeftLowerArm,v.LeftHand
   local stop,rot=joint(v,"LeftHand"),v.LeftHand.Rotation
   local pole=joint(v,"LeftLowerArm")-joint(v,"LeftUpperArm")
   local function try(k,h)
    v.LeftUpperArm,v.LeftLowerArm,v.LeftHand=up0,low0,hand0
    if k>0 or h>0 then reach(v,"Left",false,stop+V(0,h,0),rot,pole+V(-.55,1.1,.25)*k) end
    return deep()
   end
   local k,h=0,0
   if try(0,0)>.002 then
    local lo,hi=0,2.4
    if try(hi,0)<=.002 then for _=1,8 do k=(lo+hi)*.5 if try(k,0)>.002 then lo=k else hi=k end end k=hi
    else
     k=hi
     if u<TOUCH-.02 then lo,hi=0,.7 for _=1,8 do h=(lo+hi)*.5 if try(k,h)>.002 then lo=h else hi=h end end h=hi end
    end
   end
   k=math.max(k,(self.elbowUp or 0)-9*dt) h=math.max(h,(self.handUp or 0)-7*dt)
   if u>=TOUCH-.02 then h=math.min(h,.4*math.max(0,TOUCH-u)) end
   self.elbowUp,self.handUp=k,h
   try(k,h)
  end
  -- close to it the arm goes a long way round. It keeps the roll it had, and takes the one of the motion once the palm is down
  if P.tight and not after and t<P.reach*2 then
   local w=sm(P.reach*.9,P.reach*2,t)
   self.roll=self.roll or {}
   for n,c in {LeftUpperArm="LeftLowerArm",LeftLowerArm="LeftHand"} do
    local top=joint(v,n)
    local dir=(joint(v,c)-top).Unit
    local was=self.roll[n]
    local r=v[n].Rotation
    if was then r=(turn(was[1],dir)*was[2]):Lerp(r,w) end
    v[n]=cf(top)*r*cf(-own[n])
    self.roll[n]={dir,r}
   end
  end
  -- shoes and shins stay clear of the barrier
  self.push=0
  if t>.02 and rel.Z>-P.depth-2.3 then
   for _,s in {"Right","Left"} do
    if (s=="Right" and not (P.stand and t<P.plant)) or (s=="Left" and self.freed) then
     for _=1,5 do
      local most,way=0,nil
      for _,n in {"Foot","LowerLeg"} do local d,q=inside(v,s..n,top,P.depth,s=="Left" and MARGIN_BEHIND or MARGIN) if d>most then most,way=d,q end end
      if most<=.001 then break end
      self.push=math.max(self.push,most)
      reach(v,s,true,joint(v,s.."Foot")+way*1.05)
     end
    end
   end
  end
  -- the landing foot: down on its spot and it stays there
  if u>1.36 then
   local rot=v.RightFoot.Rotation
   local go=planted(v,"Right",self.land,rot)
   local k=sm(1.38,LAND,u)
   local hip=joint(v,"RightUpperLeg")
   local need=(go-hip).Magnitude
   if u>=LAND and need>max*.992 and need<max*1.12 and not after then
    local flat=V(go.X-hip.X,0,go.Z-hip.Z).Magnitude
    local h=math.sqrt(math.max(.2,(max*.992)^2-flat*flat))
    for _,n in ORDER do v[n]+=V(0,math.max(-.2,math.min(0,go.Y+h-hip.Y)),0) end
   end
   self.k=k
   reach(v,"Right",true,joint(v,"RightFoot"):Lerp(go,k),rot)
  end
  local done=false
  if after then
   local walk=bodyOf(after,rootCF)
   local e=sm(.02,.22,self.tail)
   v=cross(v,walk,function() return e end)
   -- the foot that took the weight stays down until the walk has it
   local rot=v.RightFoot.Rotation
   local go=planted(v,"Right",self.land,rot)
   local k=1-sm(.14,.24,self.tail)
   local d=go-joint(v,"RightFoot")
   if k>0 and d.Magnitude<.8 then reach(v,"Right",true,joint(v,"RightFoot")+d*k+V(0,.7*math.max(0,V(d.X,0,d.Z).Magnitude-.1)*math.sin(math.pi*k),0),rot) end -- when he stops it steps into place instead of sliding
   done=self.tail>=.24
  end
  -- nothing through the floor
  for _,s in {"Left","Right"} do
   local z=v[s.."Foot"].Position.Z
   if z>-.2 or z<-P.depth+.2 then
    local y=lowest(s.."Foot",v[s.."Foot"])-(z>-.2 and 0 or self.floor1)
    if y<.004 then reach(v,s,true,joint(v,s.."Foot")+V(0,.004-y,0)) end
   end
  end
  local o,world={},{HumanoidRootPart=rootCF}
  for _,n in ORDER do world[n]=toWorld(v[name(n)]) end
  for _,n in ORDER do
   local l=links[n]
   o[n]=l[1]:Inverse()*world[PARENT[n] or "HumanoidRootPart"]:ToObjectSpace(world[n])*l[2]:Inverse()
  end
  return o,world,done
 end
 return self
end
return M
