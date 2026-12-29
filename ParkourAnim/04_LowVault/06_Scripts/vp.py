# Speed Vault 01 poses. Lane space: x right, y up from the floor, z back (barrier front z=0, back z=-1.4, top 3)
import numpy as np,sys,os,json
sys.path.insert(0,"/home/claude/dbg"); _c=os.getcwd(); os.chdir("/home/claude/dbg")
from anim import *
import ras
os.chdir(_c)
TOP,DEEP,DUR,Z0,Z1=3.0,1.4,.62,2.95,-3.51
def root(t):
  p=np.clip(t/DUR,0,1); return A(0,2.974+4*2.66*p*(1-p),Z0+(Z1-Z0)*p)
HX=-1.36; HZ=-.66 # palm centre on the top
NL=un(A(.785,-.585,.105)) # the side the real hand mesh rests on (palm bulge and curled fingertips together)
def flat(yaw=8):
  f=A(0,-1,0); f=un(f-NL*(f@NL)); s=np.cross(NL,f); Lc=np.stack([NL,f,s],1); n=A(0,-1,0); g=A(-np.sin(np.radians(yaw)),0,-np.cos(np.radians(yaw))); return np.stack([n,g,np.cross(n,g)],1)@Lc.T
def limb(v,U,L,F,d1,d2,fr=None,flex=0,twist=0,side=0,arm=False):
  par=v[J[U][0]]; top=par[0]@A(*J[U][1])+par[1]; a=np.linalg.norm(A(*J[L][1])-A(*J[U][2])); b=np.linalg.norm(A(*J[F][1])-A(*J[L][2]))
  mid=top+a*un(A(*d1)); tg=mid+b*un(A(*d2)); return ik(v,U,L,F,tg,mid-top,fr,flex,twist,side,arm)
def ik(v,U,L,F,tg,pole,fr=None,flex=0,twist=0,side=0,arm=False):
  par=v[J[U][0]]; top=par[0]@A(*J[U][1])+par[1]; stop,v[U],v[L],b=reach(top,U,L,F,tg,pole,arm)
  H=v[L][0]@R(flex,twist,side) if fr is None else fr; v[F]=(H,stop-H@A(*J[F][2])); return round(float(b)),round(float(np.linalg.norm(tg-stop)),3)
def make(p):
  if "elbow" in p: # hip height that gives this elbow bend with the palm on the top
    q=dict(p); e=q.pop("elbow"); lo,hi=p["hip"]-.9,p["hip"]+1.2
    for _ in range(24):
      m=(lo+hi)/2; q["hip"]=m; b,g=make(q)[1]["LeftArm"]
      if b>e and g<.002: lo=m
      else: hi=m
    q["hip"]=lo; p["hip_solved"]=round(lo,3); return make(q)
  v={}; info={}; hr=ab(p["hips"]); hj=A(p.get("x",0),p["hip"],p["z"]) # hip = middle between the hip joints
  v["LowerTorso"]=(hr,hj-hr@A(0,-.2785,.048))
  def hang(n,r): q=v[J[n][0]]; v[n]=(r,q[0]@A(*J[n][1])+q[1]-r@A(*J[n][2]))
  hang("UpperTorso",ab(p["chest"])); hang("Head",ab(p["head"]))
  for s,k in(("Left",-1),("Right",1)):
    l=p["ll" if k<0 else "rl"]; n=[s+"UpperLeg",s+"LowerLeg",s+"Foot"]
    if "foot" in l: # planted: x, z of the ankle, sole pitch, height fixed by the mesh
      fr=R(0,-k*l.get("yaw",5),0)@R(-l.get("pitch",0),0,0); an=(fr@A(*J[n[2]][2]))[1]; lo=(mesh[n[2]]@fr.T)[:,1].min(); info[s+"Leg"]=ik(v,*n,A(l["foot"][0],l.get("up",.005)-lo+an,l["foot"][1]),A(*l["pole"]),fr)
    else: info[s+"Leg"]=limb(v,*n,l["d1"],l["d2"],None,l.get("flex",-20),l.get("twist",0),l.get("side",0))
    a=p["la" if k<0 else "ra"]; n=[s+"UpperArm",s+"LowerArm",s+"Hand"]
    if "plant" in a:
      fr=flat(a.get("yaw",8))@R(*a.get("rock",(0,0,0))); lo=(mesh[n[2]]@fr.T)[:,1].min(); c=A(HX,TOP+a["plant"]-lo,HZ); w=c+fr@A(*J[n[2]][2]); info[s+"Arm"]=ik(v,*n,w,A(*a["pole"]),fr,arm=True)
    else: info[s+"Arm"]=limb(v,*n,a["d1"],a["d2"],None,a.get("flex",5),a.get("twist",0),a.get("side",0),arm=True)
  return v,info
