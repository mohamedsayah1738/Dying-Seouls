# Safety Vault 02, still poses. Lane: x right, y up, z back, barrier front z=0, back -1.4, top 3. He goes toward -z
import sys; sys.path[:0]=["/home/claude/lv","/home/claude/vault"]
import lvp,vp,copy
from lvp import *
from var import mirror
HAND=(-1.22,-.62)   # palm on the top
FOOT=(.70,-.60)     # right ankle over the top. sole runs from about -.12 to -1.30
S={}
RF=lambda **k:dict(dict(foot=FOOT,up=3.004,pitch=0,yaw=12,pole=(.35,.75,-.55)),**k)
S["SV-02"]=dict(hip=1.62,x=-.04,z=2.12,hips=dict(lean=12,yaw=-6,roll=3),chest=dict(lean=24,yaw=-14,roll=4),head=dict(lean=12,yaw=0,roll=1),
 ll=dict(foot=(-.38,2.50),pitch=0,yaw=3,pole=(-.10,.1,-1)),rl=dict(d1=(.12,-.86,-.46),d2=(.04,-.25,.96),flex=-30),
 la=dict(d1=(-.35,-.85,-.25),d2=(-.10,.10,-.99),flex=0),ra=dict(d1=(.42,-.88,-.10),d2=(.30,-.45,-.85),flex=5))
S["SV-03A"]=dict(hip=2.26,x=.02,z=1.42,hips=dict(lean=14,yaw=-10,roll=6),chest=dict(lean=34,yaw=-20,roll=9),head=dict(lean=20,yaw=-2,roll=4),
 ll=dict(foot=(-.36,2.12),pitch=56,yaw=4,pole=(-.08,0,-1)),rl=dict(d1=(.36,.10,-.93),d2=(.20,-.86,.46),flex=0),
 la=dict(plant=.0,yaw=8,pole=(-1,1.2,0)),ra=dict(d1=(.62,-.42,-.55),d2=(.42,-.10,-.90),flex=5))
S["SV-03B"]=dict(hip=3.10,x=.05,z=.98,hips=dict(lean=22,yaw=-10,roll=8),chest=dict(lean=52,yaw=-16,roll=16),head=dict(lean=26,yaw=-2,roll=4),
 ll=dict(d1=(.02,-.96,.26),d2=(.02,-.80,.60),flex=-34),rl=dict(d1=(.38,.45,-.80),d2=(.15,-.55,.82),flex=-10),
 la=dict(plant=.0,yaw=8,pole=(-1,.6,.3)),ra=dict(d1=(.72,-.05,-.62),d2=(.42,.22,-.88),flex=5))
S["SV-04"]=dict(hip=3.85,x=.02,z=.36,hips=dict(lean=26,yaw=-6,roll=4),chest=dict(lean=66,yaw=-12,roll=20),head=dict(lean=28,yaw=0,roll=3),
 rl=RF(),ll=dict(d1=(-.04,-.88,.42),d2=(.02,-.42,.90),flex=-30),
 la=dict(plant=.0,yaw=8,pole=(-1,.4,.4)),ra=dict(d1=(.80,.10,-.55),d2=(.46,.30,-.84),flex=5))
S["SV-05"]=dict(hip=4.02,x=.00,z=-.18,hips=dict(lean=10,yaw=8,roll=2),chest=dict(lean=62,yaw=-8,roll=22),head=dict(lean=26,yaw=0,roll=3),
 rl=RF(),ll=dict(d1=(.05,.18,-.98),d2=(.04,-.96,-.10),flex=5),
 la=dict(plant=.0,yaw=8,pole=(-1,.2,.5)),ra=dict(d1=(.86,.12,-.42),d2=(.58,.36,-.72),flex=5))
S["SV-06A"]=dict(hip=3.75,x=-.05,z=-.90,hips=dict(lean=4,yaw=14,roll=4),chest=dict(lean=40,yaw=6,roll=26),head=dict(lean=24,yaw=0,roll=4),
 rl=RF(pitch=34),ll=dict(d1=(.02,-.42,-.90),d2=(.03,-.88,-.46),flex=8),
 la=dict(plant=.0,yaw=8,pole=(-1,.1,.5)),ra=dict(d1=(.86,.05,-.36),d2=(.62,.24,-.74),flex=5))
