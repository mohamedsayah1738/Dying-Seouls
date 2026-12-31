---
title: Safety Vault 02 — Reference, Poses and Testing
tags: [dying-seouls, parkour, vaulting, animation]
---
# Safety Vault 02 — Reference, Poses and Testing

> [!important] 2026-12-30 · stage 1 done, awaiting pose approval
> Movement 02, safety vault, ten still poses, candidate safetyvault02-poses1. Nothing is animated, no control was changed. Only in the isolated Movement Lab copy.
> Assignment: "Do not animate yet. Do not change movement controllers. Do not integrate anything. Do not start another movement. Stop after the static pose review and wait for my approval."

[[Parkour Animation — Master Development Tracker]] · [[Low Vault 01 — Reference, Poses and Testing]] · [[Speed Vault 02 — Final Correction Pass]] · [[Dying Seouls Movement Checks]] · [[Dying Seouls Animation Skill]]

Everything on paper: [[Safety Vault 02 - Pose review.pdf]]

## Mohamed decides

1. **The ten poses.** Approve them, or name the pose and what to change.
2. **Animating by hand.** No free R15 clip that fits was found. The LAAS motion capture has a safety vault, but no license is stated. Not downloaded.
3. **First person.** After the hand goes down, almost none of his body is on screen. Leave it clear, or show the free leg about 1.9 studs further forward in his own view only.

## The move

Left hand on the top, right shoe on the top, left leg goes through between them, left foot lands. The top shoe leaves first, the hand leaves last. Right hand and left shoe is the mirrored version, also posed.

![[Safety02 sheet 2 - Clean.jpg]]

![[Safety02 sheet 1 - Labeled.jpg]]

![[Safety02 sheet 9 - Next to the filmed vault.jpg]]

![[Safety02 sheet 3 - SV04 and SV05 with all names.jpg]]

![[Safety02 sheet 4 - From above, hand and shoe.jpg]]

![[Safety02 sheet 5a - Contacts.jpg]]

![[Safety02 sheet 5b - Contacts.jpg]]

![[Safety02 sheet 6a - First person.jpg]]

![[Safety02 sheet 6b - First person.jpg]]

![[Safety02 sheet 6c - First person idea.jpg]]

![[Safety02 sheet 7 - Right hand version.jpg]]

Left and right check: ![[Safety02 sheet 0a - Left and right proof, Studio.jpg]]

![[Safety02 sheet 0b - Left and right proof, Blender and clean.jpg]]

Blender, offline renders and not Studio: ![[Safety02 sheet 8 - Blender.jpg]]

## Pose by pose

Studs. Barrier 3 high, 1.4 deep.

| Pose | What happens | Hips up / to the front | Holding him |
|---|---|---|---|
| SV01 | Real walk frame, left foot forward | 1.82 / 3.30 before | Left foot |
| SV02 | Left knee bends, takes the weight | 1.62 / 2.32 before | Left foot flat |
| SV03A | Left hand down, toe still pushes | 2.28 / 1.40 before | Palm and left toe |
| SV03B | Toe has left, short hop | 3.33 / 0.95 before | Left hand |
| SV04 | Right shoe flat on the top | 3.89 / 0.36 before | Left hand, right shoe |
| SV05 | Left leg goes through | 4.16 / 0.12 past | Left hand, right shoe |
| SV06A | Left leg reaches down, right heel lifts | 3.85 / 1.34 past | Fingers, right toe |
| SV06B | Shoe has left, hand is last | 3.21 / 1.78 past | Left fingers |
| SV07 | Left foot lands, knee bends | 1.68 / 2.66 past | Left foot flat |
| SV08 | Close to a real walk frame | 1.87 / 3.74 past | Left toe |

SV03 and SV06 are split because the support changes inside them.

## Today's system

| Question | Answer | How known |
|---|---|---|
| Safety vault state or script | None | Inspected |
| What plays instead | Walking: Low Vault 01, if it refuses the older arc vault. Sprint held and above 6.8 studs a second: Speed Vault 02 | Inspected |
| Walking at this barrier, Space at 2.69 | 1.40 s, speed 4.8, lowest 3.5, back to 4.8 | Measured, one run |
| Root path | Pelvis part up to 4.37 today, the poses need 4.43 | Measured |
| Limits in the code | Vault up to 4.2 high and 3.6 deep, reach 3.4, landing check 1.8 behind the back edge with 5 headroom | Inspected |
| Who controls it | ParkourClient (choice, root path, camera), LowVault01Final, MovementAnimations, PosePlayer, LowVaultFPFinal (own view) | Inspected |

