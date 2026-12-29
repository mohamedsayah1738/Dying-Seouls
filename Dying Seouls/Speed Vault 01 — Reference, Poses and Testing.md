---
title: Speed Vault 01 — Reference, Poses and Testing
tags: [dying-seouls, parkour, vaulting, animation]
---
# Speed Vault 01 — Reference, Poses and Testing

> [!note] 2026-12-29 · it is animated now
> See [[Speed Vault 01 — Animation]]. Waiting for Mohamed's review.

> [!note] 2026-12-29 · V05 and V06 were corrected
> The new poses, the speed diagnosis and the first-person options are in [[Speed Vault 01 — Correction Pass]]. Everything below is the state of 2026-12-28 and stays as the record.

> [!important] Paused, not accepted. Next: ChatGPT reviews it
> Six still poses only. Nothing is animated. Nothing is in the main game. The original Movement Lab was not touched.

[[Vaulting — Reference and pose brief]] · [[Dying Seouls Animation Skill]] · [[Dying Seouls Movement Checks]] · [[Character Animation — Rig Labeling and Debug Standard]]

![[Speed Vault 01 - Pose review sheet.jpg]]

## For ChatGPT's review

Everything needed is linked in this note. Start with the pose review PDF, then the video.

- [[Speed Vault 01 - Pose review.pdf]] — six poses, contacts, first person
- [[Speed Vault 01 - Current vault diagnosis.pdf]] — what is wrong now and why
- [[Speed Vault 01 - Reference breakdown.pdf]] — frames, times, what is seen and what is not
- [[Current vault - all views.mp4]] — current vault at normal speed, slow part at the end

Please check:

1. Do V03 and V04 read as a speed vault from behind, next to Last Sunrise?
2. Is the reach in V02 believable, with the toes still pushing?
3. Does V05 look right? The right heel has only 0.06 studs of room and the wrist is bent back 67°.
4. Is V06 a good first step into the sprint?
5. Is it fine that no arm or leg shows in first person at V04 and V05? V5 is protected.
6. Does the instant 25 to 45% speed loss need its own proposal before animating?

Claude checked frames, not playing video. Nobody has watched the poses in motion, because there is no motion yet.

## Record

- **Date, editor, movement, stage** — 2026-12-28, Claude, running speed vault, left hand holds, legs pass on his right. Stage 1: reference, diagnosis, six still poses.
- **Test place** — ParkourAnim\03_SpeedVault\05_TestPlace\DyingSeouls_MovementLab_SpeedVault01_Test.rbxl
- **Baseline and rollback** — 08_Backups\DyingSeouls_MovementLab_SpeedVault01_baseline_2026-12-28.rbxl, the same file as Slide03 Final V3. All 94 scripts in the test place are unchanged. Two test-only scripts, the barrier lane and the pose figures were added.
- **Not in this copy** — the preferred corrected 12-stud landing. It lives in its own candidate. Not brought in.
- **Reference and rights** — Mixamo "Jumping, one hand", 60 fps, 71 frames. Adobe says it is royalty free, also in games. The raw file may not be passed on. Last Sunrise and Dying Light are only looked at.

## Where the current vault goes wrong

1. **First failure, 0.02 s.** The foot is pulled off the floor without pushing. The code lifts the whole body about 15 studs a second from the first frame.
2. **0.13 to 0.30 s.** The hand sinks up to 0.32 studs into the concrete. The hand is aimed at the top, then the whole body is lowered and takes the hand along. The correction in PosePlayer does not run during a vault.
3. **Around 0.17 s.** Shoes cut the near edge, 0.16 right and 0.13 left.
4. **0.31 to 0.38 s.** The hand is off, but the hips still rise from 4.6 to 4.98.
5. Upright squat. Hips tilt only 10 to 11 degrees.
6. Stiff landing on the right foot. The foot then slides about 0.38.
7. First person: hand for about 0.1 s, then nothing for about 0.8 s.

![[Current vault - all views.mp4]]

Measured: 13.5 studs a second in, about 10 at once, 0.62 s, about 6.5 studs, 9.5 to 10 out, 13.3 again after 0.4 s.

The side views: [[Speed Vault 01 - Current vault diagnosis.pdf]], page 2.

## Reference

