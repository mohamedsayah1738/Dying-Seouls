---
title: Low Vault 01 — Reference, Poses and Testing
tags: [dying-seouls, parkour, vaulting, animation]
---
# Low Vault 01 — Reference, Poses and Testing

> [!important] 2026-12-30 · final corrections done, awaiting final visual review
> Movement 01, walking and low-speed vault, candidate lowvault01-final1. Only in the isolated Movement Lab copy. Not in the main game, nothing published. The next movement is not started.
> Mohamed, 2026-12-30: "You are authorized to proceed with animating Low Vault 01 using the nine Version 2 poses as your foundation." and "Nothing is approved for integration into the main game."

[[Parkour Animation — Master Development Tracker]] · [[Vaulting — Reference and pose brief]] · [[Speed Vault 02 — Final Correction Pass]] · [[Dying Seouls Movement Checks]] · [[Character Animation — Rig Labeling and Debug Standard]]

## Final corrections

On paper: [[Low Vault 01 - Final correction review.pdf]]

![[LV01 Final Video 02 - Late press before and after.mp4]]

More: [[LV01 Final Video 01 - Normal vault preserved.mp4]] · [[LV01 Final Video 03 - First person before and after.mp4]] · [[LV01 Final Video 04 - Contact and hips SLOW MOTION 0.25x.mp4]] · [[LV01 Final Video 05 - 30 and 60 frames a second.mp4]] · [[LV01 Final Video 06 - Clean gameplay, first person.mp4]] · [[LV01 Final Video 06b - Clean gameplay, third person.mp4]]

![[LV01 Final sheet 2 - Late press before and after.jpg]]

![[LV01 Final - Hip hitch before and after, 0.20 to 0.50 s.png]]

### Record

- **Candidate ID** — lowvault01-final1
- **Date, editor, stage** — 2026-12-30, Claude, final correction pass, awaiting final visual review
- **Asked by** — the assignment "LOW VAULT 01 — FINAL CORRECTION PASS": four corrections, "Nothing is authorized for integration into the main game."
- **Place** — ParkourAnim\04_LowVault\05_TestPlace\DyingSeouls_MovementLab_LowVault01_Final.rbxl, md5 051b8731a90e5e0bb7e14650b61a9bcf
- **Rollback** — while playing, N switches between A lowvault01-anim1 and B lowvault01-final1. For good, DyingSeouls_MovementLab_LowVault01_Animated.rbxl in the same folder, untouched, md5 d544ef2219fefbc37e279af381cafa0b
- **Blender source** — ParkourAnim\04_LowVault\11_FinalCorrection\01_Blender\DS_LowVault01_Final.blend. Frames 1 to 135 left foot, 201 to 335 right foot, 400 left and right check, from 501 a late press
- **Scripts** — new: LowVault01Final, LowVault01FinalData, LowVaultFPFinal. Changed: ParkourClient, MovementAnimations, PosePlayer, LowVaultKey_TESTONLY. The other 105 are the same. Copies and differences in 11_FinalCorrection\02_Scripts
- **Reopened once** — yes. Vaults in first and third person, N switches, labels on by default, no script errors
- **Mohamed's decision** — none yet

### The four causes

1. **Late press** — the plan always allowed at least 0.24 s for the reach, so the vault started at the same early moment however close he was. Inside about 1.7 he had to stand and wait. Now it starts further into the vault when there is less room.
2. **30 frames a second** — he was placed before the physics step and gravity still pulled him down before the picture was drawn, 0.013 at 60 frames and 0.046 at 30. After the landing he was put back a frame. Now he is held while the vault has him, and the walk takes over with the full step.
3. **Hip hitch** — self.sink pulled the body down by up to 0.16 in the middle of the push. Removed, the heel lifts instead.
4. **Trailing foot** — the lower leg folded inward under the other thigh, for 16 to 17 frames. It now goes a little wider round behind it.

### Measured in Studio, 3 high, 1.4 deep, both feet

| | Before | Final |
|---|---|---|
| Slowest, pressed 2.5 to 3.0 away | 3.27 to 3.50 | 3.30 to 3.54 |
| Slowest, 1.8 to 2.4 | 1.44 to 1.93 | 2.98 to 3.39 |
| Slowest, 1.4 to 1.8 | 0.47 to 0.56 | 1.99 to 2.95 |
| Slowest, 1.1 to 1.4 | 0.00 to 0.20 | 1.14 to 1.70 |
| Palm against the top, 60 / 30 frames | 0.013 / 0.052 inside | 0.002 / 0.002 above |
| Forearm inside, 60 / 30, pressed 1.4 or more away | 0.044 / 0.063 | 0.012 / 0.000 |
| Landing foot moves, 60 / 30 | 0.041 / 0.095 | 0.020 / 0.020 |
| Hips drop before the push-off | 0.127 | 0 |
| Trailing foot in the other leg | 0.34 | 0.055 |
| Normal vault: time, highest hips | 1.45 s, 3.879 | 1.43 to 1.45 s, 3.916 |

