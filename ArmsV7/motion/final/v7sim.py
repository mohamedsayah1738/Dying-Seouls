"""Offline copy of FirstPersonV5:_solveV7 (V7 round 4) for tuning.
Draws the real R15 2.0 arm meshes with the solved poses into a 1344x756 (16:9 crop of 1344x800) mask."""
import json, math, copy
import numpy as np, cv2

MESH = json.load(open('/mnt/user-data/uploads/Documents--DyingSeouls/Hybrid/export/r15_arm_meshes.json'))
W_, H_ = 1344, 800          # Studio viewport used for recordings
CROP = 22                   # rows cut from the top for 16:9
FOV = 80.0
T = math.tan(math.radians(FOV / 2))
ASP = W_ / H_

def v(*a): return np.array(a, dtype=float)
def unit(a): n = np.linalg.norm(a); return a / n if n > 1e-9 else a
def axis_angle(ax, ang):
    ax = unit(np.asarray(ax, float)); x, y, z = ax; c, s = math.cos(ang), math.sin(ang); C = 1 - c
    return np.array([[c+x*x*C, x*y*C-z*s, x*z*C+y*s], [y*x*C+z*s, c+y*y*C, y*z*C-x*s], [z*x*C-y*s, z*y*C+x*s, c+z*z*C]])
def turn_between(a, b):
    a, b = unit(a), unit(b); ax = np.cross(a, b)
    if np.linalg.norm(ax) < 1e-6: return np.eye(3)
    return axis_angle(ax, math.acos(max(-1, min(1, a @ b))))
class CF:
    def __init__(s, R=None, p=None): s.R = np.eye(3) if R is None else R; s.p = np.zeros(3) if p is None else np.asarray(p, float)
    def __mul__(s, o): return CF(s.R @ o.R, s.R @ o.p + s.p)
    def pt(s, x): return s.R @ x + s.p
def Tr(p): return CF(None, p)
def Rot(R): return CF(R, None)

def bump_at(ph, start, ln):
    x = ((ph - start - ln / 2 + 0.5) % 1) - 0.5
    n = math.log(0.38) / math.log(0.5 + 0.5 * math.cos(math.pi * ln))
    return (0.5 + 0.5 * math.cos(2 * math.pi * x)) ** n

def key_at(keys, ph):
    p0 = keys[0][0]; p = ((ph - p0) % 1) + p0; n = len(keys)
    if p <= keys[0][0] or p >= keys[-1][0]:
        dOut = (p - keys[-1][0]) if p >= keys[-1][0] else (keys[0][0] - p)
        dIn = (keys[0][0] + 1 - p) if p >= keys[-1][0] else (p + 1 - keys[-1][0])
        if dOut < dIn: k = keys[-1] if p >= keys[-1][0] else keys[0]
        else: k = keys[0] if p >= keys[-1][0] else keys[-1]
        return k[1], k[2], k[3], min(dOut, dIn)
    for i in range(n - 1):
        a, b = keys[i], keys[i + 1]
        if a[0] <= p <= b[0]:
            u = (p - a[0]) / (b[0] - a[0]); pa = keys[max(0, i - 1)]; pb = keys[min(n - 1, i + 2)]
            def cr(j):
                p0_, p1_, p2_, p3_ = pa[j], a[j], b[j], pb[j]
                return 0.5 * ((2*p1_) + (-p0_+p2_)*u + (2*p0_-5*p1_+4*p2_-p3_)*u*u + (-p0_+3*p1_-3*p2_+p3_)*u*u*u)
            return cr(1), cr(2), cr(3), 0
    return keys[-1][1], keys[-1][2], keys[-1][3], 0

# right side attachments (part space); left mirrors X
ATT = dict(sh=v(-0.290, 0.384, -0.024), el=v(0.210, -0.344, -0.024), fe=v(0.061, 0.384, 0), wr=v(0.061, -0.376, 0), gr=v(0.015, 0.122, -0.006))
def chain(k):
    m = v(k, 1, 1) if k == 1 else v(-1, 1, 1)
    return {n: a * m for n, a in ATT.items()} | {'k': k}

