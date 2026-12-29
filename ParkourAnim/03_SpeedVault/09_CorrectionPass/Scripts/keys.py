from vp2 import *
FX,FZ,FY=-.46,-3.76,12 # where the left foot lands and stays
def peel(th,lift,yaw=8,side=0):
  """V04 hand turned over its fingertips, heel of the hand up first"""
  v,_=make(P["V04"]); fr,p=v["LeftHand"]; w=mesh["LeftHand"]@fr.T+p; q=w[(w[:,1]<TOP+.02)]; f=q[q[:,2]<q[:,2].min()+.2].mean(0) # fingertip contact
  ax=fr@A(1,0,0)*0+A(np.cos(np.radians(yaw)),0,-np.sin(np.radians(yaw))); T=Ro.from_rotvec(-np.radians(th)*ax).as_matrix()@Ro.from_rotvec(np.radians(side)*A(0,0,1)).as_matrix()
  fr2=T@fr; p2=f+T@(p-f); w=mesh["LeftHand"]@fr2.T+p2; p2=p2+A(0,TOP+lift-w[:,1].min(),0); return fr2,p2
def withhand(v,h,pole=(-.8,.2,.5),back=0):
  fr,p=h; w=p+fr@A(*J["LeftHand"][2]); v=dict(v); info=ik(v,"LeftUpperArm","LeftLowerArm","LeftHand",w,A(*pole),fr,arm=True); return v,info
def base(p):
  q=copy.deepcopy(p); q.pop("elbow",None); return make(q)
K={}; T={}
for k in("V01","V02","V03","V04"): K[k]=make(P[k])[0]; T[k]=P[k]["t"]
V05=dict(t=.405,x=.40,hip=3.97,z=-1.45,hips=dict(lean=8,yaw=8,roll=30),chest=dict(lean=34,yaw=8,roll=25),head=dict(lean=25,yaw=0,roll=11),
 ll=dict(d1=(-.05,-.55,-.83),d2=(.12,-.82,-.56),flex=5),rl=dict(d1=(.60,-.02,-.72),d2=(.48,-.27,.84),flex=-19,side=0),
 la=dict(d1=(-.4,-.8,.4),d2=(-.2,-.9,.3)),ra=dict(d1=(.95,.02,-.30),d2=(.80,.10,-.60),flex=0))
v,i=base(V05); PEEL=(41.5,.03); v,e=withhand(v,peel(*PEEL)); K["V05"]=v; T["V05"]=.405; INF=(i,e)
def sprintmix(p,c,w,rootz,dy=0,dz=0): # authored pose p moved w of the way to the sprint
  v,_=base(p); L,h=sprint(c); H=hipmid(v)*(1-w)+(h+A(0,0,rootz))*w+A(0,dy,dz); return fk(mix(loc(v),L,w),H)
B0=dict(t=.59,x=.10,hip=1.93,z=-3.30,hips=dict(lean=14,yaw=0,roll=12),chest=dict(lean=38,yaw=6,roll=13),head=dict(lean=18,yaw=0,roll=5),
 ll=dict(d1=(-.10,-.80,-.52),d2=(-.05,-.98,-.10),flex=0),rl=dict(d1=(.22,-.95,-.10),d2=(.10,-.10,1),flex=-30),
 la=dict(d1=(-.58,-.66,.48),d2=(-.25,-.90,-.25),flex=0),ra=dict(d1=(.46,-.86,-.22),d2=(.12,-.50,-.86),flex=0))
