---
title: Speed Vault 01 — Correction Pass
tags: [dying-seouls, parkour, vaulting, animation]
---
# Speed Vault 01 — Correction Pass

> [!note] 2026-12-29 · decided
> Mohamed approved the poses for animation development only, first person option B, the speed change in the test copy, and frame 21 for this vault. The result is in [[Speed Vault 01 — Animation]]. Everything below is the record of the still poses.

[[Speed Vault 01 — Reference, Poses and Testing]] (stage 1) · [[Vaulting — Reference and pose brief]] · [[Dying Seouls Movement Checks]] · [[Vault and climb momentum review]]

**Start here:** [[Speed Vault 01 - Correction pass review.pdf]]

## Decisions, all four answered on 2026-12-29

1. Are V05, V06 and the four landing poses V06A to V06D approved?
2. First person: option A or B? Claude recommends B.
3. May ParkourClient be changed for speed, vaults only? Claude recommends yes, before animating.
4. May the run restart at sprint frame 21 after this vault? Claude recommends yes, together with 3.

## Record

- **Editor, movement, stage** — Claude, running speed vault, left hand holds, legs pass on his right. Correction of the still poses.
- **Test place** — ParkourAnim\03_SpeedVault\05_TestPlace\DyingSeouls_MovementLab_SpeedVault01_Test.rbxl
- **Rollback** — 08_Backups\DyingSeouls_MovementLab_SpeedVault01_before_correction_2026-12-29.rbxl
- **Changed in the test place** — VaultPoseKey_TESTONLY, new VaultPoseData2, new figures. All game scripts are the same as before, compared in the saved file.
- **V01 to V04** — not changed.

## Checks

Lengths in studs.

| Check | Previous | Corrected | Status |
|---|---|---|---|
| Right heel clearance | 0.06 | 0.39 in V05. Lowest on the way: heel 0.18, whole shoe 0.14 at 0.428 s | Measured on still samples. The front of the shoe is 0.01 under the 0.15 target |
| Release wrist extension | 67° | 37° at release, 0 by 0.445 s | Measured. V04 is still 51°, peak 54° just after it |
| V03 palm contact | 0 gap | 0 gap | Measured, unchanged |
| V04 palm contact | 0 gap | 0 gap | Measured, unchanged |
| Landing foot alignment | 4° out, 0.24 left | 12° out, 0.46 left, like the sprint. Sole flat | Measured. The foot stays on one spot V06 to V06C |
| Sprint phase alignment | Frame 13, up to 66° off | Frame 21, up to 17° off. V06D is sprint frame 23.3 | Measured on poses. The switch is not built |
| First-person visibility | Hand at the start, hook-like hand at the landing | A: hand at the start only. B: hand, knee, shoe, then the sprint arm | Previewed with the live V5 camera |
| Momentum loss | 25 to 45% reported | Still 25 to 46%. Proposal: 6% on a normal press, 19 to 36% on late ones | Now measured. Proposal calculated, not tested |

## A. Corrected poses

![[A - Corrected poses.jpg]]

| Pose | Time | What happens | Hip height | Left knee |
|---|---|---|---|---|
| V05 | 0.405 s | Hand lets go, fingers last, 0.03 up | going down | — |
| V06A | 0.56 s | Left shoe 0.26 over the floor | — | 30° |
| V06B | 0.59 s | Front of the shoe touches | 1.96 | 40° |
| V06 | 0.62 s | Sole flat | 1.74 | 61° |
| V06C | 0.655 s | Takes the weight, lowest | 1.65 | 70° |
| V06D | 0.73 s | Pushes off, same as sprint frame 23.3 | 1.70 | — |

![[A2 - Other views and labels.jpg]]

![[A3 - Samples between V04 and the landing.jpg]]

![[A4 - Contact close-ups.jpg]]

**Flaw found in V01 to V04, not changed:** a plain blend from V03 to V04 puts the left shoe 0.04 into the barrier at 0.28 s. The poses are fine. One timing helper fixes it when animating.

## B. First person

![[B1 - First person.jpg]]

![[B2 - First person.jpg]]

- **A** — real body, V5 camera. The screen is empty for about half a second.
- **B** — copies of the real 2.0 legs and left arm, moved forward under the eye, only for the player himself. The jump already does this for the legs. Legs cover 1 to 7% of the picture.
- **Limit** — the camera is 1 to 2 studs ahead of the body at V03 and V04. Neither option can show the palm on the barrier without moving V5.
- The B preview used temporary code. It was removed again.

Video: [[Speed Vault 01 - first person option A and B.mp4]]. Option A three times, then option B three times.

## C. Speed loss

![[Speed over time.png]]

**Exact cause.** ParkourClient moves him along a fixed path. doVault asks for 75% of the sprint speed (10.1 of 13.5) and never takes less than 0.62 s. The landing spot from vaultLanding is fixed, so a later press is a shorter path in the same time.

| Start from barrier | Speed in the vault | Loss |
|---|---|---|
| about 3.2 | 10.1 | 25% |
| 2.27 | 8.8 | 35% |
| 1.83 | 8.1 | 40% |
| 1.3 (earlier measurement) | 7.3 | 46% |
| 25° and 40° diagonal | 9.9 to 10.1 | 25 to 27% |

- 12 runs: six straight, with either foot down or in the air, and early, late and diagonal ones. Scripted keys, 60 steps a second. Every frame: [[Frame by frame.csv]]
- The loss comes in one frame and stays the same until the end.
- Roblox reports speed 0 because playPath sets it to 0 every step. He is really moving.
- Not collision, not anchoring, not the server.
- At the end one frame jumps 0.28 studs, then endMove gives back 70%, and postVault needs 0.4 s to full speed.

**Proposal, not built, needs Mohamed's separate yes.** Vaults only: land up to 1.5 studs further when the existing room and path checks pass, start and end the path at the incoming speed, leave at the incoming speed, no double step at the end. It still takes 0.62 s. Climbs, step-ups and hanging stay as they are. Under 5% is not possible with the distance and time of today.

## D. Sprint match

![[D - Sprint match.jpg]]

- **Out:** restart the run at frame 21, blend about 0.1 s. One number in MovementAnimations, now 13/30. The sprint clip is not touched.
- **In, left foot down:** works, 7 to 27° to V01.
- **In, right foot down:** doesn't work with V01, 35 to 74° in 0.05 s. It needs its own entry later, then the same V03 to V06.
- A foot is down only about half of the sprint, so the foot that comes down next has to decide.

## Not checked

- Motion. Only stills and samples between them were looked at.
- A person playing, a second player, the right-foot entry.
- Other barrier sizes in Studio. Calculated: these exact poses clear 1.05 to 1.6 deep. Deeper ones cut the legs, thinner ones miss the hand. Other heights were not tested.
- The saved test place was not opened again, because all Studio windows were in use. The saved file itself was checked.
- The 2.0 hand is one curled piece and can't lie flat.

## Files

In References\Files\Vault: [[DS_SpeedVault01_CorrectionPass.blend]] · [[poses2.json]] · [[VaultPoseData2.lua]] · [[VaultPoseKey_TESTONLY correction pass.lua]] · [[Frame by frame.csv]]

On the PC: ParkourAnim\03_SpeedVault\09_CorrectionPass. It has all stills, recordings and scripts.

In the test place, press Play. 2 = barrier, M = next corrected pose, I = earlier six, Q = body colours.