V7_R4 = dict(
    R=dict(keys=[[-0.157,0.94,1.34,8],[-0.102,0.935,1.16,9],[-0.053,0.915,0.97,11],[-0.004,0.865,0.765,13],[0.045,0.82,0.69,16],
                 [0.094,0.795,0.693,19],[0.143,0.78,0.76,21],[0.192,0.755,0.905,19],[0.241,0.745,1.12,15],[0.296,0.735,1.32,12]],
           pole=[[-0.157,0.35,-1.0,0.15],[-0.004,0.25,-1.0,0.35],[0.094,0.45,-0.85,0.45],[0.192,0.9,-0.6,0.3],[0.296,0.8,-0.8,0.0]],
           twist=[[-0.157,-15,0,0],[0.045,-8,0,0],[0.192,8,0,0],[0.296,0,0,0]],
           shoulder=v(1.0,-1.6,-0.38), reach=0.93),
    L=dict(keys=[[0.353,0.11,1.32,-16],[0.408,0.13,1.04,-15],[0.457,0.16,0.85,-12],[0.506,0.205,0.71,-5],[0.555,0.245,0.65,5],
                 [0.604,0.275,0.66,15],[0.653,0.30,0.75,24],[0.702,0.315,0.90,20],[0.751,0.32,1.12,14],[0.806,0.32,1.32,10]],
           pole=[[0.353,1.0,-0.5,0.3],[0.506,1.2,-0.3,0.5],[0.604,1.3,-0.2,0.5],[0.702,1.2,-0.4,0.3],[0.806,1.0,-0.6,0.1]],
           twist=[[0.353,-128,0,0],[0.555,-120,0,0],[0.702,-108,0,0],[0.806,-116,0,0]],
           shoulder=v(2.4,-1.9,-1.1), reach=0.9, foreScale=1.1, wristScale=0.3, handTuck=0.15, hideElbow=True),
    off=0.55, spring=34, damping=0.62, lead=0.03,
    drive=dict(push=0.24, inward=0.10, lift=0.06, lead=0.035, len=0.30, counter=0.35),
    wrist=dict(spring=22, damping=0.42, flex=0.07, side=0.05, max=0.5),
    sideLimit=0.42, elbowMargin=0.0)

