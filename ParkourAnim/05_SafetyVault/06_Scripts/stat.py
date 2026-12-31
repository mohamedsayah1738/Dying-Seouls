from fpm import *
import csv
P={k.replace("-",""):v for k,(v,i) in build().items()}; I={k.replace("-",""):i for k,(v,i) in build().items()}
G=[("Free shin to supporting forearm","LeftLowerLeg","LeftLowerArm"),("Free shin to supporting hand","LeftLowerLeg","LeftHand"),("Free shoe to supporting hand","LeftFoot","LeftHand"),("Free shoe to supporting shoe","LeftFoot","RightFoot"),("Free shoe to supporting shin","LeftFoot","RightLowerLeg"),("Free shoe to supporting thigh","LeftFoot","RightUpperLeg"),("Free thigh to supporting forearm","LeftUpperLeg","LeftLowerArm")]
rows=[["Pose","What","Value (studs)","How"]]
def add(*r): rows.append([r[0],r[1],"%.3f"%r[2] if not isinstance(r[2],str) else r[2],"real mesh, still pose"])
for k,v in P.items():
  h=hipmid(v); add(k,"hips above the floor",h[1]); add(k,"hips to the front of the barrier (minus is past it)",h[2])
  c={n:-inwall(pt(v,n)).max() for n in COL}; pal=pt(v,"LeftHand"); sole=pt(v,"RightFoot")
  if k in("SV03A","SV03B","SV04","SV05","SV06A","SV06B"): q=pal[pal[:,1]<pal[:,1].min()+.03]; add(k,"palm above the top",pal[:,1].min()-3); add(k,"palm touching patch z and x","%.2f..%.2f, %.2f..%.2f"%(q[:,2].min(),q[:,2].max(),q[:,0].min(),q[:,0].max())); add(k,"forearm clear of the barrier",c["LeftLowerArm"])
  if k in("SV04","SV05","SV06A"): q=sole[sole[:,1]<sole[:,1].min()+.03]; add(k,"supporting sole above the top",sole[:,1].min()-3); add(k,"sole touching patch z and x","%.2f..%.2f, %.2f..%.2f"%(q[:,2].min(),q[:,2].max(),q[:,0].min(),q[:,0].max()))
  for n,t in(("LeftFoot","left"),("RightFoot","right")):
    y=pt(v,n)[:,1].min()
    if y<.06: add(k,t+" foot above the floor",y)
  for n,t in(("LowerTorso","pelvis"),("UpperTorso","chest"),("LeftUpperLeg","left thigh"),("LeftLowerLeg","left shin"),("LeftFoot","left shoe"),("RightUpperLeg","right thigh"),("RightLowerLeg","right shin"),("RightFoot","right shoe"),("RightHand","right hand")):
    if c[n]<1 and not(n=="RightFoot" and k in("SV04","SV05","SV06A")): add(k,t+" clear of the barrier",c[n])
  if k in("SV04","SV05","SV06A","SV06B"):
    for t,a,b in G: add(k,t,gap(dense(v,a),dense(v,b)))
  for d,a,b in hits(v,-.05): add(k,"overlap %s and %s"%(a,b),d)
  add(k,"left wrist bend",str(wr(v,"Left")[0])[:5]+" degrees") if k in("SV03A","SV03B","SV04","SV05","SV06A","SV06B") else 0
  if "LeftArm" in I[k]: add(k,"elbow, both knees (degrees)","%s, L %s, R %s"%(I[k]["LeftArm"][0],I[k]["LeftLeg"][0],I[k]["RightLeg"][0]))
csv.writer(open("/mnt/user-data/outputs/safety/09_Validation/Safety Vault 02 - Static measurements.csv","w",newline="")).writerows(rows)
for r in rows:
  if any(w in r[1] for w in("hips above","front of","overlap","Free","elbow","wrist","palm above","sole above","clear")) and r[0] in("SV03A","SV03B","SV04","SV05","SV06A","SV06B"): print(*r[:3])
W=np.concatenate([pt(P[k],n) for k in("SV04","SV05") for n in("LeftHand","RightFoot","LeftFoot")]); print("width",W[:,0].min(),W[:,0].max())
