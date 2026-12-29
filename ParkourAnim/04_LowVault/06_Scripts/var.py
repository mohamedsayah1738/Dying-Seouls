from lvp import *
import copy
SW=lambda n:n.replace("Left","@").replace("Right","Left").replace("@","Right")
M=np.diag([-1.,1,1])
def mirror(v): return {SW(n):(M@r@M,M@p) for n,(r,p) in v.items()}
def setb(top,deep,hz):
  vp.TOP=top; vp.HZ=hz; vp.inwall=lambda w,t=top,d=deep:np.min([-w[:,2],w[:,2]+d,t-w[:,1]],0)
def rep(k,v,i,z=True):
  d={n:-vp.inwall(pt(v,n)).max() for n in COL}; f={n:pt(v,n)[:,1].min() for n in COL}; near=sorted(d.items(),key=lambda x:x[1])[:4]
  print("%-9s"%k,"hip %.2f z %.2f"%tuple(hipmid(v)[1:]),{a:b for a,b in i.items() if b[1]>.004},"elbow",i.get("LeftArm"),"| near",[(n,round(float(x),2)) for n,x in near],"| floor L %.2f R %.2f"%(f["LeftFoot"],f["RightFoot"]),"low",[(n,round(float(x),2)) for n,x in f.items() if x<-.01])
def case(name,top,deep,hz,load,dz):
  setb(top,deep,hz); O={}
  p=copy.deepcopy(L["LV-04"]); p.update({k:x for k,x in load.items() if k not in("lean","ra","s5")}); p["chest"]["lean"]=load.get("lean",22); p["ra"].update(load.get("ra",{})); O["LV-04"]=make(p)
  for k,e in(("LV-05A",0),("LV-05B",0)):
    q=copy.deepcopy(L[k]); q["hip"]+=top-3; q["z"]+=dz; 
    if k=="LV-05A" and "s5" in load: q["ll"]["d2"]=load["s5"]
    O[k]=make(q)
  print("==",name)
  for k,(v,i) in O.items(): rep(k,v,i)
  return {k:x[0] for k,x in O.items()}
def variants():
  return {"H20":case("2 high",2,1.4,-.62,dict(hip=1.92,z=1.30,lean=40,ra=dict(d1=(.62,-.70,.50),d2=(.45,-.80,-.30))),0),"H15":case("1.5 high",1.5,1.4,-.62,dict(hip=1.74,z=1.30,lean=52,ra=dict(d1=(.66,-.60,.62),d2=(.50,-.80,-.10)),s5=(.12,-.36,.92)),0),"T05":case("0.5 deep",3,.5,-.25,dict(z=1.62),.37)}
if __name__=="__main__":
  setb(3,1.4,-.62); V=build()
  for k,(v,i) in V.items(): rep(k,v,i)
  print("== mirrored"); 
  for k,(v,i) in V.items():
    m=mirror(v); d=min(-vp.inwall(pt(m,n)).max() for n in COL if n!="RightHand"); print(k,"min clearance %.2f"%d,"R foot %.3f L foot %.3f"%tuple(pt(m,s+"Foot")[:,1].min() for s in("Right","Left")),"R hand %.2f"%-vp.inwall(pt(m,"RightHand")).max(),"overlap",[x for x in hits(m,-.06)][:2])
  X=variants(); rows=[]
  for n,c in X.items():
    setb(*{"H20":(2,1.4,-.62),"H15":(1.5,1.4,-.62),"T05":(3,.5,-.25)}[n])
    rows.append(np.hstack([cv2.putText(view(v,w,250,250,wall=False),n+" "+k,(5,18),0,.5,(0,0,200),2) for k,v in c.items() for w in("side","left")]))
  cv2.imwrite("var.jpg",np.vstack(rows))
