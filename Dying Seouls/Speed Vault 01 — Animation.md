---
title: Speed Vault 01 — Animation
tags: [dying-seouls, parkour, vaulting, animation]
---
# Speed Vault 01 — Animation

> [!important] 2026-12-29 · waiting for Mohamed's review at normal speed
> The vault is animated and works in the isolated Movement Lab copy. It is not in the main game and nothing was published. Mohamed graded the still poses 8.5 out of 10. The animation has no grade yet.

> [!note] 2026-12-29, later · a slower version is next to it
> Final correction pass with a side-by-side comparison: [[Speed Vault 02 — Final Correction Pass]]. This version stays as it is, as version A and as the rollback.

[[Speed Vault 01 — Correction Pass]] (poses) · [[Speed Vault 01 — Reference, Poses and Testing]] (stage 1) · [[Vaulting — Reference and pose brief]] · [[Dying Seouls Movement Checks]]

## Watch

1. [[Speed Vault 01 - Comparison normal speed.mp4]] — Last Sunrise, existing, new. Rear, side, first person.
2. [[Speed Vault 01 - All runs normal speed.mp4]] — both feet, diagonals, early, late, barrier sizes, three in a row.
3. [[Speed Vault 01 - Slow motion contact.mp4]] — takeoff foot, hand, shoes, landing foot. A 0.2 speed replay of the recorded Studio run.

Everything on paper: [[Speed Vault 01 - Animation review.pdf]]

![[Speed Vault 01 - Comparison normal speed.mp4]]

## What Mohamed approved for this pass

- V05, V06 and V06A to V06D, for animation development only.
- First person option B.
- Changing the vault speed in ParkourClient, in the test copy.
- Run restart at frame 21, only for this vault.

## Record

- **Editor, movement, stage** — Claude, running speed vault, left hand holds, legs pass on his right. First working animation and one correction pass.
- **Test place** — ParkourAnim\03_SpeedVault\05_TestPlace\DyingSeouls_MovementLab_SpeedVault01_Animated.rbxl
- **Rollback** — DyingSeouls_MovementLab_SpeedVault01_Test.rbxl in the same folder. That is the pose copy, untouched.
- **Changed scripts** — ParkourClient, MovementAnimations, PosePlayer.
- **New scripts** — SpeedVault01, SpeedVault01Data, VaultFP, in ReplicatedStorage.Parkour.
- **Not changed** — V5 camera script, sprint clip, 2.0 body, climbs, step-ups, hang, walking vault. The saved file was compared with the pose copy.
- **Look at it** — Play, 2 = barrier, sprint, Space close to it. V = outside view. For the old vault add the attribute OldVault, ticked, on ReplicatedStorage.Parkour during Play.

## Speed

Studs a second, sprint is 13.5. Keys pressed by a script, 60 steps a second.

| Press | Distance from barrier | New | Existing |
|---|---|---|---|
| A bit too early, jump already begun | 3.3 to 3.4 | 12.9, 4% less | not measured |
| Normal | 3.1 to 3.2 | 12.9, 4% less | 10.1, 25% less |
| A little late | 2.9 to 3.0 | 12.8, 5% less | 10.1, 25% less |
| Diagonal 25°, both ways | 2.9 to 3.0 | 12.8, 5% less | 25 to 27% less |
| Diagonal 40° | 2.48 | 12.4, 8% less | 25 to 27% less |
| Late | 2.0 / 1.7 / 1.5 | 11.0 / 10.6 / 10.2, 18 / 21 / 24% less | 35 to 40% less at 1.8 to 2.3 |
| Three in a row | 3.0 to 3.4 | 12.9 each, 13.5 in between | not measured |

- Full speed is back two or three frames after the landing. Before it took 0.4 s.
- He is never faster than he came in. No teleport, no added push.
- **Trade-off:** 5% needs a start at about 3 studs or more, and the reach ends at 3.4. That is about 0.03 s of timing at sprint speed. Later presses have too short a path for 0.62 s, so he slows down.
- **Different from the proposal:** he may land up to 1.75 studs further, not 1.5. With 1.5 a normal press lost 6 to 7%. Only used when floor, room and path are clear.

## From behind

![[Vault anim - Rear.jpg]]

## From his right side

![[Vault anim - Side.jpg]]

## First person

![[Vault anim - First person.jpg]]

- Hand, then knee and shoe from the lower right, then clear. No arm or leg from about 0.4 to 0.85 s, until the sprint arms return.
- Diagonals looking left show the whole left arm with the sleeve, so the forearm isn't cut off at the elbow.
- Found and fixed at the end: the left arm flashed for one frame after a diagonal landing.

## Contacts

![[Vault anim - Contacts.jpg]]

| Check | Result | Status |
|---|---|---|
| Takeoff foot | Stays on its spot about 0.1 s while it pushes, both feet | Measured in Studio |
| Palm | Lands at about 0.07 s, one spot until about 0.25 s, 0.01 to 0.02 into the surface | Measured |
| Shoe cut V03 to V04 | Gone | Measured |
| Shoes over the standard barrier | Left foot takeoff 0.14 to 0.15 and 0.21 to 0.23, right foot takeoff 0.18 and 0.20 | Measured. 0.14 is 0.01 under the target |
| Forearm at the near edge | Touches it by 0.03 to 0.05 while the hand comes down | Measured, open |
| Landing foot | One spot until it pushes off | Measured |

| Barrier | Speed | Lowest shoe gap | Seen |
|---|---|---|---|
| 2 high, 1.4 deep | 12.8 | 0.14 | Clean |
| 4 high, 1.4 deep | 12.8 | 0.14 | Forearm cuts the near edge by 0.27, upper arm 0.09 |
| 3 high, 0.5 deep | 12.1 | 0.14 | Slower, the landing may not go further |
| 3 high, 3 deep | 13.4 | 0.09 | Left shoe is close, forearm touches by 0.09 |

## Questions for Mohamed

1. The grade of the motion at normal speed.
2. Is 1.75 studs of extra landing distance fine?
3. Is the slowdown on late presses fine? If not, the vault would have to start from further away. Not touched.

## For ChatGPT's review

Please watch the videos as video. Claude only looked at single frames and numbers.

- Does the push off the planted foot read at normal speed?
- Does the weight look like it is on the hand, or does he float over it?
- Does the free arm look natural between 0.35 and 0.5 s?
- Does the landing run on without a stop?
- In first person, is the empty half second after the legs too long next to Last Sunrise?

## Not tested

- A person playing. A second player watching, the code for it is there.
- 30 and 144 frames a second in Studio, only calculated.
- The real map, slopes, walls beside the barrier, a higher or lower floor behind it.
- Starts under about 1.8 studs were only calculated. Hand and forearm cut in by up to 0.2.
- The first-person clip of three in a row was recorded just before the last first-person fix. It is a straight run and looks the same.

## Files

In References\Files\Vault, as they are in the saved place: [[SpeedVault01.lua]] · [[SpeedVault01Data.lua]] · [[VaultFP.lua]] · [[ParkourClient changes.diff]] · [[MovementAnimations changes.diff]] · [[PosePlayer changes.diff]]

On the PC: ParkourAnim\03_SpeedVault\10_Animation, with videos, sheets, scripts, measurements and raw recordings.
