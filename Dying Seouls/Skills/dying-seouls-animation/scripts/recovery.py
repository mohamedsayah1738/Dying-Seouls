"""Offline motion screen for the warm limb silhouettes in LV01 film 06.
No network. Reads the original capture. Does not edit any media.
Designed for this single uniform blue scene and warm body material only.
"""
import subprocess
from pathlib import Path

ROOT=Path.home()/'Documents/ChatGPT/DyingSeouls/AnimationQuality'
VIDEO=Path.home()/'Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/03_Recordings/LV01 Final Video 06 - Clean gameplay, first person.mp4'
DECODER=ROOT.parent/'ArmReview/lib/imageio_ffmpeg/binaries/ffmpeg-win-x86_64-v9.0.2.exe'
W,H=392,192
def largest(mask):
    best=set()
    while mask:
        seed=mask.pop()
        q=[seed]
        region={seed}
        for v in q:
            for w in (v-W,v+W,v-1 if v%W else v,v+1 if (v+1)%W else v):
                if w in mask:
                    region.add(w)
                    mask.remove(w)
                    q.append(w)
        if len(region)>len(best): best=region
    return best
def scan(video):
    # Source has constant 30 FPS, 1568 x 768. Preserve all frames, quarter scale by area.
    proc=subprocess.Popen([str(DECODER),'-nostdin','-v','error','-i',str(video),'-an','-vf','scale=392:192:flags=area','-pix_fmt','rgb24','-fps_mode','passthrough','-f','rawvideo','pipe:1'],stdout=subprocess.PIPE)
    prev=None
    count=0
    while frame:=proc.stdout.read(W*H*3):
        if len(frame)!=W*H*3: raise ValueError('Truncated frame')
        mask=set()
        for i in range(W*int(H*.4),W*H):
            r,g,b=frame[i*3:i*3+3]
            if r>90 and r-b>16 and r-g>7 and g>=b-2: mask.add(i)
        mask=largest(mask)
        if mask:
            y=min(mask)//W
            xs=[p%W for p in mask]
            x=sum(xs)/len(xs)
            bounds=[min(xs),max(xs),y,max(mask)//W]
        else: x=-1; bounds=['']*4
        overlap=len(mask & last)/max(1,len(mask | last)) if prev else 0
        # Mean absolute change in the green channel across the background strip.
        bg=range(3*(W*29)+1,3*(W*73),3)
        delta=sum(abs(prev[i]-frame[i]) for i in bg)/len(bg) if prev else 0
        yield [count,round(count/30,4),len(mask),round(x,2),*bounds,round(overlap,4),round(delta,3)]
        prev,last=frame,mask
        count+=1
    if proc.wait() or count!=445: raise ValueError('Decoder or capture mismatch')
