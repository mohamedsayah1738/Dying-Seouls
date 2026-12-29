from vp2 import *
ang=lambda a,b:np.degrees(np.linalg.norm(Ro.from_matrix(a.T@b).as_rotvec()))
for f,nm in(("full3.txt","right foot down (run 3)"),("full4.json","left foot down (run 4)")):
  F=spr.lf("/home/claude/v2/"+f); i=max(k for k,x in enumerate(F) if x["st"]=="Running" and x["t"]<0); P0=F[i]["P"]; r=P0["HumanoidRootPart"][1]
  print(nm,"t",F[i]["t"],"root z",r[2].round(2),"feet low L %.2f R %.2f"%(pt(P0,"LeftFoot")[:,1].min(),pt(P0,"RightFoot")[:,1].min()),"ankle ahead of root L %.2f R %.2f"%(r[2]-P0["LeftFoot"][1][2],r[2]-P0["RightFoot"][1][2]))
  for k in("V01","V02"):
    v=make(P[k])[0]; La,Lb=loc(P0),loc(v); print("  to",k,"at",P[k]["t"],{n:int(ang(La[n],Lb[n])) for n in("LeftUpperLeg","LeftLowerLeg","RightUpperLeg","RightLowerLeg","LeftUpperArm","RightUpperArm","UpperTorso")})
# share of the stride with a foot on the floor, steady sprint
F=spr.lf("/home/claude/v2/full3.txt"); S=[f for f in F if f["st"]=="Running" and f["t"]<0]+[f for f in F if 1.02<f["t"]<1.55]
l=[pt(f["P"],"LeftFoot")[:,1].min()<.06 for f in S]; rr=[pt(f["P"],"RightFoot")[:,1].min()<.06 for f in S]; print(len(S),"left on floor %.0f%% right %.0f%% none %.0f%%"%(100*np.mean(l),100*np.mean(rr),100*np.mean([not(a or b) for a,b in zip(l,rr)])))
import cv2
for k in("V03","V04","S1","T375","V05","T425","S2"):
  a=cv2.imread(f"fp/{k}_A.png").astype(int); b=cv2.imread(f"fp/{k}_B.png").astype(int); f=b.max(2)-0; m=(b[:,:,0]<95)&(np.abs(a-b).sum(2)>60); m[:300]=0; ys,xs=np.where(m); print(k,"legs %.1f%% of the picture"%(100*m.mean()), "x %.0f-%.0f%% from y %.0f%%"%(100*np.quantile(xs,.01)/1568,100*np.quantile(xs,.99)/1568,100*np.quantile(ys,.01)/768) if len(xs) else "")
