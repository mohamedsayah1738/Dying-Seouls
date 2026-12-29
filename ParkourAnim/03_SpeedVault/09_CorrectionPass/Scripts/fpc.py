import sys; sys.path[:0]=["/home/claude/vault","/home/claude/v2"]
import camv
from camv import *
from trans import *
import cv2
# first person: camera the way the game smooths it, along the proposed path
KN=["V01","V02","V03","V04","S1","V05","S2","V06A","V06B","V06","V06C","V06D"]
def heads():
  Tt=[T[k] for k in KN]; Hh=np.array([K[k]["Head"][1] for k in KN]); Q=[q4(K[k]["Head"][0]) for k in KN]
  for i in range(1,len(Q)):
    if Q[i]@Q[i-1]<0: Q[i]=-Q[i]
  return lambda t:(m4(hermite(Tt,Q,t)),hermite(Tt,Hh,t),rootz(t) if t>.62 else root(t))
def cams():
  h=heads(); TT=np.arange(0,.74,1/60); C=track_(h,TT); return {k:np.array([np.interp(T[k],TT,C[:,i]) for i in range(3)]) for k in KN}
def track_(h,TT,start=A(0,1.09,-1.80)):
  e=start; o=[]
  for t in TT:
    hr,hp,rp=h(t); a=t/.62; rel=(hr@A(0,.12,-(1.1979*.5+(-.15 if t<=.62 else .12)))+hp)-rp
    if a<=1: rel=rel+A(0,-.7*camv.low(a),.35*camv.low(a))
    e=e+(rel-e)*(1-np.exp(-14/60)); o.append(rp+e)
  return np.array(o)
def draw(v,k,C,w=392,h=192,hide=("Head",)):
  a=min(1,T[k]/.62); r=camv.turnR(a) if T[k]<.62 else np.eye(3); return camv.zdraw2(v,C[k],r@A(0,0,-1),r@A(0,1,0),80,w,h,hide)
if __name__=="__main__":
  C=cams(); R=[]
  for k in KN:
    im=draw(K[k],k,C); cv2.putText(im,"%s %.3f"%(k,T[k]),(5,16),0,.5,(0,0,200),1); R.append(im); print(k,C[k].round(2),"head",K[k]["Head"][1].round(2),"root",root(T[k]).round(2))
  cv2.imwrite("fp.jpg",np.vstack([np.hstack(R[i:i+4]) for i in(0,4,8)]))
