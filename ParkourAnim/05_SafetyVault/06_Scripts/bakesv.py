import bpy,numpy as np,json,sys
from mathutils import Matrix,Vector
from vp import *
import sys; sys.path.insert(0,'/home/claude/sv2')
from svp import build as LB0
LB=lambda:{k.replace('-',''):x for k,x in LB0().items()}
ORDER_=[k for k in LB()]
from scipy.spatial.transform import Rotation as RR
SRC="/mnt/user-data/uploads/Documents--DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend"; OUT="/mnt/user-data/outputs/safety/04_Blender/DS_SafetyVault02_Poses.blend"
bpy.ops.wm.open_mainfile(filepath=SRC); s=bpy.context.scene; arm=bpy.data.objects["DS_Rig"]; ob=bpy.data.objects
C=Matrix(((1,0,0,0),(0,0,-1,0),(0,1,0,0),(0,0,0,1))); Ci=C.inverted()
s.frame_set(0); bpy.context.view_layer.update()
Brest={b.name:b.matrix_local.copy() for b in arm.data.bones}; restW={n:ob[n].matrix_world.normalized() for n in JO}
par={b.name:b.parent.name if b.parent else None for b in arm.data.bones}
old=arm.animation_data.action; old.use_fake_user=True
act=bpy.data.actions.new("DS_SafetyVault02_Poses"); arm.animation_data.action=act
for m in list(s.timeline_markers): s.timeline_markers.remove(m)
rootn="HumanoidRootPart"
def key(fr,P,rt): # rt = where the root box is in the lane
  W={n:C@Matrix([[*P[n][0][i],P[n][1][i]] for i in range(3)]+[[0,0,0,1]])@Ci for n in JO}
  B={n:W[n]@restW[n].inverted()@Brest[n] for n in JO}; B[rootn]=Matrix.Translation(C@Vector(rt)-C@Vector((0,2.974,0)))@Brest[rootn]
  for n in [rootn]+JO:
    pb=arm.pose.bones[n]; q=par[n]; loc=(B[q]@Brest[q].inverted()@Brest[n]).inverted()@B[n] if q else Brest[n].inverted()@B[n]
    pb.rotation_mode='QUATERNION'; pb.matrix_basis=loc; pb.keyframe_insert("rotation_quaternion",frame=fr,group=n); pb.keyframe_insert("location",frame=fr,group=n)
rest={n:(np.eye(3),np.array(Ci@restW[n].translation)) for n in JO}; key(0,rest,(0,2.974,0))
VV={k:v[0] for k,v in LB().items()}
BN="LowerTorso UpperTorso Head LeftUpperArm LeftLowerArm LeftHand LeftUpperLeg LeftLowerLeg LeftFoot RightUpperArm RightLowerArm RightHand RightUpperLeg RightLowerLeg RightFoot".split()
VV["PROOF"]={n:(RR.from_rotvec(x[3:]).as_matrix(),x[:3]) for n,x in zip(BN,[np.array(q.split(),float) for q in open("/home/claude/lv/proof.txt").read().strip().split("|")])}
from var import mirror
for k in ORDER_: VV[k+"R"]=mirror(VV[k])
KS=ORDER_+["PROOF"]+[k+"R" for k in ORDER_]
for i,k in enumerate(KS):
  p=VV[k]["LowerTorso"][1]; key((i+1)*10,VV[k],(p[0],p[1]+.9,p[2])); s.timeline_markers.new(k,frame=(i+1)*10)
for l in act.layers:
  for st in l.strips:
    for bag in st.channelbags:
      for f in bag.fcurves:
        for kp in f.keyframe_points: kp.interpolation='CONSTANT'
s.frame_start=0; s.frame_end=219
def mat(n,c,e=0):
  m=bpy.data.materials.new(n); m.use_nodes=True; b=m.node_tree.nodes["Principled BSDF"]; b.inputs["Base Color"].default_value=(*c,1); b.inputs["Roughness"].default_value=.9
  if e: b.inputs["Emission Color"].default_value=(*c,1); b.inputs["Emission Strength"].default_value=1
  return m
col=bpy.data.collections.new("11_Barrier"); s.collection.children.link(col)
def cube(n,loc,sz,m):
  bpy.ops.mesh.primitive_cube_add(size=1,location=loc); o=bpy.context.object; o.name=n; o.scale=sz; o.data.materials.append(m)
  for c in list(o.users_collection): c.objects.unlink(o)
  col.objects.link(o); return o
cube("Barrier_3x1.4",(0,.7,1.5),(7,1.4,3),mat("Barrier",(.22,.23,.25)))
g=mat("PalmTarget",(.05,.8,.15),1); cube("PalmContact",(HX,-HZ,3.004),(.67,.58,.006),g)
g2=mat("ShoeTarget",(1,.4,.05),1); cube("ShoeContact",(.65,.71,3.004),(.88,1.18,.006),g2)
a=mat("Travel",(.6,.2,1),1); cube("TravelArrow",(3,0,.02),(.08,6,.02),a)
s.frame_set(40); bpy.context.view_layer.update()
import os; os.makedirs(os.path.dirname(OUT),exist_ok=True)
t=bpy.data.texts.new("READ_ME_SafetyVault02"); t.write("Safety Vault 02, still poses for review. SV01 to SV08 with SV03A, SV03B, SV06A and SV06B are at frames 10 to 100, PROOF is at frame 110. The same poses mirrored, right hand and left shoe on the top, are at frames 120 to 210. Nothing is animated.\nPROOF: left hand reach and right knee lift, to show left and right are correct. It is not part of the vault.\nThe barrier is 3 studs high and 1.4 deep. The lane runs along +Y. Green is where the palm goes, orange where the shoe goes.\nSV01 is a frame of the walk in the game, SV08 the mirror of one, checked against the real walk. The others are posed by hand after a filmed safety vault.\n")
# read the poses back out of Blender: this is what goes to Studio
err=0
for i,k in enumerate(KS):
  s.frame_set((i+1)*10); bpy.context.view_layer.update()
  for n in JO:
    M=Ci@ob[n].matrix_world.normalized()@C; err=max(err,np.abs(np.array(M.translation)-VV[k][n][1]).max(),np.abs(np.array(M.to_3x3())-VV[k][n][0]).max())
print("largest difference after Blender",err)
s.frame_set(50); bpy.ops.wm.save_as_mainfile(filepath=OUT,compress=True)
sys.path.insert(0,"/home/claude/dbg"); from rend import *
show(colors=True,dirs=True,joints=False,ground=True)
for i,k in enumerate(KS):
  s.frame_set((i+1)*10); bpy.context.view_layer.update(); z=0 if k=="PROOF" else VV[k]["LowerTorso"][1][2]*.65-.25; y=2.8 if k=="PROOF" else 3.2
  for o in col.objects: o.hide_render=k=="PROOF"
  for nm,off in(("front",(-6.5,2.4,-10.5)),("rear",(6.5,2.9,11)),("side",(15,.7,0))):
    if k=="PROOF" and nm=="side" or k.endswith("R"): continue
    if k=="PROOF": off=(-1.5,1.4,-11) if nm=="front" else (1.5,1.4,11)
    camera(C.to_3x3()@Vector((off[0],y+off[1],z+off[2])),C.to_3x3()@Vector((0,y,z)),fov=33 if nm=="side" else 34); shot("/home/claude/sv2/blr/%s_%s.png"%(k,nm),520,450,12)
