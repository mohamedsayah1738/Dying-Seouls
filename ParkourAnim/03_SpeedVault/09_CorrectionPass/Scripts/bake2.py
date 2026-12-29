import bpy
src=open("/home/claude/vault/bakev.py").read()
src=src.replace("from vp import *","import sys; sys.path[:0]=['/home/claude/vault','/home/claude/v2']\nfrom trans import *\nJO=ORD\nROOT=lambda k:rootz(T[k])")
src=src.replace("/mnt/user-data/outputs/vault/04_Blender/DS_SpeedVault01_Poses.blend","/mnt/user-data/outputs/vault2/04_Blender/DS_SpeedVault01_CorrectionPass.blend")
src=src.replace("DS_SpeedVault01_V01_V06","DS_SpeedVault01_CorrectionPass")
i=src.index("VV={}\nfor i,k"); j=src.index("for l in act.layers")
src=src[:i]+'''ORDK=["V01","V02","V03","V04","S1","V05","S2","V06A","V06B","V06","V06C","V06D"]
PO={k:K[k] for k in ORDK}
for k in("S1","S2"): PO[k]=pose(T[k])
for x in(.375,.425,.47,.51): PO["T%03d"%(x*1000)]=pose(x); T["T%03d"%(x*1000)]=x
for k in("V05","V06"): PO["old_"+k]=make(P[k])[0]; T["old_"+k]=P[k]["t"]
for c,n in((29.2,"sprint13"),(21.2,"sprint21")): z=-3.51; PO[n]=at(c,z); T[n]=.62
PO["sprintD"]=at(23.3,ZD); T["sprintD"]=T["V06D"]; del PO["sprintD"]
VV=PO
for i,k in enumerate(PO):
  key((i+1)*10,PO[k],ROOT(k)); s.timeline_markers.new(k,frame=(i+1)*10)
'''+src[j:]
src=src.replace("s.frame_end=69","s.frame_end=10*len(PO)+9").replace('for i,k in enumerate(KS):\n  s.frame_set','for i,k in enumerate(PO):\n  s.frame_set').replace('"t":P[k]["t"],"root":root(P[k]["t"]).round(5)','"t":float(T[k]),"root":np.array(ROOT(k),float).round(5)')
src=src.replace("Speed Vault 01, six still poses. V01 to V06 are at frames 10 to 60 and are held. Nothing is animated.","Speed Vault 01, correction pass. Still poses, held, one every 10 frames. The markers name them. V01 to V04 are unchanged. S1, S2 and T are samples on the way. old_ are the poses before this pass. sprint are frames of the approved sprint as measured in the game. Nothing is animated.")
src=src.replace('poses_v.json','poses2.json').replace("s.frame_set(40); bpy","s.frame_set(60); bpy")
exec(src)
