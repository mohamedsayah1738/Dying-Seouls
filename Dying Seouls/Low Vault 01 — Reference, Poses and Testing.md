---
title: Low Vault 01 — Reference, Poses and Testing
tags: [dying-seouls, parkour, vaulting, animation]
---
# Low Vault 01 — Reference, Poses and Testing

> [!important] 2026-12-29 · waiting for Mohamed's pose decision
> Movement 01, walking and low-speed vault, stage 1, poses version 2. The poses are the only open decision. Nothing is animated, no game code changed, not in the main game, nothing published.

[[Parkour Animation — Master Development Tracker]] · [[Vaulting — Reference and pose brief]] · [[Speed Vault 02 — Final Correction Pass]] · [[Dying Seouls Movement Checks]] · [[Character Animation — Rig Labeling and Debug Standard]]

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
