-- Slide 03. Plays the slide keys in Slide03Data on the real joints. Looks only, it never moves the body.
-- enter: the run that was playing hands over to the slide, whatever step it was on
-- pose:  the slide itself. The hands and feet are placed on the floor every frame, not only on the keys
-- leave: hands over to whatever plays next
local D=require(script.Parent:WaitForChild("Slide03Data"))
local config=require(script.Parent:WaitForChild("Config"))
local cf,V=CFrame.new,Vector3.new
local M={LEAVE=.16,LENGTH=.9}
M.runStart=D.runStart
local ORDER={"LowerTorso","UpperTorso","Head"}
local PARENT={LowerTorso="HumanoidRootPart",UpperTorso="LowerTorso",Head="UpperTorso"}
for _,s in {"Left","Right"} do
 for i,n in {"UpperArm","LowerArm","Hand"} do PARENT[s..n]=i==1 and "UpperTorso" or s..({"UpperArm","LowerArm"})[i-1] table.insert(ORDER,s..n) end
 for i,n in {"UpperLeg","LowerLeg","Foot"} do PARENT[s..n]=i==1 and "LowerTorso" or s..({"UpperLeg","LowerLeg"})[i-1] table.insert(ORDER,s..n) end
end
local CHANNELS={"hip","hipR","chestR","headR"}
for _,s in {"Left","Right"} do for _,x in {"Leg","LegP","FootR","Arm","ArmP","HandR"} do table.insert(CHANNELS,s..x) end end

local function smooth(a,b,x) local w=math.clamp((x-a)/(b-a),0,1) return w*w*(3-2*w) end
-- distance covered t seconds into the slide, from the game's own slide speeds
local function travel(t)
 local a,b,T=config.SlideSpeed,config.SlideEndSpeed,config.SlideTime
 local k=T/M.LENGTH -- the clip runs on a 0.9 s clock
 if t<=M.LENGTH then return (a*t+(b-a)*t*t/(2*M.LENGTH))*k end
 local u=t-M.LENGTH
 local up=math.min(u,(config.Sprint-b)/config.SprintAccel)
 return (a+b)/2*T+b*up+config.SprintAccel*up*up/2+config.Sprint*math.max(0,u-up)
end

-- smooth curve through keys: keeps its speed through a key, stops only where the direction turns, never overshoots
local function curve(T,Q)
 local n,w=#T,#Q[1]
 local d,m={},{}
 for i=1,n-1 do d[i]={} for j=1,w do d[i][j]=(Q[i+1][j]-Q[i][j])/(T[i+1]-T[i]) end end
 for i=1,n do
  m[i]={}
  for j=1,w do
   if i==1 then m[i][j]=d[1][j] elseif i==n then m[i][j]=d[n-1][j]
   else
    local a,b=d[i-1][j],d[i][j]
    if a*b>0 then
     local h0,h1=T[i]-T[i-1],T[i+1]-T[i]
     local p=(a*h1+b*h0)/(h0+h1)
     m[i][j]=math.sign(p)*math.min(math.abs(p),3*math.min(math.abs(a),math.abs(b)))
    else m[i][j]=0 end
   end
  end
 end
 return function(t)
  if t<=T[1] then return table.clone(Q[1]) elseif t>=T[n] then return table.clone(Q[n]) end
  local i=1 while T[i+1]<=t do i+=1 end
  local h=T[i+1]-T[i]
  local u=(t-T[i])/h
  local u2,u3=u*u,u*u*u
  local o={}
  for j=1,w do o[j]=(2*u3-3*u2+1)*Q[i][j]+(u3-2*u2+u)*h*m[i][j]+(3*u2-2*u3)*Q[i+1][j]+(u3-u2)*h*m[i+1][j] end
  return o
 end
