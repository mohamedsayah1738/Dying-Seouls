# Speed Vault 02: the approved Speed Vault 01 keys, retimed, with a new free arm and a deeper landing.
from author import *
import author
from scipy.interpolate import PchipInterpolator
def arm(k,d1,d2,flex=0,twist=0): K[k]=limbset(K[k],"Right","arm",d1,d2,flex,twist)
RA={ # upper arm, forearm, wrist
 "V02":((.80,-.52,.10),(.55,.12,-.83),6),"V02R":((.80,-.55,.06),(.52,.06,-.85),6),
 "Q0":((.90,-.26,.02),(.50,.45,-.74),8),"Q0R":((.90,-.28,0),(.50,.42,-.76),8),
 "V03":((.93,-.08,-.10),(.42,.55,-.72),6),"V03R":((.93,-.08,-.10),(.42,.55,-.72),6),
 "S0":((.94,.04,-.16),(.32,.58,-.75),2),"S0R":((.94,.04,-.16),(.32,.58,-.75),2),
 "V04":((.93,.10,-.22),(.24,.55,-.80),-4),"S1":((.94,.04,-.25),(.22,.48,-.85),-8),
 "V05":((.92,-.16,-.30),(.24,.26,-.93),-14),"S2":((.88,-.34,-.30),(.26,.20,-.94),-14),
 "M1":((.72,-.62,-.30),(.26,-.22,-.94),-6),"V06A":((.52,-.84,-.16),(.10,-.56,-.82),4),"V06B":((.46,-.88,-.10),(.06,-.62,-.78),6),"V06":((.42,-.88,-.22),(.04,-.42,-.90),4)}
for k,(a,b,f) in RA.items(): arm(k,a,b,f)
def lower(k,dy,lean=0):
  v=K[k]; L=loc(v)
  if lean: L["UpperTorso"]=L["UpperTorso"]@Ro.from_euler("x",-lean,degrees=True).as_matrix(); L["Head"]=L["Head"]@Ro.from_euler("x",lean*.7,degrees=True).as_matrix()
  v=fk(L,hipmid(v)+A(0,dy,0)); plantfoot(v,"Left",FX,FZ,0,FY); K[k]=v
lower("V06",-.05,2); lower("V06C",-.13,4)
TK["L"],TK["R"]=track(NL),track(NR)
import trans; trans.T_,trans.H_,trans.Q_=TK["L"]
OLD=[.02,.13,.23,.32,.405,.445,.505,.56,.59,.62,.655,.73]
NEW=[.02,.115,.198,.272,.345,.382,.470,.585,.630,.660,.705,.790]
W=PchipInterpolator(NEW,OLD); W_=PchipInterpolator(OLD,NEW)
def pose4(t,side="L"): return pose3(float(W(t)),side)
V2=12.9
def rz2(t): return 3.10-V2*t
def rz0(t): return 2.95-6.46*t/.62 if t<=.62 else -3.51-9.5*(t-.62)
if __name__=="__main__":
  import cv2
  rows=[]
  for V_ in("side","rear","front"):
    ims=[]
    for t in [.02,.115,.16,.198,.235,.272,.31,.345,.382,.43,.47,.53,.585,.63,.66,.705,.79]:
      try: im=view(pose4(t),V_,150,170)
      except Exception as e: im=np.zeros((170,150,3),np.uint8)
      cv2.putText(im,"%.3f"%t,(4,14),0,.42,(0,0,200),1); ims.append(im)
    rows.append(np.hstack(ims[:9])); rows.append(np.hstack(ims[8:]))
  cv2.imwrite("a2.jpg",np.vstack(rows))