A0=copy.deepcopy(B0); A0.update(hip=2.27,z=-2.97,hips=dict(lean=13,yaw=2,roll=17),chest=dict(lean=34,yaw=8,roll=15),head=dict(lean=22,yaw=0,roll=7))
A0["rl"]=dict(d1=(.30,-.82,-.45),d2=(.16,-.22,.96),flex=-28); A0["ra"]=dict(d1=(.62,-.76,-.20),d2=(.30,-.62,-.72),flex=0); A0["la"]=dict(d1=(-.60,-.60,.55),d2=(-.30,-.86,-.10),flex=0)
def setkeys():
  v,_=base(A0); plantfoot(v,"Left",FX+.04,FZ+.10,14,FY,up=.26); K["V06A"]=v; T["V06A"]=.56
  v=sprintmix(B0,20.6,.35,root(.59)[2]); h=hipmid(v); v=fk(loc(v),A(h[0],1.96,h[2])); limb(v,"RightUpperArm","RightLowerArm","RightHand",(.50,-.84,-.20),(.14,-.52,-.84),None,0,0,0,arm=True); plantfoot(v,"Left",FX,FZ,10,FY); K["V06B"]=v; T["V06B"]=.59
  z=-3.51; v=sprintmix(B0,21.2,.65,z); h=hipmid(v); v=fk(loc(v),A(h[0],1.74,h[2]-.02)); limb(v,"RightUpperArm","RightLowerArm","RightHand",(.42,-.86,-.28),(.06,-.34,-.94),None,0,0,0,arm=True); plantfoot(v,"Left",FX,FZ,0,FY); K["V06"]=v; T["V06"]=.62
  t=.655; z=-3.51-9.45*(t-.62); L,h=sprint(21.95); v=fk(L,h+A(0,-.09,z)); limb(v,"RightUpperArm","RightLowerArm","RightHand",(.40,-.80,-.42),(0,-.12,-.99),None,0,0,0,arm=True); plantfoot(v,"Left",FX,FZ,0,FY); K["V06C"]=v; T["V06C"]=t
  c=23.3; L,h=sprint(c); v=fk(L,h); a=v["LeftFoot"][0]@A(*J["LeftFoot"][2])+v["LeftFoot"][1]
  # root so the ball of the foot is where it was planted
  w=pt(v,"LeftFoot"); b=w[w[:,1]<w[:,1].min()+.03][:,2].mean(); vf=K["V06C"]; wf=pt(vf,"LeftFoot"); tz=np.quantile(wf[wf[:,1]<.05][:,2],.12); z=tz-b; K["V06D"]=fk(L,h+A(0,0,z)); T["V06D"]=.62+(-3.51-z)/9.55
  return z
ZD=setkeys()
NEW=["V05","V06A","V06B","V06","V06C","V06D"]
def rootz(t): return root(t) if t<=.62 else A(0,2.974,-3.51-9.5*(t-.62))
def stat(k):
  v=K[k]; o=[]; L=loc(v); kn=lambda s:round(np.degrees(np.arccos(np.clip(un(A(*J[s+"LowerLeg"][1])*0+(v[s+"LowerLeg"][0]@(A(*J[s+"Foot"][1])-A(*J[s+"LowerLeg"][2]))))@un(v[s+"UpperLeg"][0]@(A(*J[s+"LowerLeg"][1])-A(*J[s+"UpperLeg"][2]))),-1,1))))
  el=lambda s:round(np.degrees(np.arccos(np.clip(un(v[s+"LowerArm"][0]@(A(*J[s+"Hand"][1])-A(*J[s+"LowerArm"][2])))@un(v[s+"UpperArm"][0]@(A(*J[s+"LowerArm"][1])-A(*J[s+"UpperArm"][2]))),-1,1))))
  low=lambda n:round(pt(v,n)[:,1].min(),3); cl={n:round(-inwall(pt(v,n)).max(),2) for n in COL}; cl={n:c for n,c in cl.items() if c<.6}
  e=lambda n:[int(round(x)) for x in spr.eul(v[n][0])]
  gap=max(np.linalg.norm(v[J[n][0]][0]@A(*J[n][1])+v[J[n][0]][1]-v[n][0]@A(*J[n][2])-v[n][1]) for n in ORD[1:])
  return "%s t%.3f hip %s root z%.2f offs %.2f | knees L%d R%d elbows L%d R%d wrist L%.0f R%.0f | feet low L%.3f R%.3f | pel %s chest %s head %s | wall clear %s gap %.4f touching %s"%(k,T[k],hipmid(v).round(2),rootz(T[k])[2],v["LowerTorso"][1][1]-rootz(T[k])[1]+.7215,kn("Left"),kn("Right"),el("Left"),el("Right"),wr(v,"Left")[0],wr(v,"Right")[0],low("LeftFoot"),low("RightFoot"),e("LowerTorso"),e("UpperTorso"),e("Head"),cl,gap,[h for h in hits(v,-.06)][:4])
if __name__=="__main__":
  import cv2
  print(INF); rows=[]
  for k in["V04"]+NEW: print(stat(k))
  for k in NEW:
    ims=[view(K[k],x) for x in("side","left","rear","back","front","top")]; cv2.putText(ims[0],k,(8,28),0,.9,(0,0,200),2); rows.append(np.hstack(ims))
  cv2.imwrite("k.jpg",np.vstack(rows))