P={}
P["V01"]=dict(t=.02,x=.10,hip=1.71,z=2.82,hips=dict(lean=12,yaw=-6,roll=8),chest=dict(lean=28,yaw=-6,roll=14),head=dict(lean=6,yaw=0,roll=4),
 ll=dict(foot=(-.26,2.68),pitch=0,yaw=4,pole=(-.12,.1,-1)),rl=dict(d1=(.18,-.93,-.20),d2=(.05,.02,1),flex=-35),
 la=dict(d1=(-.38,-.90,-.10),d2=(-.02,-.20,-.95),flex=0),ra=dict(d1=(.55,-.80,.05),d2=(.30,-.30,-.90),flex=0))
P["V02"]=dict(t=.13,x=.20,hip=2.45,z=1.66,hips=dict(lean=8,yaw=-16,roll=18),chest=dict(lean=26,yaw=-28,roll=22),head=dict(lean=22,yaw=-2,roll=8),
 ll=dict(foot=(-.20,2.20),pitch=60,yaw=6,pole=(-.1,0,-1)),rl=dict(d1=(.42,-.12,-.9),d2=(.35,-.92,.15),flex=-15),
 la=dict(plant=.0,yaw=8,rock=(0,0,14),pole=(-1,.55,0)),ra=dict(d1=(.85,-.15,.35),d2=(.75,.35,-.35),flex=0))
P["V03"]=dict(t=.23,x=.38,hip=3.7,elbow=60,z=.60,hips=dict(lean=4,yaw=-16,roll=36),chest=dict(lean=40,yaw=-24,roll=30),head=dict(lean=22,yaw=-2,roll=12),
 ll=dict(d1=(.78,-.42,.12),d2=(.25,-.24,.93),flex=-30),rl=dict(d1=(.6,.10,-.80),d2=(.75,-.60,.10),flex=-20),
 la=dict(plant=.0,yaw=8,pole=(-.75,-.1,.65)),ra=dict(d1=(.88,.12,.05),d2=(.72,.52,-.42),flex=0))
P["V04"]=dict(t=.32,x=.48,hip=4.2,elbow=24,z=-.34,hips=dict(lean=2,yaw=2,roll=50),chest=dict(lean=40,yaw=-2,roll=42),head=dict(lean=26,yaw=0,roll=18),
 ll=dict(d1=(.42,-.10,-.9),d2=(.85,-.32,.25),flex=-15),rl=dict(d1=(.66,.10,-.72),d2=(.78,-.25,.55),flex=-25),
 la=dict(plant=.0,yaw=8,pole=(-.8,0,.6)),ra=dict(d1=(.74,.46,-.25),d2=(.52,.62,-.55),flex=0))
P["V05"]=dict(t=.405,x=.40,hip=3.9,elbow=20,z=-1.40,hips=dict(lean=6,yaw=10,roll=30),chest=dict(lean=40,yaw=10,roll=27),head=dict(lean=24,yaw=0,roll=12),
 ll=dict(d1=(-.05,-.55,-.83),d2=(.12,-.82,-.56),flex=5),rl=dict(d1=(.62,-.12,-.72),d2=(.50,-.50,.70),flex=-25),
 la=dict(plant=.08,yaw=8,rock=(0,0,20),pole=(-.8,.3,.5)),ra=dict(d1=(.72,.30,-.60),d2=(.45,.35,-.8),flex=0))
