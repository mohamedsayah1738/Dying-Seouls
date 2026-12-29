---
title: Speed Vault 02 — Final Correction Pass
tags: [dying-seouls, parkour, vaulting, animation]
---
# Speed Vault 02 — Final Correction Pass

> [!important] 2026-12-29 · waiting for the visual decision of Mohamed and ChatGPT
> Two versions in one isolated copy. A = Speed Vault 01, 0.62 s. B = Speed Vault 02, 0.72 s. F switches. Not in the main game, nothing published. Neither version has an approval.

[[Parkour Animation — Master Development Tracker]] · [[Speed Vault 01 — Animation]] · [[Speed Vault 01 — Correction Pass]] · [[Vaulting — Reference and pose brief]] · [[Dying Seouls Movement Checks]]

## Watch

1. [[SV02 1 - Primary comparison rear and first person.mp4]] — Last Sunrise, 01, 02. Two Last Sunrise vaults, three in a row, first person.
2. [[SV02 2 - Third person side comparison.mp4]] — whole body from the side, both takeoff feet.
3. [[SV02 3 - First person gameplay.mp4]] — straight, both feet, 25° both ways, three in a row.
4. [[SV02 4 - Slow motion contact inspection.mp4]] — 1/5 speed contacts, then the labeled avatar.
5. [[SV02 5 - Obstacles and momentum.mp4]] — late presses and other obstacles, with speed and time.

On paper: [[Speed Vault 02 - Review.pdf]]

![[SV02 1 - Primary comparison rear and first person.mp4]]

## Record

- **Candidate ID** — speedvault02, version 1
- **Date, editor, stage** — 2026-12-29, Claude, final correction pass, awaiting animation approval
- **Test copy** — ParkourAnim\03_SpeedVault\05_TestPlace\DyingSeouls_MovementLab_SpeedVault02_Test.rbxl
- **Rollback** — DyingSeouls_MovementLab_SpeedVault01_Animated.rbxl in the same folder. Compared byte for byte, unchanged (md5 0d6e699693e1344b8a80a4fff0352af1). Inside the 02 copy, F or the attribute SpeedVaultVersion = 01 on ReplicatedStorage.Parkour gives version 01.
- **Blender source** — the poses are still those of References\Files\Vault\DS_SpeedVault01_CorrectionPass.blend. 02 is keyed on top of them in author2.py, there is no new .blend.
- **Editable source** — ParkourAnim\03_SpeedVault\11_SpeedVault02\Scripts. The two main files are [[SpeedVault02.lua]] and [[VaultFP2.lua]].
- **Changed scripts** — ParkourClient, MovementAnimations, PosePlayer. Only new branches for version 02.
- **New scripts** — SpeedVault02, SpeedVault02Data, VaultFP2 in ReplicatedStorage.Parkour. VaultCompareKey_TESTONLY is the switch and its label.
- **Not changed** — V5 camera, shake, roll, FOV, sprint, sprint arms, jumps, landings, Slide V3, climbs, hang, step-ups, walking vault, 2.0 body. Saved file compared script by script with the 01 copy.
- **Reopened once** — yes. Both versions vaulted, no script errors.
- **Mohamed's decision** — none yet.

## How to look at it

Play, 2 = barrier, Shift + W, Space close to it. F = A or B, label at the bottom right. V = outside view. L = labeled avatar.

## What changed from 01

1. **Free arm** — it was nearly straight from 0.28 to 0.50 s (elbow bent only 19 to 28°). Now it bends, swings from the shoulder, comes down while he lands and goes on into the sprint swing.
2. **First person** — the right hand stays low in view after the legs leave and turns into the sprint arm. On diagonals looking left the supporting arm sinks out of view before its open end can show.
3. **Supporting arm** — the elbow lifts over the near edge before the hand loads.
4. **Late presses** — he takes less time instead of losing speed.
5. **Landing** — the last 0.09 s of the 0.72 s are on the floor. He takes the weight while he keeps moving.