class Sim:
    def __init__(s, cfg): s.cfg = cfg; s.side = {}; s.ch = {1: chain(1), -1: chain(-1)}
    def step(s, phase, dt, a=1.0):
        C = s.cfg; D = C['drive']; out = {}
        def drive_of(cfg):
            pk = cfg['keys'][4][0]; return bump_at(phase + D['lead'], pk - D['len'] / 2, D['len'])
        drv = {1: drive_of(C['R']) * a, -1: drive_of(C['L']) * a}
        for k in (1, -1):
            ch = s.ch[k]; cfg = C['R'] if k == 1 else C['L']
            ph = phase + C['lead']
            sx, sy, roll, outd = key_at(cfg['keys'], ph)
            sx = max(sx, 1 - C['sideLimit']) if k == 1 else min(sx, C['sideLimit'])
            env = max(0, min(1, 1 - outd / 0.1)); env = env * env * (3 - 2 * env); e = env * a
            dr = drv[k] - D['counter'] * drv[-k]
            sh0 = cfg['shoulder']; inward = cfg.get('driveInward', D['inward'])
            shoulder = v(k * (sh0[0] - inward * dr), sh0[1] + D['lift'] * dr, sh0[2] - D['push'] * dr)
            fs = cfg.get('foreScale', 1)
            fe = ch['fe'] * v(1, fs, 1); wr = ch['wr'] * v(1, fs, 1)
            a1 = np.linalg.norm(ch['el'] - ch['sh']); a2 = np.linalg.norm(wr - fe)
            reach = (a1 + a2) * cfg['reach']
            def wristAt(dd): return v((2*sx-1)*dd*T*ASP, (1-2*sy)*dd*T - C['off'], -dd)
            dirv = wristAt(1) - wristAt(0); q = shoulder - wristAt(0)
            lo, hi = max(0.2, (q @ dirv) / (dirv @ dirv)), 3.0
            for _ in range(20):
                m = (lo + hi) / 2
                if np.linalg.norm(wristAt(m) - shoulder) < reach: lo = m
                else: hi = m
            restW = v(k * 1.2, -2.4, -0.2)
            target = restW + (wristAt(lo) - restW) * e
            st = s.side.get(k)
            if st is None: st = dict(p=target.copy(), v=np.zeros(3), f=np.zeros(2), fv=np.zeros(2), th=None); s.side[k] = st
            w, z = C['spring'], C['damping']
            st['v'] += ((target - st['p']) * (w*w) - st['v'] * (2*z*w)) * dt; st['p'] += st['v'] * dt
            Wc = C['wrist']
            want = np.array([max(-Wc['max'], min(Wc['max'], -st['v'][1]*Wc['flex'])), max(-Wc['max'], min(Wc['max'], st['v'][0]*k*Wc['side']))])
            st['fv'] += ((want - st['f']) * (Wc['spring']**2) - st['fv'] * (2*Wc['damping']*Wc['spring'])) * dt; st['f'] += st['fv'] * dt
            wrist = st['p'].copy(); d = wrist - shoulder
            dl = max(abs(a1 - a2) + 0.01, min(np.linalg.norm(d), a1 + a2 - 0.005)); axis = unit(d); wrist = shoulder + axis * dl
            po, pd, pf, _ = key_at(cfg['pole'], ph); pole = v(po * k, pd, pf)
            along = (dl*dl + a1*a1 - a2*a2) / (2*dl)
            perp = pole - axis * (pole @ axis); perp = unit(perp) if np.linalg.norm(perp) > 1e-4 else v(0, -1, 0)
            r = math.sqrt(max(0, a1*a1 - along*along)); c = shoulder + axis * along; side2 = np.cross(axis, perp)
            def elbowAt(th): return c + (perp*math.cos(th) + side2*math.sin(th)) * r
            def hidden(p):
                if p[2] > -0.05: return True
                mm = C['elbowMargin']; ex = 0.5 + 0.5*(p[0]/-p[2])/(T*ASP); ey = 0.5 - 0.5*(p[1]/-p[2])/T
                return ex < -mm or ex > 1 + mm or ey > 1 + mm
            thWant = 0
            if cfg.get('hideElbow') and not hidden(elbowAt(0)):
                for i in range(1, 19):
                    th = math.radians(10*i)
                    if hidden(elbowAt(th)): thWant = th; break
                    if hidden(elbowAt(-th)): thWant = -th; break
            st['th'] = thWant if st['th'] is None else st['th'] + (thWant - st['th']) * (1 - math.exp(-dt*25))
            elbow = elbowAt(st['th'])
            upper = Tr(shoulder) * Rot(turn_between(ch['el'] - ch['sh'], elbow - shoulder)) * Tr(-ch['sh'])
            foreR = Rot(turn_between(wr - fe, wrist - elbow))
            tw, _, _, _ = key_at(cfg['twist'], ph)
            ws = cfg.get('wristScale', 1)
            wristTurn = Rot(axis_angle([0,0,1], math.radians(roll*k*ws))) * Rot(axis_angle([1,0,0], st['f'][0]*ws)) * Rot(axis_angle([0,0,1], st['f'][1]*k*ws))
            twist = Rot(axis_angle([0,1,0], math.radians(tw*k)))
            handAt = wrist + unit(elbow - wrist) * cfg.get('handTuck', 0)
            S = 'R' if k == 1 else 'L'
            out[S] = dict(UA=upper, LA=Tr(elbow) * foreR * twist * Tr(-fe), H=Tr(handAt) * wristTurn * foreR * twist * Tr(-ch['gr']),
                          fs=fs, elbow=elbow, wrist=wrist, shoulder=shoulder)
        return out

def project(p):
    """camera-space point -> crop pixel (x, y) or None"""
    if p[2] > -0.02: return None
    x = 0.5 + 0.5 * (p[0] / -p[2]) / (T * ASP); y = 0.5 - 0.5 * (p[1] / -p[2]) / T
    return x * W_, y * H_ - CROP

