# Searchables — Seochon medicine cabinet
Local preview only, awaiting owner review. No changes to the game or V6. No item definitions, loot logic or interactive scripts.

![[Cabinet01StudioReview.jpg]]

The ivory 구급함 has a teal frame, left hinge, two fixed shelves and recessed pull. Closed, open with two removable placeholders, and looted with the door left open. Studio uses local Parts from the Blender dimensions. Blender has beveled edges. Bake wear into textures and simplify collision before production. Cabinet measures 2.10 × 2.40 studs across the wall. Leave room to the left and in front for the 118° swing. The Studio check sampled each degree after adjusting shelf and latch clearance. Only hinge and seal contacts remained.

[Studio review](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Bench.rbxlx) · [Blender source](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Seochon_Cabinet.blend)

## Future supply crate
Owner suggested the South Korean flag on the lid or beside 구호물자. Prefer a small accurate Taegeukgi next to the name, separate from letters and latches, so it remains visible with the lid raised. Review before implementation.
## Hinge and frame wear
Studio preview revised across all three states. Preserved white door wear, added rust around hinge pins, chips on the teal frame and cross, and a small dried blood streak beside the pull. Keep this as a variant for review. Blender source is Seochon_Worn.blend. Local Studio preview only. Bake these details into textures before multiplying instances across the map.

![[Cabinet01HingeWear.jpg]]

## Side panel variant
The owner meant the broad blue side faces. Added three diagonal claw gouges on the hinge side and flaked paint along both side panels. Kept the earlier detailing. Studio Bench.rbxlx and Seochon_Scratched.blend are local review copies. Reserve this distinctive pattern for selected cabinets.
![[Cabinet01SideWear.jpg]]

## Knock to release · reference only
[TheRealCheatCC · Dying Light Story Mission 01 — Awakening · 12:15](https://www.youtube.com/watch?v=Yin2-Q13Kv0&t=735s), 2015 first-person footage. Public visual reference only. Sampled player frames, muted 1x replay, no continuous visual assessment. Exact build, recording fps, mirroring and edit history unknown.
At roughly 12:16.2 the left fist enters high on the left, travels down toward the knob area by 12:16.38 and rebounds out by 12:16.5. Door swings right on right hinges and interior is exposed by 12:16.8. Separate open hand reaches for gauze around 12:17.8. Contact surface obscured. No sustained handle pull.
Proposed adaptation for our left hinges and right latch — right fist, short downward outside-edge knock by the latch, retract immediately out of the door arc. Leftward swing to the existing 118 degree stop. Preserve the teal finish, wear and hardware. Test door sweep, hand clearance and visible contact in both perspectives. No animation or game changes yet.

## CabinetKnock01 · Static pose review pending
[Review all five poses](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/KnockReview.html) · [Blender](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/CabinetKnock01.blend) · [Isolated Studio file](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/CabinetKnock01.rbxlx)

K01 ready → K02 raise → K03 right hand at steel pull → K04 recoil at 14° → K05 clear at 118°. Mirrored the reference knock for our left hinges. Exact striking surface is an interpretation. Stationary feet throughout. No pickup or animation.
Blender mesh checks found only the intended hand contact at K03. Checked door clearance against fixed K04 and K05 at one-degree intervals across their respective arcs. Transitions and gameplay camera remain unverified. Studio opened the isolated file according to its log. Studio and desktop connectors were unavailable for live Play verification. In Play use R for orientation, 1–5 for poses, Q for review labels and V for views. Check the contact and recoil in Studio before proceeding. Await owner pose decision. No shared place changes.

## CabinetKnock02 · Neutral wrist, Blender stills only
Owner rejected K02 of CabinetKnock01 for the snapped hand appearance. Do not implement that version. Keep the standard standing hand shape and hit with its lower edge. [New stills](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Heel02/NeutralReview.html) use the ready pose forearm twist setting throughout. Fixed pose checks show right hand to pull contact only at K03. No motion, Studio edits or integration. Pending visual review.

## CabinetKnock03 · Animated lab review
Owner approved the CabinetKnock02 stills for animation only. [First and third person 1×](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Cabinet03_1x.mp4) · [test](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/CabinetKnock03.rbxlx) · [Blender](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Heel02/CabinetKnock03.blend) · [labeled](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/debug.mp4) · [side ⅓×](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Side_ThirdSpeed.mp4).
60 Hz pose bake. Raise 18–40, bottom of right hand at pull 49, withdraw by 62, door clear at 89, end 120. Resting hand retained. Adjusted shoulder around the strike to avoid chest overlap. Blender sampled every frame, only pull contact on 49. Studio isolated 2.0 local preview with E replay, Q labels, V camera cycle, 3 contact, R rig check. Reopened and recorded, then corrected obstruction in the front diagnostic view only and retested. Front close projection crops extremities. Separate first-person review camera at 80 degrees. Clean recordings align by impact near 1.1 s. Compared sampled frames, no continuous visual sign-off. No free approach, other players, V5 controller integration or pickup tested. Previous stills remain separate for rollback. No shared edits or publish.

## CabinetKnock04 · Final correction in isolated copy
[Timed Studio replay](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Knock04/Cabinet04_Studio_1x.mp4) · [60 Hz Blender render](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Knock04/Cabinet04_1x.mp4) · [Studio](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/CabinetKnock04.rbxlx)
Kept 03 as rollback. Exact frame 49 pose copied from 03. Preparation 24–41, strike 41–49, recoil to 58, door reaches 118 degrees at 81 and settles by 91. At frame 51 the hand has moved 0.62 studs from contact vs 0.47 previously. Sampled Blender collision check showed only hand to pull at 49. Studio running at about 4 fps. Recorded 37 indexed Studio poses per camera through active motion and assembled at authored timing, with static lead and tail. No continuous live visual sign-off. Review rig only, no integration.

### CabinetKnock04 · Continuous Studio capture
[First and third person at 1×](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Knock04/Cabinet04_Live_1x.mp4) · [Side at one-third speed](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Knock04/LiveSideSlow.mp4) · [Labelled rig](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Cabinet01/Knock04/Live11.mp4)
Same isolated review file and frame 49 contact. Four live Studio runs at roughly 60 fps. Separate clean takes aligned on impact at 30 fps, repeated three times in 7.30 s. Checked sampled frames including strike and release, plus full video decode. Continuous visual playback judgement outstanding. Fixed review cameras and rig only. No V5 gameplay test, animation change, integration or approval.
