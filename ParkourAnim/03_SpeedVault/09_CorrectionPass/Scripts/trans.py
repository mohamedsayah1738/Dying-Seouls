from keys import *
TR=.392 # the hand lets go here
def track(names):
  T_=[T[k] for k in names]; L=[loc(K[k]) for k in names]; H=np.array([hipmid(K[k]) for k in names]); Q={}
  for n in ORD:
    q=[q4(l[n]) for l in L]
    for i in range(1,len(q)):
      if q[i]@q[i-1]<0: q[i]=-q[i]
    Q[n]=np.array(q)
  return T_,H,Q
def limbset(v,side,part,d1,d2,flex=0,twist=0,sd=0):
  v=dict(v); q=[side+x for x in(("UpperLeg","LowerLeg","Foot") if part=="leg" else ("UpperArm","LowerArm","Hand"))]; limb(v,*q,d1,d2,None,flex,twist,sd,arm=part!="leg"); return v
def between(a,b,w): h=hipmid(K[a])*(1-w)+hipmid(K[b])*w; return fk(mix(loc(K[a]),loc(K[b]),w),h)
# two helper shapes so the legs and the hand clear on the way
S1=dict(t=.345,w=.29,hy=.0,ll=((.30,.02,-.95),(.68,-.34,-.50)),fl=-12)
S2=dict(t=.445,w=.26,hy=.05,rl=((.50,-.10,-.86),(.40,-.30,.87)),fl=-23,la=((-.62,-.28,.73),(-.25,-.92,-.30)))
S0=dict(t=.278,w=.52,ll=((.66,-.16,-.45),(.70,-.18,.66)),fl=-32)
def helpers():
  v=between("V03","V04",S0["w"]); K["S0"]=limbset(v,"Left","leg",*S0["ll"],S0["fl"]); T["S0"]=S0["t"]
  v=between("V04","V05",S1["w"]); v=fk(loc(v),hipmid(v)+A(0,S1["hy"],0)); K["S1"]=limbset(v,"Left","leg",*S1["ll"],S1["fl"]); T["S1"]=S1["t"]
  v=between("V05","V06A",S2["w"]); v=fk(loc(v),hipmid(v)+A(0,S2["hy"],0)); v=limbset(v,"Right","leg",*S2["rl"],S2["fl"]); K["S2"]=limbset(v,"Left","arm",*S2["la"],0); T["S2"]=S2["t"]
helpers()
NM=["V03","S0","V04","S1","V05","S2","V06A","V06B","V06","V06C","V06D"]; T_,H_,Q_=track(NM)
def elb(v): return np.degrees(np.arccos(np.clip(un(v["LeftLowerArm"][0]@(A(*J["LeftHand"][1])-A(*J["LeftLowerArm"][2])))@un(v["LeftUpperArm"][0]@(A(*J["LeftLowerArm"][1])-A(*J["LeftUpperArm"][2]))),-1,1)))
def holdarm(v,t): # the heel of the hand peels up as much as the arm needs to stay softly bent
  goal=np.interp(t,[.32,.405],[25,22]); a,b=0,60
  for _ in range(14):
    m=(a+b)/2
    if elb(withhand(v,peel(m,0))[0])<goal: a=m
    else: b=m
  return a
def pose(t):
  L={n:m4(hermite(T_,Q_[n],t)) for n in ORD}; v=fk(L,hermite(T_,H_,t))
  if .23<=t<=.32: v,_=withhand(v,K["V04"]["LeftHand"],(-.8,0,.6))
  elif t<.405: v,_=withhand(v,peel(holdarm(v,t),PEEL[1]*max(0,t-TR)/(.405-TR)))
  if .405<=t<.445:
    w=(t-.405)/.04; w=w*w*(3-2*w); a,b=K["V05"]["LeftHand"],K["S2"]["LeftHand"]; e=(t-.405)/.04; v,_=withhand(v,(sl(a[0],b[0],e),a[1]*(1-e)+b[1]*e+A(0,.30*e*(1-e),0)),pole=(-.9,.35,.4))
  if .59<=t<=T["V06C"]: 
    p=10*np.clip((.61-t)/.02,0,1); plantfoot(v,"Left",FX,FZ,p,FY)
  return v
PARTS={"Heel":("RightFoot",lambda m:m[:,2]>np.quantile(m[:,2],.6)),"Toe":("RightFoot",lambda m:m[:,2]<np.quantile(m[:,2],.4)),"Shin":("RightLowerLeg",lambda m:m[:,1]<.2),"Knee":("RightLowerLeg",lambda m:m[:,1]>=.2),"Thigh":("RightUpperLeg",lambda m:m[:,1]>-9)}
def clr(v):
  o={}
  for s in("Right","Left"):
    for n,(p,f) in PARTS.items():
      p=p.replace("Right",s); m=mesh[p]; o[s[0]+" "+n]=-inwall((m@v[p][0].T+v[p][1])[f(m)]).max()
  o["Hips"]=-inwall(pt(v,"LowerTorso")).max(); o["L Hand"]=-inwall(pt(v,"LeftHand")).max(); o["Chest"]=-inwall(pt(v,"UpperTorso")).max(); o["L Forearm"]=-inwall(pt(v,"LeftLowerArm")).max(); return o
# the test above is a box distance: inside < 0
if __name__=="__main__":
  import cv2
  for k in["V04","S1","V05","S2"]+NEW[1:]: print(stat(k))
  ts=np.arange(.32,.735,1/120); R=[clr(pose(t)) for t in ts]; ks=list(R[0])
  E=lambda v:np.degrees(np.arccos(np.clip(un(v["LeftLowerArm"][0]@(A(*J["LeftHand"][1])-A(*J["LeftLowerArm"][2])))@un(v["LeftUpperArm"][0]@(A(*J["LeftLowerArm"][1])-A(*J["LeftUpperArm"][2]))),-1,1)))
  print("peel",[(round(float(t),3),round(holdarm(fk({n:m4(hermite(T_,Q_[n],t)) for n in ORD},hermite(T_,H_,t)),t))) for t in np.arange(.325,.405,.0125)])
  print("elbow, wrist",[(round(t,3),int(E(pose(t))),int(wr(pose(t),"Left")[0])) for t in np.arange(.23,.47,.0167)])
  print("smallest gap to the barrier V04 to V06D"); [print("  %-10s %.2f at %.3f"%(k,min(r[k] for r in R),ts[int(np.argmin([r[k] for r in R]))])) for k in ks]
  print(" t  "+" ".join("%8s"%k[:8] for k in ks)); [print("%.3f "%t+" ".join("%8.2f"%min(r[k],9) for k in ks)+"  hip %.2f knees %s"%(hipmid(pose(t))[1],stat.__name__ and "")) for t,r in list(zip(ts,R))[::2]]
  lf=[pt(pose(t),"LeftFoot")[:,1].min() for t in ts]; rf=[pt(pose(t),"RightFoot")[:,1].min() for t in ts]; print("floor L",np.round(lf[::3],2)); print("floor R",np.round(rf[::3],2))
  rows=[]
  for i in range(0,18):
    t=.32+i*(.73-.32)/17; ims=[view(pose(t),x,200,200) for x in("side","rear")]; cv2.putText(ims[0],"%.3f"%t,(4,16),0,.5,(0,0,200),1); rows.append(np.vstack(ims))
  cv2.imwrite("t.jpg",np.vstack([np.hstack(rows[:9]),np.hstack(rows[9:])]))