## Why 0.72 s is not 0.72 s in the air

- 0.72 s at 95% speed needs 9.23 studs. From the normal press to the furthest allowed landing there are about 8.05 studs.
- All of it in the air would be about 11.2 studs a second, 17% less. (Calculated)
- So he touches down at 0.62 to 0.63 s and the rest is weight on the foot while he runs on. 9.31 studs in 0.72 s, 4% less. (Measured in Studio)
- The proposed hand contact until 0.51 s does not fit either. At that speed the arm is too short. The hand is on the top from about 0.12 to 0.34 s.

| Phase | Proposed | Achieved in 02 |
|---|---|---|
| Last stride and push | 0.00–0.12 | 0.00–0.12 |
| Hand contact | 0.12–0.20 | first touch 0.12, palm down 0.19 |
| Weight on the arm | 0.20–0.31 | 0.19–0.27, highest tilt 0.27 |
| Legs over | 0.31–0.51 | 0.20–0.42, hand off 0.34–0.38 |
| Coming down | 0.51–0.63 | 0.38–0.63 |
| Landing and weight | 0.63–0.72 | 0.63–0.72, sprint goes on |

## Speed and time

Coming in at 13.5 studs a second. Keys pressed by a script, 60 frames a second, same press for both.

| Press or obstacle | Start | 01 | 02 |
|---|---|---|---|
| Early, jump just begun | 3.3 | 12.9, −4%, 0.62 s | 12.9, −4%, 0.72 s |
| Normal, left and right foot | 3.1–3.2 | 12.9, −4%, 0.62 s | 12.9, −4%, 0.72 s |
| Slightly late | 2.65 | 12.2, −10%, 0.62 s | 12.9, −4%, 0.70 s |
| Late | 1.98 | 11.0, −19%, 0.62 s | 12.7, −6%, 0.65 s |
| Very late | 1.77 | 10.6, −21%, 0.62 s | 11.5, −15%, 0.69 s |
| Too close | 1.52 | 10.2, −24%, 0.62 s | 10.1, −25%, 0.72 s |
| Diagonal 25°, both ways | 2.9–3.2 | 12.8–12.9, −4 to −5% | 12.9, −4%, 0.72 s |
| Diagonal 40°, both ways | 2.65 | 12.2, −10% | 12.9, −4%, 0.70 s |
| Three in a row | 3.2–3.4 | 12.9 each | 12.9 each |
| 2 high / 4 high | 3.1 | 12.9 / 12.9 | 12.9 / 12.9 |
| 0.5 deep | 3.1 | 12.1, −10% | 12.9, −4%, 0.69 s |
| 3 deep | 3.1 | 13.4, −1% | 13.2, −2%, 0.72 s |
| Floor 1 higher / 1 lower | 3.1 | 12.9 / 12.9 | 12.9 / 12.9 |
| Lab barrier, 3.15 high | 3.2–3.3 | 12.9 | 12.9, 0.72 s |

- Speed eases down over the first tenth of a second and is back at 13.5 two or three frames after. Never faster than he came in.
- Under about 1.8 studs there is not enough way left for either version.
- Stamina does not slow him down. When it is empty the sprint ends and the older vault plays, in both. That came after 3 to 6 vaults without a break.
- Studio slowed down on purpose to about 30 and 20 frames a second: same speed, time and distance in both. 144 not tested.

## Contact

Studs. Plus is free, minus is inside. Measured on the recorded Studio runs. Right arm, chest and hips are measured with simple boxes, so those are rough.

| Check | 01 | 02 |
|---|---|---|
| Supporting forearm, standard barrier | −0.09 | +0.01 to +0.02 |
| Supporting forearm / upper arm, 4 high | −0.23 / −0.09 | +0.02 / +0.08 |
| Supporting forearm, 3 deep | −0.09 | +0.02 |
| Shoes, standard barrier | 0.15 to 0.24 | 0.14 to 0.25 |
| Shoes, 3 deep | 0.09 | 0.14 |
| Palm in the surface | 0.01 to 0.02 | 0.01 to 0.02 |