P["V06"]=dict(t=.605,x=.12,hip=1.72,z=-3.52,hips=dict(lean=12,yaw=6,roll=10),chest=dict(lean=29,yaw=9,roll=12),head=dict(lean=6,yaw=0,roll=4),
 ll=dict(foot=(-.24,-3.76),pitch=0,yaw=4,pole=(-.1,.2,-1)),rl=dict(d1=(.30,-.86,-.16),d2=(.10,.05,1),flex=-35),
 la=dict(d1=(-.50,-.58,.64),d2=(-.10,-.90,-.42),flex=0),ra=dict(d1=(.34,-.80,-.50),d2=(-.08,.12,-.99),flex=0,twist=50))
KS=list(P)
def box():
  V=[];T=[]
  def quad(o,u,w,n,m):
    for i in range(n):
      for j in range(m):
        b=len(V); V.extend([o+u*i/n+w*j/m,o+u*(i+1)/n+w*j/m,o+u*(i+1)/n+w*(j+1)/m,o+u*i/n+w*(j+1)/m]); T.extend([(b,b+1,b+2),(b,b+2,b+3)])
  W=3.4; a=lambda *x:A(*x)
  quad(a(-W,0,0),a(2*W,0,0),a(0,3,0),24,12); quad(a(-W,3,0),a(2*W,0,0),a(0,0,-1.4),24,6); quad(a(W,0,-1.4),a(-2*W,0,0),a(0,3,0),24,12); quad(a(W,0,0),a(0,0,-1.4),a(0,3,0),6,12); quad(a(-W,0,-1.4),a(0,0,1.4),a(0,3,0),6,12)
  return np.array(V),np.array(T)
bv,bt=box(); ras.V0["wall"]=bv; ras.TR["wall"]=bt; ras.COLR["wall"]=(135,135,140)
def zdraw(v,cp,tg,fov,w,h,hide=(),wall=True,dbg=True,roll=0):
  """small z buffer renderer"""
  fw=un(tg-cp); up=A(0,1,0) if abs(fw[1])<.98 else A(0,0,-1); up=un(up-fw*(fw@up)); rt=np.cross(fw,up); f=(h/2)/np.tan(np.radians(fov/2))
  img=np.zeros((h,w,3),np.uint8); ys,xs=np.mgrid[0:h,0:w]; d=fw[None,None]*1.0+((xs-w/2)/f)[...,None]*rt-((ys-h/2)/f)[...,None]*up
  t=np.where(d[...,1]<-1e-6,-cp[1]/np.minimum(d[...,1],-1e-6),np.inf); img[:]=(205,185,160); q=np.isfinite(t); gx=cp[0]+d[...,0]*np.where(q,t,0); gz=cp[2]+d[...,2]*np.where(q,t,0); chk=((np.floor(gx)+np.floor(gz))%2==0); img[q]=(200,196,190); img[q&chk]=(190,186,180)
  zb=np.where(q,t,1e9)
  P2=dict(v); 
  if wall: P2["wall"]=(np.eye(3),A(0,0,0))
  for n,(r,p) in P2.items():
    if n in hide: continue
    W=ras.V0[n]@r.T+p; C=np.stack([(W-cp)@rt,(W-cp)@up,(W-cp)@fw],1)
    for a,b,c in ras.TR[n]:
      q=C[[a,b,c]]
      if q[:,2].min()<.05: continue
      nn=np.cross(W[b]-W[a],W[c]-W[a]); 
      if nn@(W[a]-cp)>=0: continue
      s=np.stack([w/2+q[:,0]/q[:,2]*f,h/2-q[:,1]/q[:,2]*f],1); x0,y0=np.floor(s.min(0)).astype(int); x1,y1=np.ceil(s.max(0)).astype(int)+1; x0,y0=max(x0,0),max(y0,0); x1,y1=min(x1,w),min(y1,h)
      if x0>=x1 or y0>=y1: continue
      X,Y=np.meshgrid(np.arange(x0,x1)+.5,np.arange(y0,y1)+.5); e=(s[1,0]-s[0,0])*(s[2,1]-s[0,1])-(s[2,0]-s[0,0])*(s[1,1]-s[0,1])
      if abs(e)<1e-9: continue
      l1=((X-s[0,0])*(s[2,1]-s[0,1])-(s[2,0]-s[0,0])*(Y-s[0,1]))/e; l2=((s[1,0]-s[0,0])*(Y-s[0,1])-(X-s[0,0])*(s[1,1]-s[0,1]))/e; l0=1-l1-l2; m=(l0>=-.001)&(l1>=-.001)&(l2>=-.001)
      z=1/(l0/q[0,2]+l1/q[1,2]+l2/q[2,2]); g=zb[y0:y1,x0:x1]; m&=z<g
      if not m.any(): continue
      sh=.6+.4*max(-1,min(1,un(nn)@un(A(.35,.8,.45)))); g[m]=z[m]; img[y0:y1,x0:x1][m]=np.clip(np.array(ras.COLR[n])*sh,0,255)
  return img