Worst values, not averages. All runs, tests and the other movements: 11_FinalCorrection\04_Measurements.

### Not perfect

- Pressed closer than about 1.4: forearm up to 0.09, pushing thigh 0.08, hips 0.05 and chest 0.04 into the front for a few frames. There is no room for the vault there, not forced further. Something for movement 02.
- Pressed at 1.43 to 1.45: chest 0.05 into the edge for up to 0.07 s, a little more than before.
- Wall right beside the lane: a hand or shoe swings about 0.5 into it, as before.
- 40 degree approach, or Shift already held at the landing: landing foot moves 0.034 to 0.036 in one frame.
- 3 deep: front shoe clears by 0.143, not 0.15.

### Not tested

Above 60 frames a second, second player, real map, controller. The floating name tags did not show in Claude's Studio captures, colors and letters did. Claude saw single frames and numbers, not the video playing: fluidity, weight, first person comfort and physical credibility are unrated.

---

## Stage 2, the animation

On paper: [[Low Vault 01 - Animation review.pdf]]

![[LV01 Video 01 - Main comparison.mp4]]

More: [[LV01 Video 02 - Third person side.mp4]] · [[LV01 Video 03 - Rear and front.mp4]] · [[LV01 Video 04 - First person gameplay.mp4]] · [[LV01 Video 05 - Contact inspection SLOW MOTION.mp4]] · [[LV01 Video 06 - Labeled avatar.mp4]] · [[LV01 Video 07 - Obstacles and momentum.mp4]]

![[LV01 anim sheet 1 - Before and after, side.jpg]]

![[LV01 Speed and pelvis height.png]]

### Record

- **Candidate ID** — lowvault01-anim1
- **Date, editor, stage** — 2026-12-30, Claude, stage 2, awaiting animation review
- **Place** — ParkourAnim\04_LowVault\05_TestPlace\DyingSeouls_MovementLab_LowVault01_Animated.rbxl
- **Rollback** — DyingSeouls_MovementLab_LowVault01_Test.rbxl in the same folder, untouched, md5 1f4ac1fbf5ad7a1ef4f495c049d39853. While playing: N switches between A earlier vault and B Low Vault 01.
- **Blender source** — ParkourAnim\04_LowVault\04_Blender\DS_LowVault01_Animated.blend. Frames 1 to 135 left foot, 201 to 335 right foot, 400 left and right check.
- **Scripts** — new: LowVault01, LowVault01Data, LowVaultFP, LowVaultKey_TESTONLY. Lines added in ParkourClient, MovementAnimations, PosePlayer. The other 102 are the same. Copies and differences in 06_Scripts\Animation.
- **Reopened once** — yes. The saved file plays Low Vault 01 in first and third person and N brings the earlier vault back. No script errors.
- **Mohamed's decision** — four corrections asked for on 2026-12-30: late press, contact at 30 frames, hip hitch, trailing foot

### Measured in Studio, 3 high, 1.4 deep, 60 frames a second

| | |
|---|---|
| Time, ground covered | 1.40 to 1.43 s, 5.8 to 6.1 |
| Speed in, hand down, slowest, landing, out | 4.8, 4.1, 3.5, 4.8, 4.8 |
| Highest hips | 3.88 |
| Palm | drift 0.001, 0.013 into to 0.001 above the top |
| Forearm | grazes the edge by up to 0.011 |
| Elbow | bends to about 90 to 100 degrees, opens to 20 |
| Shoes over the edge | leading 0.14 to 0.15, trailing 0.12 to 0.18, target was 0.15 |
| Takeoff toe, landing foot | drift 0.001 and 0.02 |
| First person | no limb for 0.07 s at most on straight runs |

All runs: LV01 Contact and timing measurements.csv, LV01 Test results.csv and LV01 Protected movements, candidate against rollback.csv in 08_Measurements.

### Not perfect yet, see the final corrections above

- Pressed under about 1.5 studs from the barrier: he nearly stops, chest up to 0.14 and pushing thigh up to 0.17 into the front for a moment. Pressed at 1.8 to 2.4 he slows to 1.4 to 3.1 first.
- 30 frames a second: palm and forearm sink 0.05, landing foot shifts 0.08.
- Trailing foot passes 0.32 into the other thigh. Written here first as 2 to 3 frames, it was 16 to 17.
- 1.5 high: pushing thigh 0.07 into the edge. 3 deep: forearm 0.05, hand lets go early.
- Hips drop 0.1 for one frame before the left toe leaves, when that toe is far from the barrier.
- 4 high and too little floor behind still play the earlier vault. Movements 03 and 02.