| Pose | Mixamo frame | Last Sunrise, first / second vault | Seen | Worked out, not seen in the games |
|---|---|---|---|---|
| V01 | 13 to 17 | 3.28 / 41.25 s | Still running, upright | Left foot takes the weight |
| V02 | 20 to 26 | 3.45 / 41.42 s | Shoulders start to tip | Left toes push, fingertips touch first |
| V03 | about 29 | 3.52 / 41.48 s | Left arm low, knees to his right | The palm holds him |
| V04 | 35 to 38 | 3.62 / 41.58 s | Strongest tilt, right arm high | Elbow almost straight |
| V05 | about 41 | 3.75 / 41.72 s | Right arm comes down | Fingers leave last |
| V06 | 53 | 4.05 / 42.02 s | Squaring up | Left foot lands first |

Last Sunrise is 2026-12-17 17-34-56, filmed from right behind.

![[Last Sunrise frames.jpg]]

![[Mixamo motion side and rear.jpg]]

Changed from Mixamo: the body tilts 42 to 50° instead of about 60, the front leg is bent, and the toes and the hand meet in V02. In the clip the foot leaves 0.1 s before the hand lands.

First person: [[Dev Blog 2 frames.jpg]] (4.4 to 4.9 s, dark leg shape low in view) and [[DL1 low wall frames.jpg]] (left hand at 2.08 to 2.35 s). Outside view: [[DL1 outside view frames.jpg]] (half speed, body shape only).

## The six poses

| Pose | Time | Support | Clearance |
|---|---|---|---|
| V01 last running step | 0.02 | Left sole flat, knee 71° | — |
| V02 reach, first touch | 0.13 | Left toes and left fingertips | — |
| V03 weight on the hand | 0.23 | Left hand, gap 0.00, elbow 61° | Left thigh 0.19, right shoe 0.21 |
| V04 highest | 0.32 | Left hand, elbow 25° | Left shoe 0.21, hips over 0.7 |
| V05 letting go | 0.41 | Hand 0.08 up | Right heel 0.06, hips 0.48 |
| V06 first landing step | 0.61 | Left sole flat, knee 69° | — |

![[Speed Vault 01 - Contact inspection.jpg]]

### V01

![[Pose V01.jpg]]

### V02

![[Pose V02.jpg]]

### V03

![[Pose V03.jpg]]

### V04

![[Pose V04.jpg]]

### V05

![[Pose V05.jpg]]

### V06

![[Pose V06.jpg]]


## Known and not known

- **Seen in Last Sunrise, both vaults:** tilt to his left, left arm low, both knees to his right, right arm up, then square again.
- **Measured in Studio:** hand, shoes, hips and first landing foot of the six stills.
- **Taken from Mixamo, not visible in the games:** left foot takes off, left foot lands.
- **Hidden in Last Sunrise:** exact palm contact, takeoff foot, landing foot. There is no side view.
- **Not tested:** motion between poses, other barrier sizes, angled runs, late presses, right-foot takeoff, a second player, a person playing. Frames were checked, not playing video.
- **First person:** the hand shows at V02. No arm or leg shows at V04 and V05. V5 was not moved.

## Mechanics

The poses fit the current curve and the 0.62 s. The body only has to sit lower than the root box at the start, up to 1.3 studs. Open limits, nothing changed: he loses 25 to 45% of his speed in one frame, presses closer than about 2 studs leave no room for the last step, either foot can be down at the start, and the run restarts at frame 13 while a left-foot landing fits frame 21.

## Decision and next step

- **Technical result** — six poses measured in Studio, saved, opened again once, no script errors.
- **Owner decision, 2026-12-28** — paused, not accepted. ChatGPT reviews it first.
- **Next** — nothing until the review is back and Mohamed decides. When it is animated: do not lower the body after the hand has been placed.

## Files

In this vault, References\Files\Vault:

- [[DS_SpeedVault01_Poses.blend]] — editable poses, frames 10 to 60 are V01 to V06
- [[Proposed poses.json]] and [[Current vault poses.json]] — every body part, position and turn
- [[VaultPoseData.lua]] and [[VaultPoseKey_TESTONLY.lua]] — the two test scripts in Studio
- [[vault_poses.py]], [[blender_bake.py]], [[make_studio_data.py]], [[measure_current_vault.py]] — how the poses and measurements were made

Only on the PC, because they are too big for the notes: C:\Users\digit\Documents\DyingSeouls\ParkourAnim\03_SpeedVault

- 05_TestPlace — the Studio test place. Play, then I = next pose, Q = colours and labels, 2 = barrier
- 07_Recordings — the raw recordings
- 08_Backups — the untouched baseline
