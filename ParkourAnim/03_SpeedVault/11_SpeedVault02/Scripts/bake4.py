from author2 import *
import trans
C0=A(HX,TOP,HZ)

G=.01; N0=.02
def num(x,d=4):
  s=("%."+str(d)+"f")%x; s=s.rstrip("0").rstrip("."); s=s.replace("0.",".",1) if s.startswith(("0.","-0.")) else s; return "0" if s in("-0","","-") else s
def rowof(t,sd):
  v=pose4(t,sd); L=loc(v); h=hipmid(v); o=[h[0],h[1],h[2]-rz0(float(W(t)))]; 
  for n in ORD: q=q4(L[n]); q=-q if q[3]<0 else q; o+=list(q)
  return v,o
def hand(v): r,p=v["LeftHand"]; return list(p-C0)+list(q4(r))
rows={}
for sd,T1 in(("L",.79),("R",.272)):
  ts=np.round(np.arange(N0,T1+1e-6,G),4); rows[sd]=[rowof(t,sd) for t in ts]
hs=[hand(pose4(float(x))) for x in np.linspace(.115,.382,28)]
# take the shortest way between samples
def cont(M,q0):
  M=np.array(M)
  for i in range(1,len(M)):
    for j in range(q0,M.shape[1],4):
      if M[i,j:j+4]@M[i-1,j:j+4]<0: M[i,j:j+4]*=-1
  return M
Lm=cont([r[1] for r in rows["L"]],3); Rm=cont([r[1] for r in rows["R"]],3); Hm=cont(hs,3)
hull={}
from scipy.spatial import ConvexHull
for n in("LeftFoot","RightFoot","LeftLowerLeg","RightLowerLeg","LeftUpperLeg","RightUpperLeg","LeftHand","LeftLowerArm","LeftUpperArm"):
  m=mesh[n]; h=m[ConvexHull(m).vertices]; pick=[h[np.argmin(h[:,1])]]
  D_=[A(*d) for d in np.array([[x,y,z] for x in(-1,0,1) for y in(-1,0,1) for z in(-1,0,1)]) if np.any(d)]; idx={int(np.argmax(h@un(d))) for d in D_}; hull[n]=h[sorted(idx)]
  if "Arm" in n: # the edge of the barrier can lie between two corners, so these get points on the sides too
    H=ConvexHull(m); q=np.vstack([m[H.vertices]]+[m[s].mean(0)[None] for s in H.simplices]+[(m[s]+m[np.roll(s,1)])/2 for s in H.simplices]); k=[0]
    dd=np.linalg.norm(q-q[0],axis=1)
    while len(k)<70: i=int(np.argmax(dd)); k.append(i); dd=np.minimum(dd,np.linalg.norm(q-q[i],axis=1))
    hull[n]=q[k]
f=lambda M:"\n".join(" ".join(num(x) for x in r) for r in M)
o=["-- Speed Vault 02 motion: the approved Speed Vault 01 poses, retimed, with a new free arm. Sampled every .01 s.",
"-- Each line: hips x, height over the floor, distance to the body centre, then one turn (x y z w) per joint in ORDER.",
"-- hand: left palm seen from its spot on the top, .115 to .382 s, 28 lines. points: outside of the shoes and legs.","local D={}",
'D.order={%s}'%",".join('"%s"'%n for n in ORD),"D.from,D.step=%g,%g"%(N0,G),"D.left=[[\n%s]]"%f(Lm),"D.right=[[\n%s]]"%f(Rm),"D.hand=[[\n%s]]"%f(Hm),"D.points={"]
for n,h in hull.items(): o.append(' %s="%s",'%(n,"|".join(" ".join(num(x,3) for x in p) for p in h)))
o+=["}","return D"]
s="\n".join(o); open("SpeedVault02Data.lua","w").write(s); print(len(s),Lm.shape,Rm.shape,Hm.shape,{n:len(h) for n,h in hull.items()})
