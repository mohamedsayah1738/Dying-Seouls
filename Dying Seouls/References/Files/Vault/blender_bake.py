import bpy,numpy as np,json,sys
from mathutils import Matrix,Vector
from vp import *
SRC="/mnt/user-data/outputs/slide/debug/DS_Robloxian20_AnimationDebug.blend"; OUT="/mnt/user-data/outputs/vault/04_Blender/DS_SpeedVault01_Poses.blend"
bpy.ops.wm.open_mainfile(filepath=SRC); s=bpy.context.scene; arm=bpy.data.objects["DS_Rig"]; ob=bpy.data.objects
C=Matrix(((1,0,0,0),(0,0,-1,0),(0,1,0,0),(0,0,0,1))); Ci=C.inverted()
s.frame_set(0); bpy.context.view_layer.update()
Brest={b.name:b.matrix_local.copy() for b in arm.data.bones}; restW={n:ob[n].matrix_world.normalized() for n in JO}
par={b.name:b.parent.name if b.parent else None for b in arm.data.bones}
old=arm.animation_data.action; old.use_fake_user=True
act=bpy.data.actions.new("DS_SpeedVault01_V01_V06"); arm.animation_data.action=act
for m in list(s.timeline_markers): s.timeline_markers.remove(m)
rootn="HumanoidRootPart"
def key(fr,P,rt): # rt = where the root box is in the lane
  W={n:C@Matrix([[*P[n][0][i],P[n][1][i]] for i in range(3)]+[[0,0,0,1]])@Ci for n in JO}
  B={n:W[n]@restW[n].inverted()@Brest[n] for n in JO}; B[rootn]=Matrix.Translation(C@Vector(rt)-C@Vector((0,2.974,0)))@Brest[rootn]
  for n in [rootn]+JO:
    pb=arm.pose.bones[n]; q=par[n]; loc=(B[q]@Brest[q].inverted()@Brest[n]).inverted()@B[n] if q else Brest[n].inverted()@B[n]
    pb.rotation_mode='QUATERNION'; pb.matrix_basis=loc; pb.keyframe_insert("rotation_quaternion",frame=fr,group=n); pb.keyframe_insert("location",frame=fr,group=n)
rest={n:(np.eye(3),np.array(Ci@restW[n].translation)) for n in JO}; key(0,rest,(0,2.974,0))
VV={}
for i,k in enumerate(KS):
  VV[k],_=make(P[k]); key((i+1)*10,VV[k],root(P[k]["t"])); s.timeline_markers.new(k,frame=(i+1)*10)
for l in act.layers:
  for st in l.strips:
    for bag in st.channelbags:
      for f in bag.fcurves:
        for kp in f.keyframe_points: kp.interpolation='CONSTANT'
s.frame_start=0; s.frame_end=69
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
a=mat("Travel",(.6,.2,1),1); cube("TravelArrow",(3,0,.02),(.08,6,.02),a)
s.frame_set(40); bpy.context.view_layer.update()
import os; os.makedirs(os.path.dirname(OUT),exist_ok=True)
t=bpy.data.texts.new("READ_ME_SpeedVault01"); t.write("Speed Vault 01, six still poses. V01 to V06 are at frames 10 to 60 and are held. Nothing is animated.\nThe barrier is 3 studs high and 1.4 deep. The lane runs along +Y. The green patch is where the palm goes.\nRest pose at frame 0. The slide poses are kept in their own action.\nSource motion: Adobe Mixamo, one handed vault. Poses adapted by hand to this body and barrier.\n")
# read the poses back out of Blender: this is what goes to Studio
R={}; err=0
for i,k in enumerate(KS):
  s.frame_set((i+1)*10); bpy.context.view_layer.update(); R[k]={"t":P[k]["t"],"root":root(P[k]["t"]).round(5).tolist(),"parts":{}}
  for n in JO:
    M=Ci@ob[n].matrix_world.normalized()@C; p=M.translation; R[k]["parts"][n]=[round(float(x),5) for x in(*p,*M[0][:3],*M[1][:3],*M[2][:3])]
    err=max(err,np.abs(np.array(p)-VV[k][n][1]).max(),np.abs(np.array(M.to_3x3())-VV[k][n][0]).max())
print("largest difference after Blender",err); json.dump(R,open("poses_v.json","w"))
s.frame_set(40); bpy.ops.wm.save_as_mainfile(filepath=OUT,compress=True)