**Proposed routing, not made:** walking or late presses where the other vaults have too little room. Needs a top about 1.2 deep and 2.7 wide, and floor to about 3.7 behind the front of the barrier. Rail, wall right behind or no room to the side: keep what the game does today.

## How sure

- **Observed** — the order of hand and feet, frame by frame from the video at about 30 frames a second. One repetition: hand down about 14.40 s, floor foot leaves 14.48, shoe on top 14.68, leg through 14.82 to 15.02, top shoe leaves 15.22, landing 15.42, hand leaves 15.55. Another repetition in the video goes the other way with right hand and left foot.
- **Measured** — all distances, on the real mesh in still poses. Palm on the top within 0.001, sole within 0.004. SV05 gaps: shoe to hand 0.18, shin to forearm 0.25, shoe to shoe 0.27, shoe over the top 0.11.
- **Inferred** — hand to landing about 1 second, so about 4.0 studs a second over our distance. How much he sinks before and after.
- **Unknown** — whether it looks heavy and natural at normal speed. Continuous playback can't be watched by Claude.
- **Untested** — everything that moves.

Sources: [MovNat, tripod vault](https://movnat.com/the-tripod-vault-the-easiest-and-safest-vault/) · [the video in it, Strength + Flow Fitness](https://www.youtube.com/watch?v=SNCjx7YLP3A) · [LAAS parkour motion capture](https://gepettoweb.laas.fr/parkour/). No Last Sunrise clip in our notes shows a vault with a hand and a foot on top.

## Not good yet

- The barrier is chest high for this body, in the video the box is about hip high. The hips have to rise 2.3 studs.
- Chest and thighs overlap up to 0.36 in SV05 and 0.29 in SV04. The 2.0 body can't fold further without it. Needs Mohamed's OK as an exception.
- Left wrist bends up to 72 degrees in SV06A.
- SV05 is tight.
- SV08: right hand up to 0.08 away from the real walk frame.
- On a rail 0.5 deep only about 42% of the sole has support.

## Exceptions for the movement tests

- The right heel may lift while the toe stays at the same spot, SV05 to SV06A.
- The palm may roll onto the fingers from SV06A on. The finger contact stays.
- The left heel may lift in SV03A and SV08. The toe stays.

Limits: palm drift 0.02, supporting shoe 0.03, landing foot 0.03, palm gap or depth 0.02.

## Validation

Own profile, not the low vault one: ParkourAnim\05_SafetyVault\09_Validation\safetyvault02_profile.json. Unpack protected.zip next to it, then run scripts/validate.py --profile.

Result now: **INCOMPLETE**. 65 script files match the baseline. 21 motion cases are missing, because nothing is animated. That is expected and is not a pass.

| Case | Status |
|---|---|
| Normal, early, late, very close | open |
| Left foot, right foot, both angles, straight | open |
| 2 high, 3 deep, rail, wall beside, short landing, blocked landing | open |
| Walk on, hold sprint, let go halfway, three in a row | open |
| First to third person switch, no stamina, 30 frames a second | open |

Files: [[Safety Vault 02 - Static measurements.csv]] · [[Safety Vault 02 - Test matrix.csv]]

## Record

- **Candidate ID** — safetyvault02-poses1
- **Date, editor, stage** — 2026-12-30, Claude, stage 1, still poses
- **Place** — ParkourAnim\05_SafetyVault\05_TestPlace\DyingSeouls_MovementLab_SafetyVault02_Test.rbxl, md5 87782fa8a6e3ffb5434e4a4322403831
- **Where in it** — Workspace, SAFETYVAULT_POSE_REVIEW. Labeled in front, clean behind, then the mirrored ones
- **Rollback** — 05_SafetyVault\08_Backups\DyingSeouls_MovementLab_SafetyVault02_baseline_2026-12-30.rbxl, md5 051b8731a90e5e0bb7e14650b61a9bcf, same as lowvault01-final1
- **Blender** — 05_SafetyVault\04_Blender\DS_SafetyVault02_Poses.blend, md5 3bc6ce44908493a5f83eeada2468c244. Copy: [[DS_SafetyVault02_Poses.blend]]
- **Scripts** — new: SafetyVaultPoseData, only numbers, nothing reads it. The other 112 are the same. Copy: [[SafetyVaultPoseData.lua]]
- **Reopened once** — yes. All figures match the data within 0.0008. The console showed no script errors in Edit
- **Blender against the data** — largest difference 0.000002
- **Mohamed's decision** — none yet
