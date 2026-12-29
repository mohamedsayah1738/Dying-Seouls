import sys; sys.path[:0]=["/home/claude/vault","/home/claude/v2"]
from vp import *
import vp, spr, copy, os
from scipy.spatial.transform import Slerp
ORD=["LowerTorso","UpperTorso","Head"]+[s+n for s in("Left","Right") for n in("UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot")]
def hipmid(v): return (v["LeftUpperLeg"][0]@A(*J["LeftUpperLeg"][2])+v["LeftUpperLeg"][1]+v["RightUpperLeg"][0]@A(*J["RightUpperLeg"][2])+v["RightUpperLeg"][1])/2
def loc(v): return {n:(v[n][0] if n=="LowerTorso" else v[J[n][0]][0].T@v[n][0]) for n in ORD}
def fk(L,hip):
  v={}; r=L["LowerTorso"]; v["LowerTorso"]=(r,A(*hip)-r@A(0,-.2785,.048))
  for n in ORD[1:]:
    q=v[J[n][0]]; r=q[0]@L[n]; v[n]=(r,q[0]@A(*J[n][1])+q[1]-r@A(*J[n][2]))
  return v
def sl(a,b,w): return Slerp([0,1],Ro.from_matrix(np.stack([a,b])))(w).as_matrix()
def mix(La,Lb,w): return {n:sl(La[n],Lb[n],w) for n in ORD}
def legik(v,s,ankle,fr):
  """keep the knee where the pose wants it, put the ankle on a spot"""
  U,L,F=[s+n for n in("UpperLeg","LowerLeg","Foot")]; top=v["LowerTorso"][0]@A(*J[U][1])+v["LowerTorso"][1]; knee=v[L][0]@A(*J[L][2])+v[L][1]
  return ik(v,U,L,F,A(*ankle),knee-top+(ankle-top)*0,fr)
def footflat(yaw=4,pitch=0): return R(0,yaw,0)@R(-pitch,0,0)
def plantfoot(v,s,x,z,pitch=0,yaw=4,up=.005,ball=True):
  """sole on the floor. with a pitch the ball of the foot stays where it is when flat"""
  F=s+"Foot"; f0=footflat(yaw,0); fr=footflat(yaw,pitch); jt=A(*J[F][2]); m=mesh[F]
  a0=A(x,up-(m@f0.T)[:,1].min()+(f0@jt)[1],z) # ankle when flat
  if pitch: 
    c0=a0-f0@jt; w0=m@f0.T+c0; toe=w0[w0[:,1]<up+.055]; b=toe[toe[:,2]<np.quantile(toe[:,2],.3)].mean(0) # ball of the foot
    i=np.argmin(np.linalg.norm(w0-b,axis=1)); w=m@fr.T; c=A(w0[i][0]-w[i][0],up-w[:,1].min(),w0[i][2]-w[i][2]); a=c+fr@jt
  else: a=a0
  return legik(v,s,a,fr)
# ---- sprint as measured in the game (run 3), relative to the root box
F3=spr.lf("/home/claude/v2/full3.txt"); C3=spr.clocks(F3)
def sprint(c):
  ks=sorted(C3,key=lambda k:C3[k]); ks=[k for k in ks if F3[k]["t"]>.74]; cs=[C3[k] for k in ks]; i=int(np.clip(np.searchsorted(cs,c),1,len(ks)-1)); a,b=F3[ks[i-1]]["P"],F3[ks[i]]["P"]; w=(c-cs[i-1])/(cs[i]-cs[i-1])
  La,Lb=loc(a),loc(b); L=mix(La,Lb,np.clip(w,0,1)); ra,rb=a["HumanoidRootPart"][1],b["HumanoidRootPart"][1]; h=(hipmid(a)-ra*A(1,0,1))*(1-w)+(hipmid(b)-rb*A(1,0,1))*w
  return L,h
def at(c,rootz): L,h=sprint(c); return fk(L,h+A(0,0,rootz))
if __name__=="__main__":
  for c in(20,20.4,20.8,21.3,21.8,22.3,22.8,23.3,23.8,28.9,29.3):
    v=at(c,0); L=loc(v); an=v["LeftFoot"][0]@A(*J["LeftFoot"][2])+v["LeftFoot"][1]; e=lambda q:np.round(spr.eul(q)).astype(int).tolist()
    print(c,"hip",hipmid(v).round(2),"L ankle",an.round(2),"foot",e(v["LeftFoot"][0]),"low",pt(v,"LeftFoot")[:,1].min().round(3),"knee",round(np.degrees(np.arccos(np.clip(L["LeftLowerLeg"][1,1],-1,1)))),"pel",e(v["LowerTorso"][0]),"chest",e(v["UpperTorso"][0]),"head",e(v["Head"][0]))