S["SV-06B"]=dict(hip=3.30,x=-.05,z=-1.70,hips=dict(lean=6,yaw=10,roll=7),chest=dict(lean=22,yaw=16,roll=26),head=dict(lean=20,yaw=0,roll=4),
 ll=dict(d1=(-.02,-.86,-.50),d2=(0,-.96,-.28),flex=8),rl=dict(d1=(.30,-.35,-.88),d2=(.16,-.50,.85),flex=-20),
 la=dict(plant=.0,yaw=8,pole=(-1,0,.2)),ra=dict(d1=(.78,-.50,-.20),d2=(.50,-.40,-.76),flex=5))
S["SV-07"]=dict(hip=1.68,x=.0,z=-2.66,hips=dict(lean=12,yaw=4,roll=3),chest=dict(lean=24,yaw=-4,roll=4),head=dict(lean=16,yaw=0,roll=2),
 ll=dict(foot=(-.38,-3.02),pitch=0,yaw=3,pole=(-.08,.1,-1)),rl=dict(d1=(.10,-.86,-.50),d2=(.03,-.22,.97),flex=-30),
 la=dict(d1=(-.46,-.72,.52),d2=(-.20,-.62,.76),flex=12),ra=dict(d1=(.50,-.84,-.22),d2=(.26,-.62,-.74),flex=5))
ORD=["SV-01","SV-02","SV-03A","SV-03B","SV-04","SV-05","SV-06A","SV-06B","SV-07","SV-08"]
import json,os
def load_():
  for k in S:
    f="/home/claude/sv2/sol_%s.json"%k
    if os.path.exists(f): S[k]=json.load(open(f))
def build():
  if not os.environ.get("RAW"): load_()
  V={"SV-01":(walk("-.050"),{})}
  for k in S: V[k]=make(S[k])
  w=mirror(walk("-.217")); lt=pt(w,"LeftFoot"); g=lt[:,1].min(); t=lt[lt[:,1]<g+.03][:,2].min(); f=pt(V["SV-07"][0],"LeftFoot"); t2=f[f[:,1]<.03][:,2].min()
  V["SV-08"]=({n:(r,p+A(0,0,t2-t)) for n,(r,p) in w.items()},{})
  return {k:V[k] for k in ORD}
def gap(a,b): # smallest distance between two sets of points
  from scipy.spatial import cKDTree
  return float(cKDTree(a).query(b)[0].min())
def dense(v,n): return ras.V0[n]@v[n][0].T+v[n][1]
def patch(w,y,t=.03): q=w[w[:,1]<y+t]; return "z %.2f..%.2f x %.2f..%.2f"%(q[:,2].min(),q[:,2].max(),q[:,0].min(),q[:,0].max()) if len(q) else "-"
def rep(k,v,i):
  h=hipmid(v); print("%-7s hip %.2f z %.2f"%(k,h[1],h[2]),i)
  s=[]
  for n in COL:
    w=pt(v,n); d=-inwall(w).max(); g=w[:,1].min()
    if d<.3: s.append("%s %+.3f"%(n,d))
    if "Foot" in n and g<.12: s.append("%s floor %+.3f %s"%(n,g,patch(w,g)))
    if "Foot" in n and abs(g-3)<.12 and k in("SV-04","SV-05","SV-06A","SV-06B") : s.append("%s TOP %+.3f %s"%(n,g-3,patch(w,g)))
  print("    ",", ".join(s)); print("     self",hits(v,-.05)[:6],"wrist L %.0f/%.0f"%wr(v,"Left"))
  print("     gaps shin-forearm %.2f shin-hand %.2f shoe-hand %.2f shoe-Rfoot %.2f shoe-Rshin %.2f shoe-Rthigh %.2f knee-forearm %.2f"%tuple(gap(dense(v,a),dense(v,b)) for a,b in(("LeftLowerLeg","LeftLowerArm"),("LeftLowerLeg","LeftHand"),("LeftFoot","LeftHand"),("LeftFoot","RightFoot"),("LeftFoot","RightLowerLeg"),("LeftFoot","RightUpperLeg"),("LeftUpperLeg","LeftLowerArm"))))
if __name__=="__main__":
  V=build()
  for k,(v,i) in V.items(): rep(k,v,i)
  rows=[np.hstack([cv2.putText(view(v,w,250,250),k,(6,20),0,.6,(0,0,200),2) for k,(v,i) in V.items()]) for w in("side","left","rear","front","top")]
  cv2.imwrite("sv.jpg",np.vstack(rows))
