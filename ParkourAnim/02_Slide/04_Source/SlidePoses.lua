-- Static slide poses, Phase 02. Review only, nothing in the game reads this.
-- Studs and degrees, floor at y 0. lean is forward (negative leans back), roll negative puts the right side down.
local cf,rot,V=CFrame.new,CFrame.Angles,Vector3.new
local rad=math.rad
local M={}
local PARTS={"LowerTorso","UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
M.parts=PARTS
M.ROOT=2.974 -- body centre over the floor
-- joint positions in the R15 2.0 parts: parent, point in parent, point in part
local J={
 UpperTorso={"LowerTorso",V(0,0.1215,0.048),V(0,-0.712,0.0597)},
 Head={"UpperTorso",V(0,0.888,0.0597),V(0,-0.586,0)},
 LeftUpperArm={"UpperTorso",V(-1,0.651,0.0597),V(0.2901,0.3839,-0.0241)},
 LeftLowerArm={"LeftUpperArm",V(-0.2099,-0.3441,-0.0241),V(-0.0612,0.3842,-0.0002)},
 LeftHand={"LeftLowerArm",V(-0.0612,-0.3758,-0.0002),V(-0.0155,0.1225,-0.0062)},
 RightUpperArm={"UpperTorso",V(1,0.651,0.0597),V(-0.2901,0.3839,-0.0241)},
 RightLowerArm={"RightUpperArm",V(0.2099,-0.3441,-0.0241),V(0.0612,0.3842,-0.0002)},
 RightHand={"RightLowerArm",V(0.0612,-0.3758,-0.0002),V(0.0155,0.1225,-0.0062)},
 LeftUpperLeg={"LowerTorso",V(-0.5,-0.2785,0.048),V(-0.0648,0.4334,0.0288)},
 LeftLowerLeg={"LeftUpperLeg",V(-0.0648,-0.3886,0.0288),V(-0.0648,0.4356,0.0045)},
 LeftFoot={"LeftLowerLeg",V(-0.0648,-0.4904,0.0045),V(-0.0648,0.0017,0.1003)},
 RightUpperLeg={"LowerTorso",V(0.5,-0.2785,0.048),V(0.0648,0.4334,0.0288)},
 RightLowerLeg={"RightUpperLeg",V(0.0648,-0.3886,0.0288),V(0.0648,0.4356,0.0045)},
 RightFoot={"RightLowerLeg",V(0.0648,-0.4904,0.0045),V(0.0648,0.0017,0.1003)},
}
M.J=J
local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return cf() end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end
local function abs(t,d) t=t or d or {} return rot(0,rad(t.yaw or 0),0)*rot(-rad(t.lean or 0),0,0)*rot(0,0,rad(t.roll or 0)) end
local function R(c) return c-c.Position end
-- two bones to a target. base = rest direction of the limb parts, pole = where the middle joint points
local function reach(v,U,L,E,target,pole,base,info,key)
 local top=(v[J[U][1]]*cf(J[U][2])).Position
 local u0,l0=J[L][2]-J[U][3],J[E][2]-J[L][3]
 local A,B=u0.Magnitude,l0.Magnitude
 local d=target-top
 local len=math.clamp(d.Magnitude,math.abs(A-B)+.02,A+B-.004)
 local ax=d.Unit
 local x=(len*len+A*A-B*B)/(2*len)
 pole=(pole-ax*pole:Dot(ax)).Unit
 local mid=top+ax*x+pole*math.sqrt(math.max(0,A*A-x*x))
 local stop=top+ax*len
 -- bend axis stays the parts' own side axis, so the joint folds like a hinge and never twists
 local side=ax:Cross(pole).Unit
 local function frame(dir,rest)
  local up=-dir.Unit
  local back=side:Cross(up).Unit
  local c=CFrame.fromMatrix(V(0,0,0),side,up,back)
  return c*turn(rest.Unit,V(0,-1,0))
 end
 if not base then side=-side end -- knees fold back, elbows fold forward
 v[U]=cf(top)*frame(mid-top,u0)*cf(-J[U][3])
 v[L]=cf(mid)*frame(stop-mid,l0)*cf(-J[L][3])
 info[key]={bend=math.deg(math.acos(math.clamp((mid-top).Unit:Dot((stop-mid).Unit),-1,1))),miss=d.Magnitude-len}
 return stop
end
function M.solve(p)
 local v,info={},{}
 local function hang(n,r) local j=J[n] v[n]=cf((v[j[1]]*cf(j[2])).Position)*r*cf(-j[3]) end
 v.LowerTorso=cf(p.x or 0,p.hip,-(p.z or 0))*abs(p.hips)
 hang("UpperTorso",abs(p.chest))
 local hd=p.head or {}
 hang("Head",rot(0,rad(hd.yaw or 0),0)*rot(rad(hd.pitch or 0),0,0)*rot(0,0,rad(hd.roll or 0)))
 for _,s in {"Left","Right"} do
  local k=s=="Right" and 1 or -1
  local U,L,F=s.."UpperLeg",s.."LowerLeg",s.."Foot"
  local l=p[s=="Right" and "rl" or "ll"]
  -- ankle at x (out), f (forward), h (up); pitch: toes down is positive; pole: where the knee points
  local fr=rot(0,-k*rad(l.yaw or 5),0)*rot(-rad(l.pitch or 0),0,0)*rot(0,0,k*rad(l.roll or 0))
  local pole=l.pole or V(.18,0,1) pole=V(k*pole.X,pole.Y,-pole.Z)
  local stop=reach(v,U,L,F,V(k*l.x,l.h,-l.f),pole,true,info,s.."Leg")
  v[F]=cf(stop)*fr*cf(-J[F][3])
  local a=p[s=="Right" and "ra" or "la"]
  U,L,F=s.."UpperArm",s.."LowerArm",s.."Hand"
  pole=V(k*a.pole.X,a.pole.Y,-a.pole.Z)
  stop=reach(v,U,L,F,V(k*a.x,a.h,-a.f),pole,false,info,s.."Arm")
  -- hand: wrist bend from the forearm (flex, side, twist), or a set direction for the fingers and the palm
  local h
  if a.fingers then
   local f=V(k*a.fingers.X,a.fingers.Y,-a.fingers.Z).Unit local n=V(k*a.palm.X,a.palm.Y,-a.palm.Z) n=(n-f*n:Dot(f)).Unit
   local rt=n*-k h=CFrame.fromMatrix(V(0,0,0),rt,-f,rt:Cross(-f))
  else h=R(v[L])*rot(rad(a.flex or 0),k*rad(a.twist or 0),k*rad(a.side or 0)) end
  v[F]=cf(stop)*h*cf(-J[F][3])
 end
 return v,info
end
-- poses copied from the running game (body space, axis-angle)
function M.fromLog(s)
 local v,i={},0
 for w in string.gmatch(s,"[^|]+") do i+=1 local n={} for q in string.gmatch(w,"[^,]+") do table.insert(n,tonumber(q)) end
  local ax=V(n[4],n[5],n[6]) local r=ax.Magnitude>1e-5 and CFrame.fromAxisAngle(ax.Unit,ax.Magnitude) or cf()
  v[PARTS[i]]=cf(n[1],n[2]+M.ROOT,n[3])*r end
 return v
end
return M