The 0.14 with 02 is the right shoe on the second of three vaults in a row, and the 3 deep barrier. Your target was 0.15. On other runs it is 0.18 or more.

## First person, longest time with no limb on screen

| | Seconds |
|---|---|
| Last Sunrise, Dev Blog 2 | about 0.7 or more, dark clothes make it uncertain |
| 01 | 0.42 to 0.50 |
| 02 | 0.19 to 0.20 |

The 0.2 s left in 02 is on purpose. It is the change from the right hand swinging down to the left sprint hand coming up. V5 brings its own arms back only after about 0.13 s of running, and V5 is protected.

## Assessment

Claude looked at single frames and measurements. **Claude cannot watch a video play**, so body mechanics and similarity get no number and there is no total.

| Category | Weight | 01 | 02 |
|---|---|---|---|
| Natural body mechanics and weight | 25% | not rated | not rated. Free arm and landing are better in frames |
| Similarity to Last Sunrise | 20% | not rated | not rated. A little closer, see below |
| Momentum and responsiveness | 15% | 7.5 | 8.5 |
| First-person immersion | 15% | 7 | 8 |
| Hand, arm and foot contact | 15% | 7 | 8.5 |
| Landing and sprint recovery | 10% | 8 | 8.5 |

- **More realistic?** 02 in the frames. The free arm bends and the landing has time to take weight. Whether it feels heavier at normal speed is for Mohamed and ChatGPT.
- **Better at keeping speed?** 02. The same on a clean press, clearly better on late presses and diagonals.
- **Closer to Last Sunrise?** 02, but only a little.
- **Which would Claude keep?** 02. Same speed, cleaner arm contact, less empty screen.
- **New problems from the slower vault?** The control is on the vault 0.1 s longer. No new contact problem was found.

## Still visibly wrong, both versions

1. **Last Sunrise leans much more.** Its back tips far over right as the hand lands and stays there for about a quarter second. Ours reaches about 31° and gets there about 0.15 s after the hand. This is the biggest difference left.
2. **He rides higher.** The Last Sunrise body stays low over the barrier. Ours lifts higher.
3. **Wall close on the left** — after the push the left arm swings out to about 3 studs from his middle. With a wall at 2.1 studs the hand and forearm go through it.
4. **Only 4 studs of floor behind** — hands and chest reach into the far wall.
5. **25° and 40° looking left** — the free right forearm is in the front of the barrier for the first frames, by up to 0.06 at 25° and 0.27 at 40° (rough boxes). It is already there in the sprint before the vault starts.
6. **Under 1.8 studs** — a thigh and the right hand cut the front edge by about 0.14 to 0.16.

## Where another move fits better

- 4 studs high: works now, but looks like the limit. Two-handed vault.
- 3 studs deep: the limit for one hand.
- Little floor behind, a wall beside it, or a very late press: safety vault.
- Wall directly behind: the game already refuses the vault and he climbs up on the barrier.

## Regression

- Walking, sprint, standing, walking and sprint jump, slide, climb to the ledge and pull-up, death and respawn, damage in the middle of a vault, first to third person in the middle of a vault: all ran, no script errors.
- With a wall on his right the older vault still plays.
- **Not caught in this test:** hanging still and both shuffles. The scripted keys missed the ledge. Their code is the same as in the 01 copy.
- **Not tested:** a person playing, a gamepad, a second player watching, 144 frames a second, slopes, the real map.

## Sheets

![[SV02 sheet - Rear.jpg]]
Lined up on the hand reaching the top. Last Sunrise by eye, about 0.05 s uncertain.

![[SV02 sheet - Side.jpg]]

![[SV02 sheet - First person.jpg]]

## For ChatGPT's review

- At normal speed, does 02 read as heavier, or only as slower?
- Does the free arm look relaxed between 0.35 and 0.60 s?
- Does he run out of the landing without a hitch?
- Is the smaller lean compared with Last Sunrise acceptable?