end
local curves,clear,swing={},{},{}
for _,c in CHANNELS do
 local T,Q={},{}
 for i,k in D.order do T[i]=D.move[c] and D.move[c][k] or D.time[k] Q[i]=D.key[k][c] end
 curves[c]=curve(T,Q)
end
for g,list in D.clear do
 local T,Q={},{}
 for i,k in list do T[i]=k[1] Q[i]={k[2]} end
 clear[g]={from=T[1],to=T[#T],at=curve(T,Q)}
end
for n,q in D.swing do if n~="time" then swing[n]=curve(D.swing.time,q) end end
local swingFrom=D.swing.time[1]
local function vec(a) return V(a[1],a[2],a[3]) end
local function quat(a) local l=math.sqrt(a[1]^2+a[2]^2+a[3]^2+a[4]^2) return cf(0,0,0,a[1]/l,a[2]/l,a[3]/l,a[4]/l) end
local function lag(c,t)
 local d,u=D.lagDown[c] or 0,D.lagUp[c] or 0
 if d==0 and u==0 then return 0 end
 local w=smooth(.34,.50,t)
 return (d*(1-w)+u*w)*smooth(0,.05,t)*(1-smooth(.84,.92,t))
end
local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return cf() end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end
local function part(a,b,w) -- some of the way from turn a to turn b, the short way round
 local axis,ang=(a:Inverse()*b):ToAxisAngle()
 if ang>math.pi then ang-=2*math.pi end
 return math.abs(ang)<1e-6 and a or a*CFrame.fromAxisAngle(axis,ang*w)
end

function M.new(character,humanoid,root,links)
 local self={}
 local H=humanoid.HipHeight+root.Size.Y*.5
 local scale=H/2.974
 local at,own={},{} -- joint seen from the parent, and from the part itself
 for _,n in ORDER do at[n]=links[n][1].Position own[n]=links[n][2]:Inverse().Position end
 local points={}
 for n,list in D.points do
  local s=character[n].Size/vec(list.size)
  points[n]={}
  for i,p in list do if type(i)=="number" then table.insert(points[n],vec(p)*s) end end
 end
 local function lowest(n,r) local y=math.huge for _,p in points[n] do y=math.min(y,(r*p).Y) end return y end
 local function joint(v,n) return v[n]*own[n] end

 -- two bones to a target. The middle joint folds like a hinge and never twists
 local function reach(v,U,L,E,top,target,pole,leg)
  local u0,l0=at[L]-own[U],at[E]-own[L]
  local a,b=u0.Magnitude,l0.Magnitude
  local d=target-top
  local len=math.clamp(d.Magnitude,math.abs(a-b)+.02,a+b-.004)
  local ax=d.Unit
  local x=(len*len+a*a-b*b)/(2*len)
  pole=(pole-ax*pole:Dot(ax)).Unit
  local mid=top+ax*x+pole*math.sqrt(math.max(0,a*a-x*x))
  local stop=top+ax*len
  local side=ax:Cross(pole).Unit
  if not leg then side=-side end
  local function frame(dir,rest)
   local up=-dir.Unit
   local back=side:Cross(up).Unit
   return CFrame.fromMatrix(Vector3.zero,side,up,back)*turn(rest.Unit,-Vector3.yAxis)
  end
  v[U]=cf(top)*frame(mid-top,u0)*cf(-own[U])
  v[L]=cf(mid)*frame(stop-mid,l0)*cf(-own[L])
  return stop
 end
 -- move one foot up or down, the knee takes it and nothing twists
 local function foot(v,s,want,onlyUp)
  local U,L,F=s.."UpperLeg",s.."LowerLeg",s.."Foot"
  local e=want-(lowest(F,v[F].Rotation)+v[F].Y)
  if onlyUp then e=math.max(0,e) end
  if math.abs(e)<.0005 then return end
  local top,mid,stop=joint(v,U),joint(v,L),joint(v,F)
  local ax=(stop-top).Unit
  local pole=mid-top pole-=ax*pole:Dot(ax)
  local goal=stop+Vector3.yAxis*e
  local q=(goal-top).Unit
  pole-=q*pole:Dot(q)
  if pole.Magnitude<1e-4 then return end
  pole=pole.Unit
  local a,b=(mid-top).Magnitude,(stop-mid).Magnitude
  local d=math.clamp((goal-top).Magnitude,math.abs(a-b)+.02,a+b-.002)
  local x=(d*d+a*a-b*b)/(2*d)
  local mid2=top+q*x+pole*math.sqrt(math.max(0,a*a-x*x))
  local stop2=top+q*d
  local ru,rl,rf=turn(mid-top,mid2-top)*v[U].Rotation,turn(stop-mid,stop2-mid2)*v[L].Rotation,v[F].Rotation
  v[U]=cf(top)*ru*cf(-own[U]) v[L]=cf(mid2)*rl*cf(-own[L]) v[F]=cf(stop2)*rf*cf(-own[F])
 end
 local function turns(v) -- body space -> joint turns
  local t={}
  for _,n in ORDER do t[n]=n=="LowerTorso" and v[n].Rotation or v[PARENT[n]].Rotation:Inverse()*v[n].Rotation end
  return t
 end
 local function put(v,t,from) -- joint turns -> body space, hips stay
  for i=from or 2,#ORDER do
   local n=ORDER[i]
   if t[n] then local p=v[PARENT[n]] v[n]=cf(p*at[n])*(p.Rotation*t[n])*cf(-own[n]) end
  end
 end

 -- while getting up the feet are planted. If the body covers less ground than planned (key let go, a wall),
 -- this is the difference, so the feet still stay where they are
 local first
 function self:slip(t,moved)
  if t<.64 then first=nil return 0 end
  local d=moved-travel(t)
  first=first or d
  return math.clamp(d-first,-.6,.6)*(1-smooth(.80,.90,t))
 end
 -- the slide at t seconds, in body space (floor at 0)
 -- wall: distance from the body to something solid in front. The feet stop there and the knees take it
 function self:pose(t,slip,wall)
  t=math.max(t,0)
  local c={}
  for _,n in CHANNELS do c[n]=curves[n](t-lag(n,t)) end
  local function height(g) local q=clear[g] if q and t>=q.from and t<=q.to then return q.at(t)[1]*scale end end
  local gone=travel(t)+(slip or 0)
  local v={}
  local hr=quat(c.hipR)
  local hp=vec(c.hip)*scale
  local h=height("hip")
  if h then hp=V(hp.X,h-lowest("LowerTorso",hr),hp.Z) end
  v.LowerTorso=cf(hp)*hr
  local function hang(n,r) v[n]=cf(v[PARENT[n]]*at[n])*r*cf(-own[n]) end
  hang("UpperTorso",quat(c.chestR)) hang("Head",quat(c.headR))
  for _,s in {"Left","Right"} do
   local U,L,F=s.."UpperLeg",s.."LowerLeg",s.."Foot"
   local r=quat(c[s.."FootR"])
   local g=vec(c[s.."Leg"])
   local floor=(r*own[F]).Y-lowest(F,r)
   local up=height(F)
   g=V(g.X*scale,up and floor+up or math.max(g.Y*scale,floor+.004),(g.Z+gone)*scale)
   if wall then
    local toe=0 for _,p in points[F] do toe=math.max(toe,-(r*(p-own[F])).Z) end
    g=V(g.X,g.Y,math.max(g.Z,toe+.06-wall))
   end
   local stop=reach(v,U,L,F,v.LowerTorso*at[U],g,vec(c[s.."LegP"]),true)
   v[F]=cf(stop)*r*cf(-own[F])
   U,L,F=s.."UpperArm",s.."LowerArm",s.."Hand"
   local top=v.UpperTorso*at[U]
   local hq,pole=quat(c[s.."HandR"]),vec(c[s.."ArmP"])
   g=vec(c[s.."Arm"])*scale
   if s=="Left" then
    stop=reach(v,U,L,F,top,v.UpperTorso*g,v.UpperTorso.Rotation*pole,false)
    v[F]=cf(stop)*(v[L].Rotation*hq)*cf(-own[F])
   else
    local want=height(F)
    for _=1,4 do
     stop=reach(v,U,L,F,top,g,pole,false)
     v[F]=cf(stop)*(v[L].Rotation*hq)*cf(-own[F])
     local lo=math.min(lowest(F,v[F].Rotation)+v[F].Y,lowest(L,v[L].Rotation)+v[L].Y)
     local e=want and want-lo or math.max(0,.004-lo)
     if math.abs(e)<.001 then break end
     g=stop+Vector3.yAxis*e
    end
   end
  end
  if t>swingFrom then
   local q={}
   for n,f in swing do q[n]=quat(f(t)) end
   put(v,q)
   foot(v,"Right",.004,true)
  end
  return v
 end
 -- pose a to pose b, each part its own amount, feet kept off the floor
 local function blend(a,b,w,right)
  local o={}
  local wl=w("LowerTorso")
  local r=part(a.LowerTorso.Rotation,b.LowerTorso.Rotation,wl)
  o.LowerTorso=cf(joint(a,"LowerTorso"):Lerp(joint(b,"LowerTorso"),wl))*r*cf(-own.LowerTorso)
  local ta,tb,t=turns(a),turns(b),{}
  for i=2,#ORDER do local n=ORDER[i] t[n]=part(ta[n],tb[n],w(n)) end
  put(o,t)
  if right then
   local function lo(v) return lowest("RightFoot",v.RightFoot.Rotation)+v.RightFoot.Y end
   local k=w("RightFoot")
   foot(o,"Right",lo(a)*(1-k)+lo(b)*k)
  else foot(o,"Right",.004,true) end
  foot(o,"Left",.004,true)
  return o
 end
 -- joint transforms <-> body space
 function self:body(t)
  local v={HumanoidRootPart=cf(0,H,0)}
  for _,n in ORDER do local l=links[n] v[n]=v[PARENT[n]]*l[1]*(t[n] or cf())*l[2] end
  return v
 end
 function self:joints(v)
  v.HumanoidRootPart=cf(0,H,0)
  local t={}
  for _,n in ORDER do local l=links[n] t[n]=l[1]:Inverse()*v[PARENT[n]]:ToObjectSpace(v[n])*l[2]:Inverse() end
  return t
 end
 local longest=0
 for _,x in D.enter do longest=math.max(longest,x) end
 self.enterTime=longest
 -- before: joint transforms of the move that was playing, still going
 -- lean the whole pose with a slope or stairs (radians, uphill is positive), around the ground under the body
 -- and turn it to where the body is really going, for a slide that starts at an angle or while looking around
 local function lean(v,tilt,yaw)
  tilt,yaw=tilt or 0,yaw or 0
  if math.abs(tilt)<.002 and math.abs(yaw)<.002 then return v end
  local r=CFrame.Angles(0,yaw,0)*CFrame.Angles(tilt,0,0)
  for _,n in ORDER do v[n]=r*v[n] end
  return v
 end
 function self:enter(t,before,moved,wall,tilt,yaw)
  local v=self:pose(t,moved and self:slip(t,moved),wall)
  if before and t<longest then v=blend(self:body(before),v,function(n) return smooth(0,D.enter[n],t) end,true) end
  return self:joints(lean(v,(tilt or 0)*smooth(0,.2,t),(yaw or 0)*smooth(0,.12,t)))
 end
 function self:leave(u,time,after,tilt,yaw)
  return self:joints(blend(lean(self:pose(M.LENGTH+u),tilt,yaw),self:body(after),function() return smooth(0,time,u) end))
 end
 return self
end
return M
