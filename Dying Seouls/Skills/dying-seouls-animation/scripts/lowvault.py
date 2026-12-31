"""Read-only adapter for the historical Low Vault 01 export."""
from pathlib import Path
import csv, re, subprocess, os, shutil, json
from collections import defaultdict,Counter
from validate import number,require,record,trace,rulecheck,read,use,digest
HERE=Path(__file__).resolve().parent
RUNHASH='9af816eabcac84c10c45dd2744d82fdfd6b3579aa6d5fafd781b8826d576bab7'
def source(log,folder,suffix,expected=None):
    return use(log,folder/('LV01 Final - '+suffix+'.csv'),expected)
def table(p):
    with p.open(encoding='utf-8-sig',newline='') as f:
        header,*rows=csv.reader(f)
    require(rows and all(len(x)==len(header) for x in rows),'Malformed '+p.name)
    return rows
def studio(log,folder):
    rows=table(source(log,folder,'every measured Studio run',RUNHASH))
    counts=Counter((r[0],r[1]) for r in rows)
    selected=[(i,r) for i,r in enumerate(rows,2) if r[:2]==['B','last']]
    require(selected,'No last runs')
    log['summary']+=[f"Studio archive · {len(rows)} records. {len(selected)} B/last, {counts['B','earlier']} B/earlier, {counts['A','anim1']} A/anim1. Results below scan B/last only. Older runs and retests share this label. Flags require reconciliation against an exact build. Times are local to each run.",'']
    record(log,'Studio','Build identity','MISSING','The archive does not map each run to an immutable script and place revision. No retest automatically supersedes another.')
    metrics=defaultdict(list)
    coverage=Counter()
    for line,r in selected:
        side,fps,dist=r[3],int(r[4]),number(r[5])
        case=f"Row {line} · {r[2]} · {side} · {fps} fps · {dist:g} studs"
        n=lambda i:number(r[i])
        coverage['close' if dist<1.4 else 'ordinary' if 2.5<=dist<=3.3 else 'other',side,fps]+=1
        def check(label,idx,minimum=None,maximum=None,warn=False):
            if not r[idx]:
                record(log,case,label,'MISSING','No value in run record')
                return
            x=n(idx)
            metrics[label].append((x,line))
            if (minimum is not None and x<minimum) or (maximum is not None and x>maximum):
                limit=f'min {minimum}' if minimum is not None and x<minimum else f'max {maximum}'
                record(log,case,label,'REVIEW' if warn else 'FAIL',f'{x} vs {limit}',row=line)
        check('Lowest palm height',15,-.02,.02)
        check('Plant toe drift',12,0,.03)
        check('Palm drift',18,0,.02)
        check('Landing drift',30,0,.03)
        check('Forearm clearance',21,0)
        check('Leading shoe',22,.15,warn=True)
        check('Trailing shoe',23,.15,warn=True)
        check('Hip reversal magnitude',10,0,0)
        check('Backwards movement',8,0,0)
        if 1.4<=dist<=2.4:check('Minimum entry speed',7,2.8 if dist>=1.8 else 2)
        if not 0<=n(16)<=n(11)<n(17)<=n(6):
            record(log,case,'Support order','REVIEW',f'Palm {r[16]}, toe off {r[11]}, release {r[17]}, duration {r[6]}')
        if n(27)>0:
            record(log,case,'Leg overlap','REVIEW',f'{r[25]} at {r[26]} s, {r[27]} frames above 0.05')
        if r[24]:
            for item in r[24].split(';'):
                m=re.fullmatch(r'(\w+) ([.\d]+) at ([.\d]+)',item.strip())
                require(m,'Unrecognized collision record')
                part,depth,at=m.groups()
                phase='before palm' if number(at)<n(16) else 'before toe-off' if number(at)<n(11) else 'after toe-off' if number(at)<n(17) else 'after release'
                record(log,case,part+' intrusion','REVIEW' if 'Hand' in part else 'FAIL',
                       f'{depth} studs at {at} s ({phase}). Logged extreme, onset unknown.',row=line,at=number(at))
    log['ranges']={k:{'low':min(v),'high':max(v),'count':len(v)} for k,v in metrics.items()}
    for k in ('Lowest palm height','Plant toe drift','Palm drift','Hip reversal magnitude','Backwards movement'):
        v=metrics[k]
        if len(v)==len(selected) and not any(c['check']==k for c in log['checks']):
            record(log,'Studio B/last',k,'OK',f'{len(v)} records, range {min(v)[0]:g} to {max(v)[0]:g}')
    for band in ('ordinary','close'):
        for side in ('Left','Right'):
            for fps in (30,60):
                cnt=coverage[band,side,fps]
                record(log,'Studio coverage',f'{band} · {side} · {fps} fps','INFO' if cnt else 'MISSING',f'{cnt} rows in distance band. Conditions may differ.')
    log['summary']+=['Close entries under 1.4 studs · '+', '.join(f'{s} {f} fps × {coverage["close",s,f]}' for s in ('Left','Right') for f in (30,60))+'. Ordinary band is 2.5–3.3 studs.','']
    protected=table(source(log,folder,'Protected movements, before and after'))
    record(log,'Reported controls','Archive','INFO',f'{len(protected)} reported comparisons. No independent rerun of gameplay or protected systems.')
    for name,a,b,res,note in protected:
        if res.strip()!='same':record(log,'Reported controls',name,'REVIEW',res+' · '+note)
    hips=defaultdict(list)
    for row in table(source(log,folder,'Hip hitch frames')):
        if number(row[8])==1:hips[row[1],row[2]].append({'t':number(row[3]),'hips':number(row[4])})
    for (ver,name),samples in hips.items():
        ts=trace(samples,.07)
        if ver.startswith('A'):
            dip=max(0,max(a['hips']-b['hips'] for a,b in zip(samples,samples[1:])))
            record(log,'Earlier '+name,'Planted hip drop','INFO',f'{dip:.4f} studs',drop=dip)
        else:rulecheck(log,'Corrected '+name,samples,ts,{'field':'hips','kind':'drop','max':0})

