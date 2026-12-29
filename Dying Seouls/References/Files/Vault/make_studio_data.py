import json
from vl import *
from vp import JO,KS,root,P
R=json.load(open("poses_v.json")); LAG=.0335
F,c=load("base_side.json"); B={}
for k in KS:
  f=min(F,key=lambda f:abs(f["t"]+LAG-R[k]["t"])); B[k]=dict(t=f["t"]+LAG,root=f["P"]["HumanoidRootPart"][1],parts={n:[*f["P"][n][1],*f["P"][n][0].ravel()] for n in JO})
json.dump({k:dict(t=B[k]["t"],root=list(map(float,B[k]["root"])),parts={n:list(map(float,v)) for n,v in B[k]["parts"].items()}) for k in KS},open("poses_now.json","w"))
def line(p):
  a=Ro.from_matrix(np.array(p[3:]).reshape(3,3)).as_rotvec(); return " ".join(("%.3f"%x).replace("0.",".",1) if abs(x)<1 else "%.3f"%x for x in(*p[:3],*a))
o=["-- Speed Vault 01, six still poses for review. Nothing in the game reads this.","-- Per body part: x y z in studs (floor y 0, front of the barrier z 0, running toward -z), then the turn as axis times angle.","-- t = seconds after the vault starts, root = where the game has the body box then. new = the proposed poses, now = the vault as it is, measured.","local D={}","D.order={"+",".join('"%s"'%n for n in JO)+"}"]
for nm,S in(("new",R),("now",B)):
  o.append("D.%s={"%nm)
  for k in KS: o.append(" %s={t=%.3f,root={%s},[["%(k,S[k]["t"],",".join("%.3f"%x for x in S[k]["root"]))+"|".join(line(S[k]["parts"][n]) for n in JO)+"]]},")
  o.append("}")
o.append('''function D.cf(set,k)
 local o,i={},0
 for s in string.gmatch(D[set][k][1],"[^|]+") do
  i+=1 local v={} for x in string.gmatch(s,"%S+") do table.insert(v,tonumber(x)) end
  local a=Vector3.new(v[4],v[5],v[6]) local m=a.Magnitude
  o[D.order[i]]=CFrame.new(v[1],v[2],v[3])*(m>1e-4 and CFrame.fromAxisAngle(a/m,m) or CFrame.identity)
 end
 return o
end
return D''')
s="\n".join(o); open("VaultPoseData.lua","w").write(s); print(len(s)); print(s)
