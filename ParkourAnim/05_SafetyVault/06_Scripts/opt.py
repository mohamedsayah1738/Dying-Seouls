import os; os.environ["RAW"]="1"
from svp import *
import time,json,sys
from scipy.optimize import minimize
def getp(p,path):
  for a in path[:-1]: p=p[a]
  return p[path[-1]]
def setp(p,path,x):
  for a in path[:-1]: p=p[a]
  if isinstance(p,tuple): raise 0
  p[path[-1]]=x
def lst(p):
  for l in("ll","rl","la","ra"):
    for d in("d1","d2","pole","rock"):
      if d in p[l]: p[l][d]=list(p[l][d])
  return p
from scipy.spatial import cKDTree
def cost(k,p,p0,VAR,full=False):
  try: v,i=make(copy.deepcopy(p))
  except Exception: return 1e3
  c=0; T={}
  def add(n,x):
    nonlocal c
    if x>0: c+=x; T[n]=round(x,3)
  C=CFG[k]
  for a,(b,r) in i.items():
    if r>.001: add("reach "+a,40*r)
    lo,hi=C.get("bend",{}).get(a,(8,118)); add("bend "+a,.02*max(0,lo-b)+.02*max(0,b-hi))
  for n in COL:
    w=pt(v,n); d=-inwall(w).max(); need=C.get("clear",{}).get(n,.10)
    if need is not None: add("wall "+n,6*max(0,need-d))
    g=w[:,1].min(); 
    if n in C.get("floor",()): add("floor "+n,6*max(0,.04-g))
  for a,b,need in C.get("gaps",[]): add("gap %s %s"%(a,b),5*max(0,need-gap(dense(v,a),dense(v,b))))
  for d,a,b in hits(v,-.05): add("self %s %s"%(a,b),max(0,-d-SELF)*SW_)
  wb=wr(v,"Left")[0]
  if "plant" in p["la"] and p["la"]["plant"]==0: add("wrist",.03*max(0,wb-C.get("wrist",72)))
  if "rock" in p["la"]: add("rock",.05*max(0,p["la"]["rock"][2]-C.get("rock",35))+.05*max(0,-p["la"]["rock"][2]))
  if "extra" in C: add("extra",C["extra"](v))
  sc={"hip":.5,"z":.5,"x":.4}
  for q in VAR:
    x,y=getp(p,q),getp(p0,q); s=sc.get(q[-1],30 if q[-1] in("lean","yaw","roll") or q[-2:]==("rock",2) else .8); c+=.12*((x-y)/s)**2
  return (c,T,v,i) if full else c
LA="LeftArm"; hand={"LeftHand":-.005,"LeftLowerArm":.04}; foot={"RightFoot":.0}
G=[("LeftFoot","LeftHand",.12),("LeftFoot","RightFoot",.12),("LeftLowerLeg","LeftHand",.12),("LeftLowerLeg","LeftLowerArm",.12),("LeftFoot","RightLowerLeg",.12),("LeftUpperLeg","LeftLowerArm",.10),("LeftFoot","RightUpperLeg",.1),("LeftLowerLeg","RightLowerLeg",.08)]
fy=lambda n,y:lambda v:3*max(0,abs(pt(v,n)[:,1].min()-y)-.15)
CFG={"SV-02":dict(clear={"LeftHand":.15},floor=("RightFoot",)),
"SV-03A":dict(clear=hand,floor=("RightFoot",),bend={LA:(40,105)}),
"SV-03B":dict(clear={**hand,"RightFoot":.08},bend={LA:(15,95)}),
"SV-04":dict(clear={**hand,**foot},bend={LA:(12,60),"RightLeg":(60,110)}),
"SV-05":dict(clear={**hand,**foot},gaps=G,bend={LA:(12,50),"RightLeg":(60,112),"LeftLeg":(60,125)}),
"SV-06A":dict(clear={**hand,**foot},gaps=G,bend={LA:(8,45),"RightLeg":(30,115)}),
"SV-06B":dict(wrist=70,clear={**hand,"LeftUpperLeg":.06,"LowerTorso":.06},bend={LA:(4,40)},extra=fy("LeftFoot",1.0)),
"SV-07":dict(clear={},floor=("RightFoot",))}
def solve(k,p0,extra=(),it=900):
  p0=lst(copy.deepcopy(p0)); VAR=[("hip",),("z",),("x",)]+[(a,b) for a in("hips","chest") for b in("lean","yaw","roll")]+[("la","pole",j) for j in range(3) if "plant" in p0["la"]]+[tuple(q) for q in extra]
  for l in("ll","rl","la","ra"):
    for d in("d1","d2"):
      if d in p0[l]: VAR+=[(l,d,j) for j in range(3)]
  sc=np.array([{"hip":.25,"z":.25,"x":.12}.get(q[-1],10 if q[-1] in("lean","yaw","roll","pitch") or q[-2:]==("rock",2) else .25) for q in VAR]); x0=np.array([getp(p0,q) for q in VAR],float)
  def f(u):
    p=copy.deepcopy(p0)
    for q,x in zip(VAR,x0+u*sc): setp(p,q,float(x))
    return p
  F=lambda u:cost(k,f(u),p0,VAR); rng=np.random.default_rng(3); u=np.zeros(len(VAR)); best=F(u); s=.5; t=time.time()
  for n in range(it):
    m=rng.random(len(u))<.3; w=u+rng.normal(size=len(u))*s*m; q=F(w)
    if q<best: best,u=q,w; s=min(s*1.25,1)
    else: s=max(s*.985,.03)
    if time.time()-t>LIM: break
  p=f(u); return p,cost(k,p,p0,VAR,True)
SELF,SW_=.14,6
LIM=float(sys.argv[2]) if len(sys.argv)>2 else 60
if __name__=="__main__":
  k=sys.argv[1]; ex=[("la","rock",2)] if k in("SV-06A","SV-06B") else [("ll","pitch")] if k=="SV-03A" else []
  f="sol_%s.json"%k; p,(c,T,v,i)=solve(k,json.load(open(f)) if os.path.exists(f) else S[k],ex,20000); json.dump(p,open("sol_%s.json"%k,"w")); print(k,"cost %.3f"%c,T,i,"hip %.2f z %.2f"%tuple(hipmid(v)[1:]))
