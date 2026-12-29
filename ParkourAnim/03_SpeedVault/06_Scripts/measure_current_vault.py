from vl import *
from vp import inwall,sm
F,c=load("base_side.json"); L=.0335
sm2=lambda a,b,x:(lambda w:w*w*(3-2*w))(min(1,max(0,(x-a)/(b-a))))
out=[]
for f in F:
  t=f["t"]+L; P=f["P"]; g=lambda n:W(P,n)
  out.append(dict(t=t,clip=f["clip"],root=P["HumanoidRootPart"][1],pel=P["LowerTorso"][1][1],hand=inwall(g("LeftHand")).max(),handlow=g("LeftHand")[:,1].min()-3,hz=g("LeftHand")[:,2].mean(),hx=g("LeftHand")[:,0].mean(),wr=P["LeftHand"][1],
   **{n:inwall(g(n)).max() for n in("LeftFoot","RightFoot","LeftLowerLeg","RightLowerLeg","LeftUpperLeg","RightUpperLeg")},lf=g("LeftFoot")[:,1].min(),rf=g("RightFoot")[:,1].min(),rtoe=g("RightFoot")[g("RightFoot")[:,1].argmin()],lfz=P["LeftFoot"][1][2],rfz=P["RightFoot"][1][2]))
for o in out:
  if -.06<o["t"]<.85: 
    u=o["t"]/.62; a=4*u*(1-u); e=-.15*a-.17*sm2(.08,.31,u)*(1-sm2(.385,.54,u))+.43*sm2(.43,.57,u)*(1-sm2(.70,.88,u))
    print("%.3f %-4s root %.2f,%.2f pel %.2f hand in %.2f low %+.2f (code says %+.2f) z%.2f x%.2f | LF %.2f RF %.2f LS %.2f RS %.2f | floor L%.2f R%.2f z %.2f"%(o["t"],o["clip"][:4],o["root"][2],o["root"][1],o["pel"],o["hand"],o["handlow"],e,o["hz"],o["hx"],o["LeftFoot"],o["RightFoot"],o["LeftLowerLeg"],o["RightLowerLeg"],o["lf"],o["rf"],o["rfz"]))
