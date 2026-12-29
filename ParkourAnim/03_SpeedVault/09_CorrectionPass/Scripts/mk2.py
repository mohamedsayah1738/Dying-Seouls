import json,numpy as np
from scipy.spatial.transform import Rotation as Ro
R=json.load(open("/home/claude/v2/poses2.json")); JO=list(next(iter(R.values()))["parts"])
def f(x): x=round(x,3); s="%.3f"%x; s=s.rstrip("0").rstrip("."); s=s.replace("0.",".",1) if abs(x)<1 and x!=0 else s; return "0" if s in("-0","") else s
def line(p):
  a=Ro.from_matrix(np.array(p[3:]).reshape(3,3)).as_rotvec(); return " ".join(f(x) for x in(*p[:3],*a))
o=["-- Speed Vault 01, correction pass: still poses for review. Nothing in the game reads this.","-- Same layout as VaultPoseData. V01 to V04 are unchanged and stay there. S1, S2 and T are samples on the way.","-- sprint13 and sprint21 are frames of the approved sprint, measured in the game.","local Old=require(script.Parent.VaultPoseData)","local D={order=Old.order}","D.set={"]
for k,r in R.items():
  if k in("V01","V02","V03","V04","old_V05","old_V06"): continue
  o.append(' %s={t=%s,root={%s},"%s"},'%(k,f(r["t"]),",".join(f(x) for x in r["root"]),"|".join(line(r["parts"][n]) for n in JO)))
o.append('''}
function D.cf(k)
 if not D.set[k] then return Old.cf("new",k) end
 local o,i={},0
 for s in string.gmatch(D.set[k][1],"[^|]+") do
  i+=1 local v={} for x in string.gmatch(s,"%S+") do table.insert(v,tonumber(x)) end
  local a=Vector3.new(v[4],v[5],v[6]) local m=a.Magnitude
  o[D.order[i]]=CFrame.new(v[1],v[2],v[3])*(m>1e-4 and CFrame.fromAxisAngle(a/m,m) or CFrame.identity)
 end
 return o
end
return D''')
s="\n".join(o); open("/home/claude/v2/VaultPoseData2.lua","w").write(s); print(len(s)); print(s)