def blender(log,base,out):
    scene=use(log,base/'01_Blender/DS_LowVault01_Final.blend')
    code=use(log,HERE/'sample_blender.py')
    config=use(log,HERE/'lv01_scene.json')
    app=shutil.which('blender') or r'C:\Program Files\Blender Foundation\Blender 5.3\blender.exe'
    dest=out/'blender.json'
    with (out/'blender.log').open('wb') as file:
        subprocess.run([app,'--background','--factory-startup','--disable-autoexec',str(scene),'--python-exit-code','1','--python',str(code),'--',str(config),str(dest)],stdout=file,stderr=subprocess.STDOUT,timeout=180,check=True)
    d=read(use(log,dest))
    require(d['source']==digest(scene) and d['fps']==60,'Unexpected scene or sample rate')
    log['summary']+=['Blender · Three independent takes, native 60 fps. Distances use this scene’s one-unit grid. Signed box readings sample vertices. Mesh overlap uses triangle intersections. Rotations are relative to the parent. These are diagnostic flags, not runtime contact verdicts.','']
    for take in read(config)['takes']:
        name=take['id']
        rows=d['takes'][name]
        start,end=take['frames']
        require([r['frame'] for r in rows]==list(range(start,end+1)),'Incomplete Blender frames')
        ts=trace(rows,.017)
        side='Right' if name=='right' else 'Left'
        flag={'left':'L','right':'R','late-left':'LATE L'}[name]
        a,b=[d['markers'][flag+' hand '+s] for s in ('touches','lets go')]
        case='Blender '+name
        rulecheck(log,case,rows,ts,dict(kind='range',field=side+'Hand.top',window=[(a-start)/60,(b-1-start)/60],min=-.02,max=.02,severity='REVIEW'))
        for s in ('Left','Right'):
            rulecheck(log,case,rows,ts,dict(kind='range',field=s+'Foot.minZ',min=-.02,severity='REVIEW'))
        for field in rows[0]:
            if '~' in field:
                hits=[r['frame'] for r in rows if r[field]>0]
                if hits: record(log,case,field,'REVIEW','Intersecting triangles at frames '+str(hits),frames=hits)
            if field.endswith('.box'):
                r=min(rows,key=lambda r:r[field])
                if r[field]<0:record(log,case,field,'REVIEW',f"Vertex intrusion {abs(r[field]):.5f} at frame {r['frame']}")
            if field.endswith('.q'):
                rulecheck(log,case,rows,ts,dict(kind='angular_rate',field=field,max=1800,severity='REVIEW'))
                res=log['checks'][-1]
                if 'at' in res: res['detail']+=f" · frame {start+round(res['at']*60)}"
        log['summary']+=[f"- {name} · {len(rows)} samples, frames {start}–{end}. Palm window {a}–{b-1}."]

def video(log,base,out):
    import recovery
    use(log,Path(recovery.__file__))
    video=use(log,base/'03_Recordings/LV01 Final Video 06 - Clean gameplay, first person.mp4','1728147238559c7259c4360d8a8030e5d813747bcd966630a827fc635cf31455')
    rows=list(recovery.scan(video))
    with (out/'screen.csv').open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f)
        w.writerow(['frame0','time_s','warm_px','mean_x','left','right','top','bottom','IoU_prev','background_G_MAD'])
        w.writerows(rows)
    hits=[]
    streak=[]
    for r in rows+[None]:
        if r and r[2]>=500 and r[8]>=.99 and r[9]>.25:streak.append(r)
        else:
            if len(streak)>=3:
                a,b=streak[0][0]-1,streak[-1][0]
                hits.append((a,b))
                record(log,'FP video 06','Near-static free limb','REVIEW',f'Frames {a}–{b} · {a/30:.3f}–{b/30:.3f} s with background change',frames=[a,b])
            streak=[]
    log['summary']+=['',f'First person · {len(rows)} decoded samples at 30 fps. {len(hits)} near-static intervals. This screen uses the warm limb against the blue lab only. Check the camera-relative balance wrist at 1.20–1.36 in animation phase. A still silhouette alone does not prove a defect.','']

def audit(log,base,out):
    use(log,Path(__file__))
    log.update(movement='Low Vault 01',candidate='lowvault01-final1',summary=['Historical offline audit. The Blender, Studio and video clocks are independent.',''])
    for label,run in [('Studio tables',lambda:studio(log,base/'04_Measurements')),('Blender',lambda:blender(log,base,out)),('Video',lambda:video(log,base,out))]:
        try:run()
        except Exception as e:record(log,label,'Execution','MISSING',type(e).__name__+' '+str(e))
    for f in ('LowVault01Final.lua','LowVaultFPFinal.lua'):
        use(log,base/'02_Scripts/Animation'/f)
    use(log,base.parent/'05_TestPlace/DyingSeouls_MovementLab_LowVault01_Final.rbxl')
    record(log,'Reference','Exact walking technique','MISSING','No approved matched walking-vault timing trace. No similarity grade.')
    log['summary']+=['Review order · Inspect the first-person recovery, row 146 around the chest and thigh, and the Blender intersections. Preserve row 134 as an ordinary control. Confirm each result on the exact saved build before tuning.','']