def view(v,k,w=300,h=300,**o):
  c=v["LowerTorso"][1]; p=A(0,0,np.clip(c[2],-4,3)); V=dict(side=(A(16,3.6,-.3),A(0,3.2,-.3)),left=(A(-16,3.6,-.3),A(0,3.2,-.3)),rear=(A(6,5.5,11),A(0,3.0,-.6)),back=(A(0,4.5,13),A(0,3.2,0)),front=(A(-6.5,5.2,-11),A(0,3.1,0)),frontR=(A(6.5,4.6,-11),A(0,2.5,0)),top=(A(0,17,.1),A(0,2,0)))
  a,b=V[k]; return zdraw(v,p+a,p+b,o.pop("fov",26),w,h,**o)
def pt(v,n): return mesh[n]@v[n][0].T+v[n][1]
def inwall(w): # how deep points are inside the barrier (positive = inside)
  d=np.min([ -w[:,2]-0, w[:,2]+1.4, TOP-w[:,1]],0); return d
def check(k,v,info):
  o=[]; r=root(P[k]["t"]); lt=v["LowerTorso"][1]; o.append("%s t%.2f root z%.2f y%.2f | pelvis off from root x%.2f y%.2f z%.2f"%(k,P[k]["t"],r[2],r[1],*(lt-(r+A(0,-.7215,0)))))
  o.append("   "+" ".join(f"{a}:{b}" for a,b in info.items()))
  for n in COL:
    w=pt(v,n); d=inwall(w).max(); g=w[:,1].min()
    over=w[(w[:,2]<0)&(w[:,2]>-1.4)]
    s="%s floor %.2f"%(n,g) if g<.12 else ""
    if d>-.35 or len(over): s+=" %s wall %.3f over %s"%(n,d,"%.2f"%(over[:,1].min()-TOP) if len(over) else "-")
    if s: o.append("   "+s)
  h=[x for x in hits(v,-.06)]; o.append("   touching parts "+str(h[:6]))
  for s in("Left","Right"):
    Q=v[s+"LowerArm"][0].T@v[s+"Hand"][0]; o.append("   %s wrist bend %.0f, forearm twist %.0f"%(s,*wr(v,s)))
  if "plant" in P[k]["la"]:
    w=pt(v,"LeftHand"); q=w[w[:,1]<TOP+P[k]["la"]["plant"]+.04]; o.append("   palm patch %d points, %.2f wide %.2f long, z %.2f to %.2f x %.2f to %.2f"%(len(q),*np.ptp(q[:,[0,2]],0),q[:,2].min(),q[:,2].max(),q[:,0].min(),q[:,0].max()))
  if "hip_solved" in P[k]: o.append("   hip %.2f"%P[k]["hip_solved"])
  return "\n".join(o)
if __name__=="__main__":
  import cv2; rows=[]
  for k in KS:
    v,i=make(P[k]); print(check(k,v,i)); ims=[view(v,x) for x in("side","left","rear","back","front","top")]; cv2.putText(ims[0],k,(8,28),0,.9,(0,0,200),2); rows.append(np.hstack(ims))
  cv2.imwrite("vp.jpg",np.vstack(rows))