### Not tested

In this stage: ledge shuffle, above 60 frames a second, second player, real map, controller. Speed Vault 01 not played, script unchanged. The shuffle and Speed Vault 01 were played in the final pass. The hair fix after changing the view in the crossing was not filmed again. Claude saw single frames and numbers, not the video playing, so how it feels in motion is unrated.

---

# Stage 1, the poses

## Look at

On paper: [[Low Vault 01 - Pose review.pdf]]

On the phone: [[Low Vault 01 - Phone view side.jpg]] · [[Low Vault 01 - Phone view front.jpg]]

![[LV01 sheet 1 - Labeled.jpg]]

![[LV01 sheet 2 - Clean.jpg]]

![[LV01 sheet 3 - Now and proposed.jpg]]

The vault that is in the game now, 1. right side, 2. left side, 3. behind, 4. first person:

![[Low Vault 01 - Current walking vault.mp4]]

## Decisions

**Open:** the nine poses. Mohamed, 2026-12-29, away from his desktop: "I can't approve the proposals because I can't see them right now" and "I'm not going to approve anything yet. But just continue what you're doing."

**Yes from Mohamed, 2026-12-29** ("For everything else, I say yes"):

1. **Technique** — one hand, right leg over, then left leg, no foot on top. A foot on top is the safety vault, movement 02.
2. **Posing by hand** — allowed between the real walk frames. No fitting free motion capture was found.
3. **Pace** — the walking vault, and only that one, may get its own speed and lift. Not changed yet, that belongs to stage 2.
4. **Other foot** — right foot in front is mirrored, right hand on the wall.

## Version 2, what changed

- LV-04: forearm out of the edge, from 0.03 inside to 0.03 clear. Elbow 102° instead of 107°. Left toe back on its spot.
- All nine poses mirrored for the right foot in front: [[LV01 sheet 7 - Right foot in front.jpg]]
- LV-04, 05A and 05B on 2 high, 1.5 high and 0.5 deep: [[LV01 sheet 8 - Other barriers.jpg]]

## Record

- **Candidate ID** — lowvault01, poses version 2
- **Date, editor, stage** — 2026-12-29, Claude, stage 1, awaiting pose approval
- **Test copy** — ParkourAnim\04_LowVault\05_TestPlace\DyingSeouls_MovementLab_LowVault01_Test.rbxl (md5 1f4ac1fbf5ad7a1ef4f495c049d39853)
- **Baseline and rollback** — ParkourAnim\03_SpeedVault\05_TestPlace\DyingSeouls_MovementLab_SpeedVault02_Test.rbxl. Unchanged, md5 7783f5134afe9cc07d3d5afab86277e9.
- **Blender source** — [[DS_LowVault01_Poses.blend]], also in ParkourAnim\04_LowVault\04_Blender. Frames 10 to 90 are the poses, 100 is the left and right check, 110 to 190 the mirrored poses. The other barriers are not in it.
- **Pose data** — [[LowVaultPoseData.lua]]. In the test copy: ReplicatedStorage.Development. Nothing in the game reads it.
- **In the test copy** — Workspace.LOWVAULT_POSE_REVIEW. Nine labeled figures in front, the same nine clean behind, plus the check figure at the end of each row. Workspace.LOWVAULT_POSE_REVIEW_MORE has the mirrored poses and the other barriers.
- **Changed scripts** — none. All 104 scripts are the same as in the Speed Vault 02 copy. LowVaultPoseData is the only new one.
- **Reopened once** — yes, version 1. Version 2 was saved and the saved file checked, not reopened. Figures match the pose data to 0.001 studs. Left in edit mode.
- **Labels** — left hand up and right knee up, front and behind, in Blender and Studio: [[LV01 sheet 0 - Left and right proof.jpg]]
- **Mohamed's decision** — none yet

## Poses

Lengths in studs. Barrier 3 high, 1.4 deep. Distance is from the hips to the front of the barrier.

