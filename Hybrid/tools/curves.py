import json,sys,statistics as S
sys.path.insert(0,'/home/claude/rt/v7'); import importlib; sys.argv_bak=sys.argv; sys.argv=[sys.argv[0]]; from timing import events; sys.argv=sys.argv_bak
bins={}
files=sys.argv[1:]; sys.argv=[sys.argv[0]]
for f in files:
    r=json.load(open(f)); ev=events(f)
    for side in 'RL':
        for e in ev[side]:
            if not (0.6<e['top']<0.76 and e['area']>(0.03 if side=='R' else 0.012)): continue
            for x in r:
                dt=round((x['t']-e['peak'])/ (1/60))  # 60fps bins (30fps clips fill every 2nd)
                if -8<=dt<=8 and side in x['hand']:
                    h=x['hand'][side]; bins.setdefault((side,dt),[]).append((h['cx'],h['top'],h['ang'],h['right']-h['left'],h['area']))
for side in 'RL':
    print(side,' dt(ms)  cx    top   ang   width area%  n')
    for dt in range(-8,9):
        v=bins.get((side,dt))
        if not v or len(v)<5: continue
        m=[S.median(z[i] for z in v) for i in range(5)]
        print(f'  {dt*16.7:+5.0f}  {m[0]:.3f} {m[1]:.3f} {m[2]:+6.1f} {m[3]:.3f} {m[4]*100:4.2f} {len(v)}')
