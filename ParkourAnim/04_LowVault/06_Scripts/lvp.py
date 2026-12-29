# Low vault 01, still poses. Lane space as before: x right, y up, z back, barrier front z=0, back -1.4, top 3
import sys; sys.path.insert(0,"/home/claude/vault")
import vp
from vp import *
from anim import fkj,Ro
import cv2
vp.HX,vp.HZ=-1.22,-.62
NM=["HumanoidRootPart","Head","UpperTorso","LowerTorso","LeftUpperArm","LeftLowerArm","LeftHand","RightUpperArm","RightLowerArm","RightHand","LeftUpperLeg","LeftLowerLeg","LeftFoot","RightUpperLeg","RightLowerLeg","RightFoot"]
WALK={ # two frames of the walk, copied from the Studio log (t = seconds before the press)
"-.050":"-0.00 2.97 3.30 0.00 0.00 0.00;-0.01 4.39 3.06 -0.05 0.01 -0.00;-0.02 2.92 3.14 -0.12 0.10 -0.01;-0.01 2.10 3.24 -0.03 -0.10 -0.01;-1.31 3.27 3.40 -0.48 -0.02 -0.04;-1.39 2.62 3.66 -0.30 -0.16 0.24;-1.34 2.14 3.81 -0.29 -0.08 0.19;1.26 3.17 2.95 0.22 0.04 -0.03;1.29 2.53 2.67 0.58 0.29 -0.23;1.19 2.11 2.41 0.56 0.20 -0.21;-0.44 1.49 2.97 0.63 0.00 0.03;-0.41 0.73 2.70 0.14 0.00 0.05;-0.38 0.24 2.53 0.03 0.00 0.00;0.41 1.41 3.48 -0.38 0.00 -0.01;0.39 0.85 4.03 -1.07 0.00 -0.04;0.38 0.56 4.38 -0.60 0.00 0.00",
"-.217":"0.00 2.97 4.10 0.00 0.00 0.00;-0.01 4.45 3.92 -0.04 0.01 0.01;0.02 2.97 3.96 -0.09 0.06 0.03;0.05 2.15 4.04 -0.03 -0.08 0.02;-1.30 3.25 4.16 -0.35 -0.02 -0.03;-1.37 2.57 4.31 -0.10 -0.17 0.23;-1.31 2.07 4.36 -0.06 -0.09 0.19;1.28 3.26 3.88 0.09 0.05 -0.02;1.32 2.59 3.71 0.38 0.28 -0.24;1.23 2.12 3.53 0.33 0.20 -0.21;-0.38 1.53 3.77 0.65 0.00 -0.01;-0.38 0.78 3.49 0.16 0.00 0.01;-0.38 0.29 3.31 0.03 0.00 -0.00;0.46 1.46 4.18 -0.18 0.00 -0.06;0.41 0.71 4.51 -0.57 0.00 -0.07;0.38 0.29 4.69 -0.10 0.00 -0.00"}
def walk(k,dz=0):
  q={n:np.array(x.split(),float) for n,x in zip(NM,WALK[k].split(";"))}; v={}
  r=Ro.from_rotvec(q["LowerTorso"][3:]).as_matrix(); v["LowerTorso"]=(r,q["LowerTorso"][:3]+A(0,0,dz))
  for n in ("UpperTorso","Head")+tuple(s+m for s in("Left","Right") for m in("UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot")):
    R_=Ro.from_rotvec(q[n][3:]).as_matrix(); a=v[J[n][0]]; v[n]=(R_,a[0]@A(*J[n][1])+a[1]-R_@A(*J[n][2]))
  # soles on the floor again after rounding
  lo=min(pt(v,"LeftFoot")[:,1].min(),pt(v,"RightFoot")[:,1].min()); return {n:(a,b-A(0,lo-.002,0)) for n,(a,b) in v.items()}
L={}
L["LV-02"]=dict(hip=1.70,x=-.02,z=2.25,hips=dict(lean=8,yaw=-7,roll=2),chest=dict(lean=15,yaw=-14,roll=3),head=dict(lean=11,yaw=0,roll=1),
 ll=dict(foot=(-.38,2.53),pitch=0,yaw=3,pole=(-.08,.1,-1)),rl=dict(d1=(.10,-.88,-.46),d2=(.02,-.28,.96),flex=-30),
 la=dict(d1=(-.34,-.90,-.18),d2=(-.05,-.62,-.78),flex=0),ra=dict(d1=(.30,-.93,.24),d2=(.14,-.94,-.30),flex=5))
L["LV-03"]=dict(hip=1.88,x=.03,z=1.72,hips=dict(lean=8,yaw=-10,roll=5),chest=dict(lean=24,yaw=-22,roll=9),head=dict(lean=17,yaw=-2,roll=3),
 ll=dict(foot=(-.36,2.40),pitch=26,yaw=4,pole=(-.08,0,-1)),rl=dict(d1=(.16,-.50,-.85),d2=(.05,-.90,.42),flex=-12),
 la=dict(plant=.16,yaw=8,rock=(0,0,16),pole=(-1,.3,.2)),ra=dict(d1=(.36,-.90,.28),d2=(.20,-.86,-.46),flex=5))
