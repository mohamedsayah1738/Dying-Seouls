"""Dying Seouls local animation checks. Python 3.10+, no network or mutation of inputs."""
import argparse, csv, hashlib, json, math, sys
from pathlib import Path
from collections import Counter
from datetime import datetime, timezone
from itertools import pairwise

def require(ok,why):
    if not ok: raise ValueError(why)

def finite(n):
    require(type(n) in (float,int) and math.isfinite(n),'Expected finite number')
    return n

def number(x):
    if isinstance(x,str): x=float(x)
    return finite(x)

def vector(x):
    if isinstance(x,str) and x.lstrip().startswith('['): x=json.loads(x)
    if not isinstance(x,list): x=[x]
    require(x,'Empty vector')
    return [number(v) for v in x]

def digest(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        while b:=f.read(1024*1024):h.update(b)
    return h.hexdigest()

def read(p):
    def unique(items):
        require(len(dict(items))==len(items),'Duplicate JSON key')
        return dict(items)
    def decimal(value):
        return finite(float(value))
    return json.loads(p.read_text(encoding='utf-8-sig'),object_pairs_hook=unique,
                      parse_constant=decimal,parse_float=decimal)

def use(log,path,expected=None):
    path=Path(path).resolve()
    if str(path) not in log['inputs']:log['inputs'][str(path)]=digest(path)
    if expected is not None: require(isinstance(expected,str) and log['inputs'][str(path)]==expected.lower(),'Evidence digest mismatch for '+path.name)
    return path

def record(log,case,check,status,detail,**extra):
    log['checks'].append(dict(case=case,check=check,status=status,detail=detail,**extra))

def trace(rows,dt):
    require(len(rows)>=2 and finite(dt)>0,'Need a time series and a positive maximum sample gap')
    ts=[number(r['t']) for r in rows]
    require(all(0<b-a<=dt+1e-8 for a,b in pairwise(ts)),'Repeated, reversed or missing time sample')
    return ts

def degrees(a,b):
    require(len(a)==len(b)==4 and all(abs(math.hypot(*q)-1)<.002 for q in (a,b)),'Expected unit quaternions')
    return math.degrees(2*math.acos(min(1,abs(sum(x*y for x,y in zip(a,b)))/(math.hypot(*a)*math.hypot(*b)))))

def evaluate(rows,ts,rule):
    kind=rule['kind']
    lo,hi=map(finite,rule.get('window',[ts[0],ts[-1]]))
    require(ts[0]-1e-7<=lo<=hi<=ts[-1]+1e-7,'Requested window outside recording')
    points=[(t,vector(r[rule['field']]),r) for t,r in zip(ts,rows) if lo-1e-7<=t<=hi+1e-7]
    require(points and len({len(v) for _,v,_ in points})==1,'Missing samples or mixed vector sizes')
    seq=[]
    if kind=='range':
        require(len(points[0][1])==1,'Range requires scalar')
        seq=[(t,v[0]) for t,v,_ in points]
    elif kind=='drift':
        require(len(points)>1,'Only one plant sample')
        seq=[(t,math.dist(v,points[0][1])) for t,v,_ in points]
    elif kind=='hold':
        require('max' in rule and points[-1][0]-points[0][0]>finite(rule['max'])>=0,'Insufficient duration for hold')
        active=False
        eps=finite(rule['epsilon'])
        motion=finite(rule['min_motion'])
        require(eps>=0 and motion>0,'Bad hold thresholds')
        start=0
        for i,(t,v,r) in enumerate(points):
            if i==0: continue
            driver=number(r[rule['driver']])
            if driver>=motion:active=True
            if driver<motion or math.dist(v,points[start][1])>eps:start=i
            seq.append((t,t-points[start][0]))
        require(active,'No driving motion recorded')
    else:
        for (t,a,_),(u,b,_) in pairwise(points):
            if kind=='angular_rate': value=degrees(a,b)/(u-t)
            elif kind=='speed':value=math.dist(a,b)/(u-t)
            elif kind=='drop':
                require(len(a)==1,'Drop requires scalar')
                value=max(0,a[0]-b[0])
            else:raise ValueError('Unknown check '+kind)
            seq.append((u,value))
    require(seq and ('min' in rule or 'max' in rule),'Insufficient samples or missing limit')
    low=finite(rule['min']) if 'min' in rule else -math.inf
    high=finite(rule['max']) if 'max' in rule else math.inf
    require(low<=high,'Reversed limits')
    bad=[(t,v) for t,v in seq if finite(v)<low-1e-8 or v>high+1e-8]
    t,x=max(bad or seq,key=lambda p:max(low-p[1],p[1]-high))
    return dict(n=len(seq),minimum=min(v for _,v in seq),maximum=max(v for _,v in seq),
                worst=x,at=t,violations=len(bad),first=bad[0][0] if bad else None)

def rulecheck(log,case,rows,ts,rule):
    label=rule['field']+' '+rule['kind']
    require(rule.get('severity','FAIL') in ('FAIL','REVIEW'),'Invalid severity')
    try:
        data=evaluate(rows,ts,rule)
    except (KeyError,ValueError,TypeError,IndexError) as e:
        record(log,case,label,'MISSING',str(e),rule=rule)
        return
    result=rule.get('severity','FAIL') if data['violations'] else 'OK'
    record(log,case,label,result,
        f"{data['violations']}/{data['n']} outside [{rule.get('min','−∞')}, {rule.get('max','∞')}]. Worst {data['worst']:.5g} at {data['at']:.4f} s",rule=rule,**data)

def loadrows(src,case):
    if src.suffix.lower()=='.csv':
        with src.open(encoding='utf-8-sig',newline='') as f:
            reader=csv.DictReader(f)
            require(reader.fieldnames and len(set(reader.fieldnames))==len(reader.fieldnames),'Duplicate or missing headers')
            data=list(reader)
            require(all(None not in r and None not in r.values() for r in data),'Ragged CSV')
            return data
    doc=read(src)
    if 'take' in case:return doc['takes'][case['take']]
    return doc

def generic(log,path):
    p=read(use(log,path))
    require(set(p)<=set('movement candidate artifact sha256 required cases protected'.split()),'Unknown profile field')
    for k in ('movement','candidate'):
        require(isinstance(p[k],str) and p[k].strip() and '<' not in p[k],'Set '+k)
        log[k]=p[k]
    require(p['sha256'] and isinstance(p['required'],list) and p['required'] and isinstance(p['cases'],list) and p['cases'],'Need artifact hash, required cases and runs')
    require(all(isinstance(k,str) and k.strip() for k in p['required']) and len(p['required'])==len(set(p['required'])),'Expected unique required IDs')
    use(log,path.parent/p['artifact'],p['sha256'])
    for locked in p.get('protected',[]):
        src=use(log,path.parent/locked['file'])
        require(len(locked['baseline_sha256'])==64,'Invalid protected baseline')
        same=log['inputs'][str(src)]==locked['baseline_sha256'].lower()
        record(log,'Protection',locked['file'],'OK' if same else 'FAIL','Matches baseline' if same else 'Protected file changed')
    seen=set()
    for c in p['cases']:
        name=c['id']
        require(isinstance(name,str) and name.strip() and name not in seen,'Duplicate or empty run ID')
        seen.add(name)
        try:
            require(c['source'] and c['conditions'] and isinstance(c['checks'],list) and c['checks'] and c['sha256'],'Missing case context, checks or hash')
            require(set(c)<=set('id source conditions file sha256 take max_gap checks events compare'.split()),'Unknown case field')
            src=use(log,path.parent/c['file'],c['sha256'])
            if 'take' in c and str(p['artifact']).lower().endswith('.blend'):
                require(read(src)['source']==p['sha256'].lower(),'Blender take belongs to another source')
            rows=loadrows(src,c)
            ts=trace(rows,c['max_gap'])
            record(log,name,'Evidence','INFO',f"{c['source']} · {c['conditions']} · {len(ts)} samples",input=c['file'])
            for rule in c['checks']:
                require(set(rule)<=set('kind field window min max epsilon driver min_motion severity'.split()),'Unknown check field')
                if 'window' in rule:
                    require(len(rule['window'])==2,'Need start and end times')
                rulecheck(log,name,rows,ts,rule)
            for ref in c.get('compare',[]):
                require(set(ref)<=set('file sha256 reference field offset max_gap max take'.split()),'Unknown comparison field')
                require(ref['sha256'] and ref['reference'],'Missing comparison identity')
                target=loadrows(use(log,path.parent/ref['file'],ref['sha256']),ref)
                other=trace(target,ref['max_gap'])
                error=[]
                from bisect import bisect_left
                for row,t in zip(target,other):
                    when=t+finite(ref['offset'])
                    require(ts[0]-1e-8<=when<=ts[-1]+1e-8,'Uncovered reference time')
                    j=max(1,min(len(ts)-1,bisect_left(ts,when)))
                    a,b=[vector(r[ref['field']]) for r in rows[j-1:j+1]]
                    require(len(a)==len(b),'Shape mismatch')
                    w=(when-ts[j-1])/(ts[j]-ts[j-1])
                    error.append({'t':when,'error':math.dist([x+(y-x)*w for x,y in zip(a,b)],vector(row[ref['field']]))})
                worst=max(error,key=lambda e:e['error'])
                require(finite(ref['max'])>=0,'Negative tolerance')
                record(log,name,'Path '+ref['field'],'FAIL' if worst['error']>ref['max']+1e-8 else 'OK',
                       f"Peak error {worst['error']:.5g} at {worst['t']:.4f} s vs {ref['reference']}",rule=ref,**worst)
            for event in c.get('events',[]):
                require(set(event)<=set('field threshold expected tolerance reference'.split()),'Unknown event field')
                threshold=finite(event['threshold'])
                # Compare first crossing to a documented reference beat after one alignment.
                limit=finite(event['tolerance'])
                require(limit>=0 and event['reference'],'Need reference and nonnegative tolerance')
                values=[number(r[event['field']]) for r in rows]
                require(values[0]<threshold,'Onset already active at capture start')
                times=[t for t,x in zip(ts,values) if x>=threshold]
                if not times:
                    record(log,name,event['field'],'FAIL','Event missing',rule=event)
                else:
                    diff=times[0]-finite(event['expected'])
                    record(log,name,event['field'],'OK' if abs(diff)<=limit+1e-8 else 'FAIL',
                           f"Onset {times[0]:.4f} s, offset {diff:+.4f} s vs {event['reference']}",rule=event)
        except (OSError,KeyError,TypeError,ValueError,IndexError) as e:record(log,name,'Evidence','MISSING',str(e))
    for name in sorted(set(p['required'])-seen):record(log,name,'Coverage','MISSING','Required case absent')

def finish(log,out):
    counts=Counter(r['status'] for r in log['checks'])
    if not counts['OK']+counts['FAIL']+counts['REVIEW']+counts['MISSING']:
        record(log,'Inputs','Coverage','MISSING','No evaluable checks')
        counts['MISSING']+=1
    state='INCOMPLETE' if counts['MISSING'] else 'ISSUES' if counts['FAIL'] else 'REVIEW' if counts['REVIEW'] else 'CHECKS CLEAR'
    log.update(status=state,counts=dict(counts),visual='Pending independent 1× review',approval='No decision')
    lines=['# '+log['movement']+' · '+log['candidate'],'',f'**{state}** · '+log['visual']+'. No approval or integration.','',
           ' · '.join(f'{k} {v}' for k,v in sorted(counts.items())),'',*log.get('summary',[]),'',
           'FAIL records a technical limit. REVIEW calls for inspection. MISSING means the evidence cannot support a result. Counts refer to checks, not unique defects.','','[Full measurements and input hashes](results.json)','']
    for status in ('FAIL','MISSING','REVIEW','OK','INFO'):
        if not counts[status]:continue
        lines+=['## '+status,'','| Case | Check | Evidence |','|---|---|---|']
        for r in log['checks']:
            if r['status']==status:lines.append('| '+' | '.join(str(r[k]).replace('|','/').replace('\n',' ') for k in ('case','check','detail'))+' |')
        lines+=['']
    (out/'results.json').write_text(json.dumps(log,indent=2,ensure_ascii=False,allow_nan=False),encoding='utf8')
    (out/'Review.md').write_text('\n'.join(lines),encoding='utf8')
    print(state,dict(counts),out/'Review.md')
    return 2 if counts['MISSING'] else int(bool(counts['FAIL'] or counts['REVIEW']))

def main():
    cli=argparse.ArgumentParser()
    mode=cli.add_mutually_exclusive_group(required=True)
    mode.add_argument('--profile',type=Path)
    mode.add_argument('--low-vault',action='store_true')
    cli.add_argument('--out',type=Path,required=True,help='New folder for this run')
    cli.add_argument('--archive',type=Path,default=Path.home()/'Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection')
    args=cli.parse_args()
    out=args.out.resolve()
    if out.exists():cli.error('Use a new output folder to preserve previous reports')
    out.mkdir(parents=True)
    log={'movement':'Unspecified','candidate':'Unspecified','created':datetime.now(timezone.utc).isoformat(),'inputs':{},'checks':[]}
    try:
        use(log,Path(__file__))
        if args.low_vault:
            from lowvault import audit
            audit(log,args.archive.resolve(),out)
        else:generic(log,args.profile.resolve())
        for f,h in list(log['inputs'].items()):
            require(digest(Path(f))==h,'Input changed during run '+f)
    except Exception as e:
        record(log,'Inputs','Execution','MISSING',type(e).__name__+' '+str(e))
    return finish(log,out)

if __name__=='__main__':sys.exit(main())

