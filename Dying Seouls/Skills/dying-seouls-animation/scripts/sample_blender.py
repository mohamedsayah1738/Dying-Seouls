"""Run with Blender in background mode, in-memory only. Never saves the scene."""
import bpy, json, sys
from pathlib import Path
from mathutils import Vector
from mathutils.bvhtree import BVHTree
from hashlib import sha256

config,output=map(Path,sys.argv[sys.argv.index('--')+1:])
if output.exists():raise FileExistsError('Choose a new trace path')
spec=json.loads(config.read_text(encoding='utf-8-sig'))
scene=bpy.context.scene
rig=scene.objects[spec['rig']]
for name in spec.get('collections',[]):
    bpy.data.collections[name].hide_viewport=False
bpy.context.view_layer.update()
bones=spec.get('bones') or list(rig.pose.bones.keys())
meshes={n:scene.objects[n] for n in spec.get('meshes',[])}
box=scene.objects[spec['box']] if spec.get('box') else None
for o in [rig,*meshes.values()]+([box] if box else []):
    if not o.visible_get(): raise ValueError('Unresolved hidden object '+o.name)
if box:
    if box.type!='MESH' or len(box.data.vertices)!=8: raise ValueError('Use a box proxy')
    corners=[Vector(v) for v in box.bound_box]
    lo=Vector(min(p[i] for p in corners) for i in range(3))
    hi=Vector(max(p[i] for p in corners) for i in range(3))
    if any(min((v.co-q).length for v in box.data.vertices)>.0001 for q in corners):
        raise ValueError('Expected cuboid obstacle')
fps=scene.render.fps/scene.render.fps_base
result={}
for take in spec['takes']:
    first,last=take['frames']
    if not scene.frame_start<=first<last<=scene.frame_end: raise ValueError('Bad frame interval')
    if take['id'] in result: raise ValueError('Duplicate take')
    data=[]
    for f in range(first,last+1):
        scene.frame_set(f)
        dg=bpy.context.evaluated_depsgraph_get()
        r=rig.evaluated_get(dg)
        sample={'t':(f-first)/fps,'frame':f}
        for name in bones:
            bone=r.pose.bones[name]
            mat=bone.matrix
            if bone.parent: mat=bone.parent.matrix.inverted() @ mat
            sample[name+'.q']=list(mat.to_quaternion())
            sample[name+'.pivot']=list(r.matrix_world @ bone.head)
        if box:
            bm=box.evaluated_get(dg).matrix_world
            inv=bm.inverted()
            scale=bm.to_scale()
            if min(scale)<=0: raise ValueError('Invalid obstacle scale')
        trees={}
        for n,obj in meshes.items():
            ob=obj.evaluated_get(dg)
            me=ob.to_mesh()
            try:
                pts=[ob.matrix_world @ v.co for v in me.vertices]
                sample[n+'.minZ']=min(p.z for p in pts)
                if spec.get('pairs'):
                    trees[n]=BVHTree.FromPolygons(pts,[p.vertices[:] for p in me.polygons])
                if box:
                    local=[inv @ p for p in pts]
                    # Minimum signed distance along the most separated box axis. Negative inside.
                    sample[n+'.box']=min(max(max(lo[i]-v[i],v[i]-hi[i])*scale[i] for i in range(3)) for v in local)
                    top=[v for v in local if lo.x<=v.x<=hi.x and lo.y<=v.y<=hi.y]
                    if top:
                        sample[n+'.top']=(min(v.z for v in top)-hi.z)*scale.z
                    sample[n+'.local']=list(inv @ ob.matrix_world.translation)
            finally:
                ob.to_mesh_clear()
        for a,b in spec.get('pairs',[]):
            sample[a+'~'+b]=len(trees[a].overlap(trees[b]))
        data.append(sample)
    result[take['id']]=data
payload={'source':sha256(Path(bpy.data.filepath).read_bytes()).hexdigest(),'fps':fps,
         'markers':{m.name:m.frame for m in scene.timeline_markers},'takes':result}
with output.open('x',encoding='utf-8') as out:json.dump(payload,out,allow_nan=False)
print('Measured',sum(map(len,result.values())),'frames,',len(bones),'bones and',len(meshes),'meshes')