| Pose | What happens | Hips up | Distance | Touching | Evidence |
|---|---|---|---|---|---|
| LV-01 Stride choice | Normal walk, left foot in front | 1.82 | 3.30 before | Left foot flat | Measured, frame of the walk in the game |
| LV-02 Preparation | Hips sink 0.12 | 1.70 | 2.25 before | Left foot flat. Hand 0.20 from the wall | Worked out from descriptions |
| LV-03 Reach | Left hand reaches, right knee starts up | 1.88 | 1.72 before | Left toe. Palm 0.16 above the top | Hand seen in DL1. Legs worked out |
| LV-04 Load | Hand takes weight, toe still pushes | 2.28 | 1.34 before | Palm flat and left toe | Worked out. No game footage shows both |
| LV-05A Cross | Right leg over, left leg trails | 3.58 | 0.55 before | Palm. Right shoe 0.14 over | Described for slow one-hand vaults |
| LV-05B Cross | Left leg follows, shoulder over the hand | 3.72 | 0.55 past | Palm. Shoes 0.19 and 0.26 over | Described |
| LV-06 Release | Hand lets go, right leg reaches down | 2.72 | 1.98 past | Nothing. Hand 0.06 off | Hand seen in DL1. Legs worked out |
| LV-07A Exit | Right foot takes the first step | 1.70 | 2.72 past | Right foot flat | Worked out |
| LV-07B Exit | Normal walk again | 1.87 | 3.73 past | Right toe at the same spot as in 07A, left heel | Measured, frame of the walk in the game |

Touch points up close: [[LV01 sheet 4 - Contacts.jpg]] · Blender: [[LV01 sheet 5 - Blender.jpg]] · Sunset, two poses only: [[LV01 sheet 6 - Sunset.jpg]]

## The vault in the game now, measured

- Speed goes from 4.8 to 7.0 studs a second in one frame, stays there 0.75 to 0.88 s, then drops back in one frame. On a 3 deep barrier 8.7.
- Both feet leave the floor in the first frame, left foot 0.33 up. No push, no dip of the hips.
- Left palm 0.32 inside the top, forearm 0.20. Shoes 0.07 to 0.42 inside the front edge, worst when pressed close.
- Hips reach 5.0, which is 2.0 above the top. Both feet together. Arms thrown forward.
- Both feet still 0.15 to 0.7 above the floor when it ends.
- The view looks 28° down and rolls 6°. That is the current camera rule, protected, only noted.
- Same vault at 1.5, 2 and 4 high, 0.5 and 3 deep, at 25° and with the keys released. With the keys released he stands still after it.

**Where it starts and ends.** Walking, or sprint pressed 0.03 s before Space, gives this vault. Sprint pressed 0.06 s before Space gives the speed vault at 6.9. The switch is at 6.8. There is no jog, the speeds between last about 0.07 s. 1.5 high and 8 deep gives the step-up. 1.0 high gives a normal jump. A wall right behind gives no vault.

All numbers: [[Low Vault 01 - Measurements.csv]]

## Needs a change in the movement code

The code moves him at 7.0 and lifts him from the first frame. With that no foot can push and no hip can dip, whatever is animated. At walking speed the same way would take about 1.3 s. The smallest fix is a pace and lift for the walking vault only. **Allowed by Mohamed on 2026-12-29, not made yet.**

## Not perfect yet

- LV-04: elbow bent 102°, a lot for these arms.
- LV-05B: left thigh, shin and shirt overlap by up to 0.33. The speed vault has about the same.
- The left toe wanders up to 0.08 between LV-02 and LV-04. Lock it when animating.
- First person: no limb on screen in LV-05A, only a bit of the right hand in LV-05B and LV-06.

## Not done or not tested

- 4 high, 3 deep and an angle are not posed.
- The right-foot version is a mirror. A try to compare it with the real right-foot walk frame gave no usable walk, so that check is open for stage 2.
- No timing. It depends on the new speed and lift.
- Last two steps before against first two steps after: only the two walk frames are matched. The rest needs motion.
- First person stills use a camera placed by the measured V5 rule. Close, not exact.
- "Now" and "proposed" were filmed with similar, not identical, cameras.
- Sunset light only on LV-04 and LV-05B.
- No second player, no real map.

## Sources

- **Dying Light 1, low-broken-wall.mp4** — pre-alpha, 30 fps, looked at 10 frames a second. Slow approach, left hand in at about 2.1 to 2.3 s, gone after about 2.4 s. No feet, no legs, no proof of weight on the hand.
- **Last Sunrise** — no walking vault in our footage. All of them are running.
- [MovNat, guide to vaulting](https://www.movnat.com/definitive-guide-to-vaulting/), Wikipedia "Vault (urban movement)" and the Mocaponline parkour guide — order of the legs, foot on top in slow versions. No angles or times.

## For ChatGPT's review

1. Does it read as a careful walking vault, or does it look like the speed vault in slow motion?
2. LV-04: does the left arm look like it takes weight?
3. LV-05A to 05B: is it clear that the legs go over one after the other?
4. One hand with no foot on top, right for 3 studs at walking pace?
5. Do the mirrored poses and the lower barriers still look like the same move?


## Independent offline validation · lowvault01-final1

No edits to the candidate. The corrected planted hip samples clear the check. Keep the recovery hand, late entry, intermittent mesh intersections and run identity open for review. Visual review and integration remain pending. See [[Animation validation — Low Vault 01 evidence]].