L["LV-04"]=dict(hip=2.22,x=.08,z=1.34,hips=dict(lean=6,yaw=-10,roll=8),chest=dict(lean=27,yaw=-20,roll=12),head=dict(lean=21,yaw=-2,roll=5),
 ll=dict(foot=(-.33,2.16),pitch=58,yaw=5,pole=(-.08,0,-1)),rl=dict(d1=(.24,.12,-.96),d2=(.12,-.88,.46),flex=0),
 la=dict(plant=.0,yaw=8,pole=(-1,1.2,.2)),ra=dict(d1=(.48,-.82,.36),d2=(.36,-.74,-.56),flex=5))
L["LV-05A"]=dict(hip=3.58,x=.16,z=.55,hips=dict(lean=4,yaw=-8,roll=15),chest=dict(lean=35,yaw=-14,roll=18),head=dict(lean=24,yaw=-2,roll=7),
 ll=dict(d1=(.10,-.90,.22),d2=(.12,-.52,.85),flex=-32),rl=dict(d1=(.34,.34,-.88),d2=(.22,-.34,-.91),flex=8),
 la=dict(plant=.0,yaw=8,pole=(-.9,.25,.5)),ra=dict(d1=(.72,-.62,.22),d2=(.52,-.30,-.80),flex=5))
L["LV-05B"]=dict(hip=3.72,x=.10,z=-.55,hips=dict(lean=2,yaw=-2,roll=18),chest=dict(lean=36,yaw=-6,roll=24),head=dict(lean=24,yaw=0,roll=9),
 ll=dict(d1=(.28,.32,-.93),d2=(.30,-.14,.9),flex=-25),rl=dict(d1=(.58,-.02,-.86),d2=(.12,-.58,-.80),flex=8),
 la=dict(plant=.0,yaw=8,pole=(-.85,.1,.5)),ra=dict(d1=(.76,-.58,-.02),d2=(.50,-.28,-.82),flex=5))
L["LV-06"]=dict(hip=2.72,x=.12,z=-1.98,hips=dict(lean=8,yaw=5,roll=9),chest=dict(lean=28,yaw=6,roll=10),head=dict(lean=20,yaw=0,roll=4),
 ll=dict(d1=(.10,-.22,-.97),d2=(.14,-.70,.70),flex=-20),rl=dict(d1=(.08,-.86,-.50),d2=(.02,-.97,-.22),flex=8),
 la=dict(d1=(-.52,-.52,.68),d2=(-.24,-.24,.94),flex=22),ra=dict(d1=(.48,-.82,-.24),d2=(.24,-.62,-.75),flex=5))
L["LV-07A"]=dict(hip=1.70,x=.06,z=-2.72,hips=dict(lean=8,yaw=5,roll=2),chest=dict(lean=17,yaw=8,roll=3),head=dict(lean=11,yaw=0,roll=1),
 rl=dict(foot=(.38,-3.02),pitch=0,yaw=3,pole=(.08,.1,-1)),ll=dict(d1=(-.08,-.92,-.34),d2=(0,-.17,.98),flex=-30),
 la=dict(d1=(-.36,-.90,.14),d2=(-.10,-.92,-.38),flex=5),ra=dict(d1=(.34,-.93,.16),d2=(.16,-.92,-.36),flex=5))
ORDER_=["LV-01","LV-02","LV-03","LV-04","LV-05A","LV-05B","LV-06","LV-07A","LV-07B"]
def build():
  V={"LV-01":(walk("-.050"),{})}
  for k in L: V[k]=make(L[k])
  V["LV-07B"]=(walk("-.217",-7.83),{}); return {k:V[k] for k in ORDER_}
def hipmid(v): r,p=v["LowerTorso"]; return p+r@A(0,-.2785,.048)
def report(k,v,i):
  h=hipmid(v); print("%s hip %.2f z %.2f | %s"%(k,h[1],h[2]," ".join("%s:%s"%(a,b) for a,b in i.items())))
  s=[]
  for n in COL:
    w=pt(v,n); d=-inwall(w).max(); g=w[:,1].min()
    if d<.4: s.append("%s wall %+.2f"%(n,d))
    if g<.12 and "Foot" in n: 
      q=w[w[:,1]<g+.03]; s.append("%s floor %+.3f patch z %.2f..%.2f"%(n,g,q[:,2].min(),q[:,2].max()))
  print("   "+", ".join(s)); hh=hits(v,-.06); print("   self",[x for x in hh][:5]," wrists L %.0f/%.0f R %.0f/%.0f"%(*wr(v,"Left"),*wr(v,"Right")))
if __name__=="__main__":
  V=build(); rows=[]
  for k,(v,i) in V.items(): report(k,v,i)
  for w in("side","left","rear","front"): rows.append(np.hstack([cv2.putText(view(v,w,260,260),k,(6,20),0,.6,(0,0,200),2) for k,(v,i) in V.items()]))
  cv2.imwrite("lvp.jpg",np.vstack(rows))
