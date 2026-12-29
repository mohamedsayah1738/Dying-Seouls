import json,numpy as np
def rd():
  R={}
  for s in(open("mom_a.txt").read(),json.load(open("mom_b.json"))[0]["text"]):
    k=None
    for l in s.split("\n"):
      q=l.split(",")
      if q[0]=="RUN": k=int(q[1]); T=dict(back=float(q[2]),yaw=float(q[3]),F=[]); 
      elif len(q)==23 and k:
        T["F"].append(dict(t=float(q[0]),dt=float(q[1]),clip=q[2],st=q[3],anc=q[4],grp=q[5],own=float(q[6]),ws=float(q[7]),p=np.array(q[8:11],float),v=np.array(q[11:14],float),pv=np.array(q[14:17],float),lf=np.array(q[17:19],float),rf=np.array(q[19:21],float),lh=np.array(q[21:23],float)))
      if k and (k not in R or len(T["F"])>=len(R[k]["F"])): R[k]=T
  return R
R=rd()
def an(r):
  F=r["F"]; P=np.array([f["p"] for f in F]); dt=np.array([f["dt"] for f in F]); hv=np.r_[np.nan,np.hypot(*np.diff(P[:,[0,2]],axis=0).T)/dt[1:]]
  m=[i for i,f in enumerate(F) if f["grp"]=="ParkourMove"]; s,e=m[0],m[-1] # scripted path frames
  return F,P,dt,hv,s,e
if __name__=="__main__":
  print("anchored any:",any(f["anc"]=="A" for r in R.values() for f in r["F"]),"receive age max",max(f["own"] for r in R.values() for f in r["F"]))
  for k,r in sorted(R.items()):
    F,P,dt,hv,s,e=an(r); T=np.cumsum(dt); vi=np.nanmedian(hv[1:s-1]); mid=hv[s:e+1]
    z=lambda i:P[i,2]
    # hand on: about .13 after start, release .31
    i1=np.argmin(abs(T-T[s-1]-.13)); i2=np.argmin(abs(T-T[s-1]-.31))
    after=hv[e+1:]; tt=T[e+1:]-T[e]
    g=lambda x:after[np.argmin(abs(tt-x))]
    print("%2d yaw%4d z start %.2f end %.2f len %.2f N%d time %.3f | in %.2f last %.2f first %.2f drop %.0f%% min %.2f max %.2f hand %.2f rel %.2f | end+1 %.2f +2 %.2f +.1 %.2f +.27 %.2f +.4 %.2f | reported %.2f | foot low %s | maxframe drop"%(k,r["yaw"],z(s-1),z(e),np.hypot(*(P[e]-P[s-1])[[0,2]]),e-s+1,T[e]-T[s-1],vi,hv[s-1],hv[s],100*(1-hv[s]/vi),np.nanmin(mid),np.nanmax(mid),hv[i1],hv[i2],after[0],after[1],g(.1),g(.27),g(.4),np.hypot(*F[s+5]["v"][[0,2]]),"L" if F[s-1]["lf"][0]<F[s-1]["rf"][0] else "R"))
  F,P,dt,hv,s,e=an(R[3])
  for i in list(range(s-4,s+6))+list(range(e-3,e+8)): print(i,"%.4f"%dt[i],F[i]["clip"],F[i]["st"],F[i]["grp"],P[i].round(3),"disp v %.2f reported %.2f before physics %.2f walkspeed %.2f"%(hv[i],np.hypot(*F[i]["v"][[0,2]]),np.hypot(*F[i]["pv"][[0,2]]),F[i]["ws"]))