def draw(pose, side, which=('UA', 'LA', 'H'), shape=(756, 1344)):
    m = np.zeros(shape, np.uint8)
    for part in which:
        cf = pose[side][part]; mesh = MESH[part + side]
        sc = v(1, pose[side]['fs'], 1) if part == 'LA' else v(1, 1, 1)
        P = [project(cf.pt(np.array(q) * sc)) for q in mesh['v']]
        for f in mesh['f']:
            pts = [P[i] for i in f]
            if any(p is None for p in pts): continue
            for j in range(1, len(pts) - 1):
                tri = np.array([pts[0], pts[j], pts[j + 1]], np.float32)
                cv2.fillConvexPoly(m, np.round(tri * 4).astype(np.int32), 255, lineType=cv2.LINE_8, shift=2)
    return m

def stats(mask):
    H, W = mask.shape; ys, xs = np.nonzero(mask)
    if len(xs) < 50: return None
    return dict(area=len(xs) / (W * H), top=ys.min() / H, cx=xs.mean() / W, left=xs.min() / W, right=xs.max() / W)

def run(cfg, stride=0.683, fps=60, strides=3, sample_from=2):
    sim = Sim(cfg); dt = 1 / fps; n = int(stride * fps * strides); rows = []
    for i in range(n):
        ph = (i * dt / stride) % 1
        pose = sim.step(ph, dt)
        if i * dt >= stride * sample_from - 1e-9:
            row = dict(ph=ph, t=i * dt, pose=pose)
            rows.append(row)
    return rows

def events(rows, side):
    """visible window (hand+forearm blob top < 0.995), peak = min top"""
    vis = []
    rows = sorted(rows, key=lambda r: (r['ph'] + (0.5 if side == 'R' else 0.0)) % 1)
    for r in rows:
        m = draw(r['pose'], side); s = stats(m)
        vis.append((r, s))
    on = [(r, s) for r, s in vis if s and s['top'] < 0.995]
    if not on: return None
    pk = min(on, key=lambda q: q[1]['top'])
    return dict(n_vis=len(on), entry=on[0][1]['cx'], peak=pk[1]['cx'], exit=on[-1][1]['cx'], top=pk[1]['top'], area=pk[1]['area'],
                ph_peak=pk[0]['ph'], vis=vis)

def parts_stats(pose, side):
    H = draw(pose, side, ('H',)); LA = draw(pose, side, ('LA',)); UA = draw(pose, side, ('UA',))
    N = H.size
    fore = (LA > 0) & ~(H > 0); upper = (UA > 0) & ~(LA > 0) & ~(H > 0)
    hs = stats(H)
    return dict(hand=(H > 0).sum() / N, fore=fore.sum() / N, upper=upper.sum() / N,
                hand_cx=hs['cx'] if hs else None, hand_top=hs['top'] if hs else None)

def report(cfg, label=''):
    rows = run(cfg); res = {}
    for side in 'RL':
        e = events(rows, side)
        pk = [r for r, s in e['vis'] if r['ph'] == e['ph_peak']][0]
        ps = parts_stats(pk['pose'], side)
        # forearm / elbow exposure over the whole visible window
        fmax = umax = 0
        for r, s in e['vis']:
            if s and s['top'] < 0.995:
                q = parts_stats(r['pose'], side); fmax = max(fmax, q['fore']); umax = max(umax, q['upper'])
        res[side] = dict(entry=e['entry'], peak=e['peak'], exit=e['exit'], top=e['top'], area=e['area'], n=e['n_vis'],
                         hand=ps['hand'], fore_pk=ps['fore'], fore_max=fmax, upper_max=umax, ph=e['ph_peak'])
    print(label)
    for s, d in res.items():
        print(f"  {s}: in {d['entry']:.3f} pk {d['peak']:.3f} out {d['exit']:.3f} top {d['top']:.3f} area {d['area']*100:.2f}% "
              f"(hand {d['hand']*100:.2f} fore {d['fore_pk']*100:.2f}) foreMax {d['fore_max']*100:.2f} elbowMax {d['upper_max']*100:.2f} vis {d['n']} ph {d['ph']:.3f}")
    return res, rows
