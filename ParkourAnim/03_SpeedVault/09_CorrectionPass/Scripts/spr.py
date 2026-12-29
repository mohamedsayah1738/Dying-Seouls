import sys,json,numpy as np
sys.path.insert(0,"/home/claude/vault")
from vl import *
def eul(r): y,x,z=Ro.from_matrix(r).as_euler('YXZ',degrees=True); return -x,y,z
def lf(p):
  s=open(p).read()
  if p.endswith("json"): s=json.loads(s)[0]["text"]
  o=[]
  for l in s.split("\n"):
    q=l.split(",")
    if q[0]=="RUN":
      if o: break
      continue
    if len(q)<99: continue
    x=np.array(q[3:99],float).reshape(16,6); o.append(dict(t=float(q[0]),clip=q[1],st=q[2],P={n:(Ro.from_rotvec(x[i,3:]).as_matrix(),x[i,:3]) for i,n in enumerate(N)}))
  return o
def clocks(F,start=13.0):
  # frame number of the run clip (30 a second) from the first Run frame after the vault
  i=max(k for k,f in enumerate(F) if f["clip"]=="Vault")+1; c=start; out={i:c}
  z=[f["P"]["HumanoidRootPart"][1][2] for f in F]
  for k in range(i+1,len(F)):
    n=round((F[k]["t"]-F[k-1]["t"])*240)/240; v=min(abs(z[k]-z[k-1])/max(n,1e-3),13.5); c+=30*n*np.clip(v/13.5,.2,1.6); out[k]=c
  return out
if __name__=="__main__":
  for p in("full3.txt","full4.json"):
    F=lf(p); C=clocks(F); print(p,len(F))
    for k,c in C.items():
      if c<13+16*.0: continue
      f=F[k]; P=f["P"]; r=P["HumanoidRootPart"][1]; L=W(P,"LeftFoot"); Rr=W(P,"RightFoot"); lt=P["LowerTorso"]; ut=P["UpperTorso"]
      if k%1==0: print("t%.3f c%.1f m%.1f L low %.2f z%+.2f R low %.2f z%+.2f pelvis y%.2f z%+.2f [%.0f %.0f %.0f] chest[%.0f %.0f %.0f] LH z%+.2f RH z%+.2f"%(f["t"],c,c%16,L[:,1].min(),P["LeftFoot"][1][2]-r[2],Rr[:,1].min(),P["RightFoot"][1][2]-r[2],lt[1][1],lt[1][2]-r[2],*eul(lt[0]),*eul(ut[0]),P["LeftHand"][1][2]-r[2],P["RightHand"][1][2]-r[2]))
