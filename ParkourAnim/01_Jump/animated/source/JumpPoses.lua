-- Static jump and landing poses, Phase 01. Review only, nothing in the game reads this.
-- Units are studs and degrees. fwd is forward, out is away from the body.
local cf,rot=CFrame.new,CFrame.Angles
local rad=math.rad
local M={}
local PARTS={"LowerTorso","UpperTorso","Head","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"}
M.parts=PARTS
local ATT={
 {"LowerTorso","UpperTorso","Waist"},{"UpperTorso","Head","Neck"},
 {"UpperTorso","LeftUpperArm","LeftShoulder"},{"LeftUpperArm","LeftLowerArm","LeftElbow"},{"LeftLowerArm","LeftHand","LeftWrist"},
 {"UpperTorso","RightUpperArm","RightShoulder"},{"RightUpperArm","RightLowerArm","RightElbow"},{"RightLowerArm","RightHand","RightWrist"},
 {"LowerTorso","LeftUpperLeg","LeftHip"},{"LeftUpperLeg","LeftLowerLeg","LeftKnee"},{"LeftLowerLeg","LeftFoot","LeftAnkle"},
 {"LowerTorso","RightUpperLeg","RightHip"},{"RightUpperLeg","RightLowerLeg","RightKnee"},{"RightLowerLeg","RightFoot","RightAnkle"},
}
local J,SIZE
function M.setup(model)
 J,SIZE={},{}
 for _,a in ATT do
  local n=a[3].."RigAttachment"
  J[a[2]]={a[1],model[a[1]][n].Position,model[a[2]][n].Position}
 end
 for _,n in PARTS do SIZE[n]=model[n].Size end
end
local function low(c,n)
 local s=SIZE[n]
 return c.Y-(math.abs(c.RightVector.Y)*s.X+math.abs(c.UpVector.Y)*s.Y+math.abs(c.LookVector.Y)*s.Z)*.5
end
M.low=low
local function turn(a,b)
 local x=a:Cross(b)
 if x.Magnitude<1e-6 then return CFrame.identity end
 return CFrame.fromAxisAngle(x.Unit,math.atan2(x.Magnitude,a:Dot(b)))
end
-- p: hip = LowerTorso height over the ground, z = forward shift, lean/yaw/roll for hips and chest,
-- legs either by foot target (x,f,h,pitch) or by angles (thigh,knee,foot)
function M.solve(p)
 local v={}
 local function hang(n,r)
  local j=J[n]
  v[n]=cf(v[j[1]]*j[2])*r*cf(-j[3])
 end
 local h=p.hips or {}
 v.LowerTorso=cf(0,p.hip,-(p.z or 0))*rot(0,rad(h.yaw or 0),0)*rot(-rad(h.lean or 0),0,0)*rot(0,0,rad(h.roll or 0))
 local c=p.chest or {}
 local chestYaw=rot(0,rad(c.yaw or 0),0)
 hang("UpperTorso",chestYaw*rot(-rad(c.lean or 0),0,0)*rot(0,0,rad(c.roll or 0)))
 local hd=p.head or {}
 hang("Head",rot(0,rad(hd.yaw or 0),0)*rot(rad(hd.pitch or 0),0,0)*rot(0,0,rad(hd.roll or 0)))
 local info={}
 for _,s in {"Left","Right"} do
  local k=s=="Right" and 1 or -1
  local a=p[s=="Right" and "ra" or "la"]
  local up=chestYaw*rot(0,-k*rad(a.az or 0),0)*rot(0,0,k*rad(a.out or 0))*rot(rad(a.fwd or 0),0,0)*rot(0,-k*rad(a.twist or 0),0)
  hang(s.."UpperArm",up)
  local fore=up*rot(rad(a.elbow or 0),0,0)
  hang(s.."LowerArm",fore)
  hang(s.."Hand",fore*rot(rad(a.wrist or 0),0,k*rad(a.bend or 0)))
  local l=p[s=="Right" and "rl" or "ll"]
  local U,L,F=s.."UpperLeg",s.."LowerLeg",s.."Foot"
  local spread=rot(0,0,k*rad(l.spread or 3))
  if l.thigh then
   hang(U,rot(0,-k*rad(l.yaw or 4),0)*spread*rot(rad(l.thigh),0,0))
   hang(L,v[U].Rotation*rot(-rad(l.knee),0,0))
   hang(F,rot(0,-k*rad(l.yaw or 4),0)*rot(-rad(l.pitch or 0),0,0))
   info[s]={knee=l.knee,miss=0}
  else
   -- pitch: heel up / toes down. h: height of the lowest point of the shoe
   local fr=rot(0,-k*rad(l.yaw or 5),0)*rot(-rad(l.pitch or 0),0,0)
   local f=cf(k*l.x,0,-l.f)*fr
   f=f+Vector3.yAxis*((l.h or 0)-low(f,F))
   local ankle=f*J[F][3]
   local hip=v.LowerTorso*J[U][2]
   local A=(J[L][2]-J[U][3]).Magnitude
   local B=(J[F][2]-J[L][3]).Magnitude
   local d=ankle-hip
   local len=math.min(d.Magnitude,A+B-.004)
   local ax=d.Unit
   local x=(len*len+A*A-B*B)/(2*len)
   local pole=Vector3.new(k*(l.kneeOut or .18),0,-1)
   pole=(pole-ax*pole:Dot(ax)).Unit
   local knee=hip+ax*x+pole*math.sqrt(math.max(0,A*A-x*x))
   local base=rot(0,-k*rad(l.yaw or 5),0)
   local u0=base*(J[L][2]-J[U][3])
   hang(U,turn(u0,knee-hip)*base)
   local l0=base*(J[F][2]-J[L][3])
   hang(L,turn(l0,hip+ax*len-knee)*base)
   hang(F,fr)
   local miss=d.Magnitude-len
   info[s]={knee=math.deg(math.acos(math.clamp((knee-hip).Unit:Dot((hip+ax*len-knee).Unit),-1,1))),miss=miss}
  end
 end
 return v,info
end
function M.mirror(p)
 local q=table.clone(p)
 local function flip(t) if not t then return end t=table.clone(t) if t.yaw then t.yaw=-t.yaw end if t.roll then t.roll=-t.roll end return t end
 q.hips,q.chest,q.head=flip(p.hips),flip(p.chest),flip(p.head)
 q.la,q.ra,q.ll,q.rl=p.ra,p.la,p.rl,p.ll
 return q
end
-- where the approved V5 camera puts the eye for a given head and view pitch (same formula as ParkourClient)
function M.eye(v,viewPitch,fall)
 local down=math.max(0,-math.sin(rad(viewPitch)))
 return v.Head*Vector3.new(0,.12,-(SIZE.Head.Z*.5+.12+.6*0))+Vector3.new(0,0,-.35*(fall or 0)),down
end
M.P=require(script.Poses)
return M
