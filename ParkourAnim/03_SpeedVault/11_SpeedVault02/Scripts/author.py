import sys,os; sys.path[:0]=["/home/claude/vault","/home/claude/v2"]
os.chdir("/home/claude/v2")
from trans import *
import trans
os.chdir("/home/claude/v4")
# ---- right foot take-off. Same body path and hand, the legs start the other way round and meet the approved V04
PR={}
PR["V01R"]=dict(copy.deepcopy(P["V01"]),x=.06,hips=dict(lean=12,yaw=5,roll=3),chest=dict(lean=28,yaw=-8,roll=8),
 rl=dict(foot=(.30,2.68),pitch=0,yaw=4,pole=(.12,.1,-1)),ll=dict(d1=(-.10,-.93,-.28),d2=(-.02,.02,1),flex=-35),
 la=dict(d1=(-.46,-.80,-.36),d2=(-.06,-.45,-.90),flex=0),ra=dict(d1=(.50,-.74,.42),d2=(.18,-.80,-.52),flex=0))
PR["V02R"]=dict(copy.deepcopy(P["V02"]),x=.24,hips=dict(lean=8,yaw=2,roll=16),chest=dict(lean=28,yaw=-20,roll=20),
 rl=dict(foot=(.40,2.02),pitch=52,yaw=6,pole=(.15,0,-1)),ll=dict(d1=(.06,-.20,-.95),d2=(.12,-.96,.12),flex=-12),
 ra=dict(d1=(.88,-.22,.30),d2=(.72,.28,-.45),flex=0))
PR["V03R"]=dict(copy.deepcopy(P["V03"]),hips=dict(lean=4,yaw=-6,roll=38),
 ll=dict(d1=(.40,.16,-.90),d2=(.86,-.16,.42),flex=-22),rl=dict(d1=(.88,-.38,.05),d2=(.55,-.10,.83),flex=-30))
for k in PR: K[k]=make(PR[k])[0]; T[k]=P[k[:3]]["t"]
# ---- helpers between the keys, so the shoes and the thigh keep .15 to the barrier
def lift(v,dy): return fk(loc(v),hipmid(v)+A(0,dy,0))
def helpers3():
  v=lift(between("V03","V04",.52),HL[0]); K["S0"]=limbset(v,"Left","leg",(.68,-.02,-.55),(.72,-.02,.64),-32); T["S0"]=.278
  v=lift(between("V03R","V04",.52),HL[1]); v=limbset(v,"Right","leg",(.90,.02,-.40),(.72,-.10,.68),-30); K["S0R"]=limbset(v,"Left","leg",(.46,.06,-.88),(.86,-.10,.40),-20); T["S0R"]=.278
  v=lift(between("V02","V03",.5),.10); K["Q0"]=limbset(v,"Right","leg",(.54,.26,-.80),(.68,-.16,.72),-14); T["Q0"]=.185
  v=lift(between("V02R","V03R",.5),.12); K["Q0R"]=limbset(v,"Left","leg",(.34,.34,-.88),(.64,-.24,.73),-10); T["Q0R"]=.185
HL=(.05,.05)
trans.S1['hy']=.04; trans.S2['hy']=.12; trans.helpers(); helpers3()
def midair():
  # the long way down: he sits up a little, the front leg reaches out, the back leg comes through
  v=between("S2","V06A",.46); L=loc(v); w=ab(dict(lean=24,yaw=8,roll=19)); p=ab(dict(lean=5,yaw=5,roll=22)); hd=ab(dict(lean=20,yaw=0,roll=8))
  L["LowerTorso"]=p; L["UpperTorso"]=p.T@w; L["Head"]=w.T@hd; v=fk(L,hipmid(v)+A(0,.05,0))
  v=limbset(v,"Left","leg",(-.10,-.52,-.85),(.02,-.90,-.44),-6); v=limbset(v,"Right","leg",(.46,-.42,-.78),(.30,-.70,.65),-26)
  v=limbset(v,"Right","arm",(.86,-.34,-.38),(.55,-.35,-.76),0); K["M1"]=limbset(v,"Left","arm",(-.80,-.40,.45),(-.55,-.80,.20),0); T["M1"]=.505
midair()
NL=["V01","V02","Q0","V03","S0","V04","S1","V05","S2","M1","V06A","V06B","V06","V06C","V06D"]; NR=["V01R","V02R","Q0R","V03R","S0R"]+NL[5:]
TK={"L":track(NL),"R":track(NR)}
trans.T_,trans.H_,trans.Q_=TK["L"]
HANDK={"V02":K["V02"]["LeftHand"],"V03":K["V03"]["LeftHand"]}
def pose3(t,side="L"):
  T_,H,Q=TK[side]; L={n:m4(hermite(T_,Q[n],t)) for n in ORD}; v=fk(L,hermite(T_,H,t))
  if .13<=t<.23: # the palm settles from the first touch to the full hold
    a,b=HANDK["V02"],HANDK["V03"]; w=min(1,(t-.13)/.075); w=w*w*(3-2*w); r=sl(a[0],b[0],w); m=mesh["LeftHand"]@r.T; ca=lambda q:(mesh["LeftHand"]@q[0].T+q[1]); 
    p=a[1]*(1-w)+b[1]*w; p=p+A(0,TOP-(m+p)[:,1].min(),0); q=sm(.195,.232,t); v,_=withhand(v,(r,p),tuple(A(-.8,.85,.1)*(1-q)+A(-.75,-.1,.65)*q))
  elif .23<=t<=.32: v,_=withhand(v,K["V04"]["LeftHand"],(-.8,0,.6))
  elif .32<t<.405: v,_=withhand(v,peel(holdarm(v,t),PEEL[1]*max(0,t-TR)/(.405-TR)))
  elif .405<=t<.445:
    e=(t-.405)/.04; a,b=K["V05"]["LeftHand"],K["S2"]["LeftHand"]; v,_=withhand(v,(sl(a[0],b[0],e),a[1]*(1-e)+b[1]*e+A(0,.30*e*(1-e),0)),pole=(-.9,.35,.4))
  if .59<=t<=T["V06C"]: plantfoot(v,"Left",FX,FZ,10*np.clip((.61-t)/.02,0,1),FY)
  return v
def full(v):
  o={}
  for n in ORD:
    d=-inwall(pt(v,n)).max(); o[n]=d
  return o
if __name__=="__main__":
  import cv2
  for sd in "LR":
    ts=np.arange(.13,.60,1/240); R_=[full(pose3(t,sd)) for t in ts]
    print(sd,{n:(round(min(r[n] for r in R_),2),round(float(ts[int(np.argmin([r[n] for r in R_]))]),3)) for n in R_[0] if min(r[n] for r in R_)<.35})
  rows=[]
  for sd in "LR":
    for V_ in("side","rear"):
      ims=[]
      for t in np.linspace(.02,.40,11):
        im=view(pose3(t,sd),V_,170,170); cv2.putText(im,"%.3f"%t,(4,14),0,.45,(0,0,200),1); ims.append(im)
      rows.append(np.hstack(ims))
  cv2.imwrite("b.jpg",np.vstack(rows))
