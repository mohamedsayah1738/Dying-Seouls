from trans import *
ts=np.arange(.23,.62,1/60); PS=[pose(t) for t in ts]
def ins(w,D): return np.min([-w[:,2],w[:,2]+D,TOP-w[:,1]],0)
for D in(1.0,1.4,1.6):
  b=(9,"",0)
  for t,v in zip(ts,PS):
    for n in COL:
      if n in("LeftHand","LeftLowerArm") and t<.41: continue
      c=-ins(pt(v,n),D).max()
      if c<b[0]: b=(c,n,t)
  print("depth %.1f smallest gap %.2f %s at %.2f"%(D,*b), "hand on top" if D>1.05 else "hand reaches past the far edge")
