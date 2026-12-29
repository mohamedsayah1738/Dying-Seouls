# Sliding: reference, animation and testing
24 Dec 2026 · [[Parkour Animation Development Standard]] · [[Last Sunrise - third person reference]] · [[Last Sunrise - movement reference]]

**Status:** Mohamed approved the corrected poses for animation on 28 Dec. The animated candidate (Slide03) is finished in the test copy and waits for his visual approval. The main game and the original Movement Lab are not changed.

**Newer:** Final V3 is at the bottom of this note, under Slide03 Final V3. It also waits for approval.

Files: Documents\DyingSeouls\ParkourAnim\02_Slide\ (animated candidate in 09_Slide03_Animated_Candidate, pose review PDF in 02_PoseReview)

## Animated candidate (28 Dec 2026)
![[Video 2 - Third person side comparison.mp4]]
![[Video 1 - First person comparison.mp4]]
![[Video 5 - Gameplay run first person.mp4]]
![[Slide03 side comparison.jpg]]
![[Slide03 first person comparison.jpg]]
![[Poses - approved and animated.jpg]]

~~~text
Date / editor / movement / stage / candidate / place
  28 Dec 2026 / Claude / Slide / animated candidate / slide03, version 2
  05_TestPlace\DyingSeouls_MovementLab_Slide01_Test.rbxl
Baseline / approval / rollback
  Baseline: the slide in the lab now. Poses approved for animation by Mohamed on 28 Dec. The animation is not approved yet.
  Rollback: 08_Backups\DyingSeouls_MovementLab_Slide03_before_animation_2026-12-28.rbxl
  Quick switch in the test copy: P, or the attribute OldSlide on ReplicatedStorage.Parkour
Reference
  Last Sunrise 11-56-58 from 56.37 s, 17-30-13 from 43.03 s (from behind, not from the side), 17-34-56. No retiming.
Changed
  New: Slide03, Slide03Data, SlideCompareKey_TESTONLY. Edited: PosePlayer, MovementAnimations.
  Speeds, slide time, cooldown, camera and collision are the same.
Technical result
  7.7 of 10, target 9.5 not reached. Checked as frame sheets, not watched in motion.
First visible problem
  0.05 to 0.18 s: the right foot goes faster than the body on the way down
Owner decision
  Pending
Next step
  Mohamed plays it and approves or rejects
~~~

### Measured in the game (9 new slides, 3 existing, 60 frames a second)
| | Existing | New |
|---|---|---|
| Slide time | 0.88 to 0.90 s | 0.88 to 0.90 s |
| Distance | 14.6 to 14.8 | 14.5 to 14.7 |
| Deepest point under the floor | 1.03 (left foot) | 0.01 |
| Right hand over the floor during contact | 1.03 | 0.03 or less |
| Left foot slip while standing up | 1.2 | 0.02 |
| Right wrist bend / twist | not measured | 14 / 12 degrees |
| Fastest joint | 3400 to 3800 degrees a second | 1700 to 2900 |

### Different from the approved poses
- The slide starts from whatever sprint step is playing, so S01 and S02 change every time.
- S02: the left leg swings through in one go. The approved S02 would need a jump of about 4900 degrees a second.
- S03, S04: body 0.28 and 0.20 further back, so the collar stays out of the first person view. Right foot lands heel first.
- S05, S06: hips lean 6 and 13 degrees more, so the thigh carries the contact.
- S08 to S11: body 0.15 to 0.34 further back and the left hand sinks out of view.
- One added pose, B7 at 0.61 s, between S07 and S08.

### Low beam
- A solid beam at 3.3 stops the player. The invisible root box collides and its top stays at 3.97. Protected, not changed.
- With only that box let through (test only) the new slide passes with no hits. The existing slide stops after 3.4 studs.
- A solid beam from 4.05 up works as it is. Station 04's gate is not solid.
- Hair can go 0.1 to 0.5 into a 3.3 beam (measured with the box around the hair, so not exact).

### Known problems
- Right foot ahead of the body from 0.05 to 0.2 s, up to 35 against 22 studs/s.
- With a wall 1.4 studs to the right, the right hand goes up to 1.6 studs into it.
- The V5 sprint arms vanish in one frame when the slide starts (existing rule).
- The slide camera shows no chest and no right arm, unlike Last Sunrise. The legs leave the view at about 0.65 s.
- Letting go of W makes the feet slip up to 0.2.

### Tested
- Final version: straight, 90 degree turn, low beam, wall on the right, dying mid slide, respawn, both views, both lights, saved outside Play and started again.
- Just before the last small change to S03 and S04: three in a row, W or Shift released, crouch, jump, view change, 30 frames a second, 10 degree ramp, strafing, looking around, wall in front, edge, after a 3-stud landing.
- Not tested: a real second player, stamina running out mid slide, real stairs, into a vault or climb, more than 60 frames a second, other avatars, a person playing.

## References
| Clip | Time | What it shows |
|---|---|---|
| Last Sunrise 17-30-13 (LastSunrise-Angles 05) | 42.50 to 45.50 s | Whole slide, third person. The camera turns around the player |
| Last Sunrise 17-30-13 | about 56.5 s | Start of another slide, from behind |
| Last Sunrise 17-34-56 | 38.15 to 40.35 s | Whole slide from behind, 1080p, dark |
| Last Sunrise 11-56-58 | 4.7 to 6.2 s and 56.4 to 58.1 s | Two slides in first person |
| Dying Light 1, rooftop slide under beam | 0.6 to 1.6 s | First person, knees low, right hand low right |

The first person clip was read from the 480p copy. All clips were read frame by frame, not watched at normal speed.

![[Last Sunrise slide third person 17-34-56.jpg]]
![[Last Sunrise slide first person 11-56-58 A.jpg]]

## The slide as it is now
- Config: SlideSpeed 24, SlideEndSpeed 9, SlideTime 0.9, SlideCooldown 0.5 (checked in the test copy).
- ParkourClient moves the body and the slide camera. Traversal02 has an animated side slide, but PosePlayer then lays one fixed seated pose (SLIDE_SEAT) over it.

## What is wrong with it
- Every body part is frozen from 0.17 to 0.72 s.
- The left foot is about 1.0 stud under the floor, the right foot about 0.3.
- The hips float about 0.35 above the floor and the left hand about 0.3.
- The chest is nearly upright. Head top about 3.6 studs, the Station 04 marker starts at 3.3.
- First person shows one boot and one arm.

![[Slide now and new lowest pose.jpg]]

## Pose decisions (first version, replaced by Corrected poses)
- Slide on the right hip with the right hand on the ground, left leg out in front, right leg bent, left arm in front of the chest.
- Chest leans back about 50 degrees. That is less than Last Sunrise, so the legs stay visible with our slide camera.
- Getting up: right foot pushes, the body rises over the left foot, the right leg takes the first step into the sprint.
- S01 and S12 are the approved sprint, copied from the running game.

![[Slide poses S01 to S06.jpg]]
![[Slide poses S07 to S12.jpg]]

## Check on the labeled rig (27 Dec 2026)
[[Character Animation — Rig Labeling and Debug Standard]] · sheets in References\Images\AnimationDebug

The heights above came from an older preview body. These are from the real 2.0 meshes, in studs over the floor (minus is through it).

| Pose | Hip | L heel | L toe | R heel | R toe | R hand | Head top |
|---|---|---|---|---|---|---|---|
| S01 | 1.68 | 1.58 | 0.77 | 0.02 | 0.06 | 1.91 | 4.72 |
| S02 | 1.38 | 0.62 | 0.46 | 0.02 | 0.02 | 1.93 | 4.56 |
| S03 | 0.85 | 0.57 | 0.85 | 0.09 | -0.01 | 1.03 | 4.16 |
| S04 | 0.38 | 0.17 | 0.83 | 0.08 | 0.02 | 0.50 | 3.60 |
| S05 | 0.06 | 0.02 | 0.87 | 0.06 | 0.06 | 0.07 | 3.02 |
| S06 | -0.02 | 0.02 | 0.90 | 0.00 | 0.07 | 0.05 | 2.78 |
| S07 | 0.04 | 0.02 | 0.83 | 0.03 | 0.03 | 0.05 | 3.02 |
| S08 | 0.47 | 0.00 | 0.57 | 0.05 | 0.01 | 0.15 | 3.73 |
| S09 | 1.02 | -0.02 | 0.12 | 0.06 | 0.02 | 0.86 | 4.27 |
| S10 | 1.35 | 0.02 | 0.02 | 0.61 | -0.01 | 1.44 | 4.54 |
| S11 | 1.60 | 0.23 | -0.01 | 0.82 | 0.55 | 1.71 | 4.78 |
| S12 | 1.70 | 1.20 | 0.40 | 0.24 | 0.31 | 2.05 | 4.77 |

- **S08 right hand:** the bounding box reaches 0.18 below the floor, the real hand stays 0.15 above it. No penetration.
- **S05 to S07 right hand:** hovers 0.05 to 0.07 instead of touching. The review below shows the cause.
- **S04 to S08 right wrist:** bent 55 to 72 and twisted 72 to 81 degrees from rest. The review below has a better fix than sharing the twist.
- **Knees:** bend in one direction with no twist. Right knee up to 125 degrees in S08.
- **Joints:** largest gap 0.012 studs, from rounded pose numbers.
- **Beam:** the Station 04 marker starts at 3.3. The bare head fits under it in S05 to S07 only. Hair is not counted.
- **Camera held at its slide spot:** inside the chest in S03 and S08 to S11 (0.13 to 0.52 studs), 0.06 clear in S04, 0.6 to 0.8 clear in S05 to S07.
- **The slide in the game now, first person:** the left upper arm and forearm fill the left of the screen during recovery. No double arms at the switch from or to the sprint arms.
- No pose was changed.

## Corrected poses (27 Dec 2026, evening)
![[Slide correction 2 - Before and after.jpg]]
![[Slide correction 1 - All poses side.jpg]]
![[Slide correction 3 - Three-quarter views.jpg]]
![[Slide correction 4 - Right hand and labels.jpg]]
![[Slide correction 5 - Next to Last Sunrise.jpg]]
![[Slide correction 6 - First person.jpg]]
![[Slide correction 7 - Beam and sunset.jpg]]
![[Slide correction 8 - Measurements.jpg]]

~~~text
Date / editor / movement / stage / candidate / place
  27 Dec 2026 / Claude / Slide / one static pose correction pass / slide03, version 2
  DyingSeouls_MovementLab_Slide01_Test.rbxl
Baseline / approval / rollback
  slide03 version 1, not approved for animation (ChatGPT's Studio check, sent by Mohamed)
  Rollback: 08_Backups\DyingSeouls_MovementLab_Slide03_before_correction_2026-12-27.rbxl
  The old pose files are also in the place: ServerStorage.SlidePoses_before_correction and SlidePoseData_before_correction
Reference
  Same Last Sunrise clips and times as above. Frames only, not watched at normal speed.
Changed
  S03 to S11. S01 and S12 are the same data as before. S02 only has exact joint points (under 0.01 studs).
Technical result
  Contacts and balance corrected. Open points below.
Owner decision
  Pending
Next step
  Approve or reject these still poses. Animation needs a separate OK.
~~~

### What changed
- **S03, S04:** hips sink over the right leg with the chest still forward, then the hips lead back and the chest follows.
- **S04 to S08 right arm:** rebuilt from the shoulder. The elbow points back instead of up, so the wrist stays nearly straight.
- **S05 to S07:** palm rim, fingers and forearm edge touch the floor. S05 takes the load, S06 is lowest, S07 lifts the chest and flattens the left foot.
- **S08, S09:** folded forward with the weight over both feet. The feet stay in place and the body comes over them. The right arm trails.
- **S10, S11:** on the left foot with the right toe pushing, then the left toe pushes and the right knee drives into the sprint.
- **S08 to S11:** the whole figure sits further back on the character's center point. Without that, the slide camera would look at the back of the shirt.

### Measured (studs and degrees, real mesh)
Camera is the distance to the chest at that moment. Minus is inside.

| Pose | Wrist before (bend / twist) | Wrist after | Hand before | Hand after | Head top after | Camera before | Camera after |
|---|---|---|---|---|---|---|---|
| S03 | 4 / 0 | 4 / 0 | 1.03 | 1.20 | 4.19 | 0.17 | 0.16 |
| S04 | 55 / 79 | 0 / 0 | 0.50 | 0.42 | 3.67 | 0.30 | 0.19 |
| S05 | 65 / 76 | 7 / 12 | 0.07 | 0.01 | 3.07 | 0.71 | 0.65 |
| S06 | 69 / 81 | 7 / 0 | 0.05 | 0.01 | 2.77 | 0.84 | 0.85 |
| S07 | 72 / 72 | 14 / 12 | 0.05 | 0.00 | 3.18 | 0.61 | 0.60 |
| S08 | 55 / 80 | 6 / 6 | 0.15 | 0.44 | 3.90 | -0.13 | -0.22 |
| S09 | 6 / 0 | 4 / 0 | 0.86 | 0.98 | 4.06 | -0.42 | -0.33 |
| S10 | 6 / 0 | 6 / 0 | 1.44 | 1.48 | 4.36 | -0.51 | -0.47 |
| S11 | 4 / 0 | 4 / 0 | 1.71 | 1.74 | 4.63 | -0.35 | -0.26 |

- **Balance in S08:** before, the weight was 0.24 behind both feet. Now it is over them.
- **Left foot, S08 to S10:** drifts 0.02 on the ground, before up to 0.25.
- **Joint gaps:** under 0.001 in S02 to S11.
- **Lowest point:** no body part goes through the floor in any pose.
- **S03 camera:** not inside the chest. The earlier warning came from holding the camera at its final spot. In the real path it is still higher at that moment.

### Beam, 3.3 studs (still poses only)
- Bare head and body fit in S05 (0.23 to spare), S06 (0.53) and S07 (0.12).
- Hair (read from the picture, about 0.03 accurate) fits only in S06. It goes 0.25 into the beam in S05 and 0.35 in S07.
- Simulated blending: the bare head stays under 3.3 from about 0.24 to 0.56 s, enough for a beam up to about 4.2 studs deep. Station 04's is 3.

### Open points
- The right foot still moves faster than the body going down (about 26 to 32 against 23 studs/s). It carries the drop as asked, so the animation has to show a skid.
- Overlaps (estimated with simplified shapes): right shin and pelvis 0.15 and right foot and thigh 0.12 in S08, left hand and upper arm 0.11 in S11, thighs and shirt 0.20 to 0.31. The approved sprint has 0.17 to 0.19 at the thighs.
- The camera is inside the chest in S08 to S11. It can't be seen, and only the slide camera could fix it. Not changed.
- The legs leave the first person view from S09. The supporting right arm is never in view with this camera.
- On screens wider than 16:9 some left sleeve shows in S08 and S11.
- Motion, walls, turns, low stamina and a real pass under a solid beam are not tested.

The review below is about the first version of the poses. Its proposed fixes and 04_Source\Slide03 contact proposal.json are replaced by the corrected poses.

## Review against the animation skill (27 Dec 2026)
![[Sheet 5 - Slide side and rear views.jpg]]
![[Sheet 6 - Proposed contact fixes.jpg]]

~~~text
Date / editor / movement / stage / candidate / place
  27 Dec 2026 / Claude / Slide / poses, before animation / slide03 / DyingSeouls_MovementLab_Slide01_Test.rbxl
  slide01 and slide02 are already used in MovementCandidates.json (14 Dec), so these poses are slide03. The file name was not changed.
Baseline / approval / rollback
  The slide in the lab now. Slide 02 was picked "for the time being" on 14 Dec. slide03 has no approval.
  Rollback: 08_Backups\DyingSeouls_MovementLab_Original_2026-12-24.rbxl
Reference
  Mohamed's Last Sunrise recordings, allowed for the slide. Clips, times and angles are in the table at the top. No retiming.
First visible problem
  0.04 to 0.18 s: the right foot stays on the floor and moves faster than the body
Technical result
  Not ready to animate until the two fixes below are decided
Owner decision
  Pending
Next step
  Approve or reject the fixes and the poses, then hand-make the animation in the test copy
Avoid
  Do not just lower the hand by 0.05. It would still stand on its fingertips.
~~~

### Event table
Times in Last Sunrise are clip times. Its slide lasts 1.5 to 2.0 s and ours 0.9 s, so events match by moment only.

| Event | Last Sunrise | Ours | Weight on | Unknown in the footage |
|---|---|---|---|---|
| Hips start down | 17-30-13, 43.07 s | 0.04 s (S02) | Right foot | |
| First ground contact | 17-34-56, 38.50 s | 0.27 s (S05) | Right hip, right arm | Exact hip angle, right foot |
| Lowest | 17-34-56, 39.20 s | 0.40 s (S06) | Right hip, right arm | Palm contact (grass) |
| Hand leaves | 17-34-56, about 39.93 to 40.07 s | 0.66 s (S08) | Right foot | Which foot takes weight first |
| First step | 17-30-13, 45.02 s | 0.86 s (S11) | Left foot | |

### Found
- **Right foot, S02 to S04 (measured):** on the floor, moving at about 31 studs/s while the body moves at 22. It would skate.
- **Right hand, S05 to S07 (measured):** stands on its fingertips. The elbow points up, about 1.1 studs high, so the wrist has to bend and twist about 70 to 80 degrees.
- **Last Sunrise (observed):** the right arm lies out along the ground.
- **Left leg, S01 to S02 (measured):** the hip turns about 120 degrees in 0.04 s, 2 to 3 frames. Spread it from S01 to S03 when animating.
- **Between the poses (simulated, plain blending):** feet dip up to 0.17 under the floor at 0.76 s and 0.89 s. They need floor contact keys.
- **Low beam (simulated):** the bare head is under 3.3 only from about 0.23 to 0.59 s, about 6 studs of travel. Hair not counted.
- **Getting up (measured):** the left foot is nearly still on the ground from S08 to S11, up to 0.25 studs of slip per step. Good.
- **Left and right:** Slide 02 tucked the left leg. These poses tuck the right and put the left in front, like Last Sunrise.

### Proposed fixes (Blender only, not in Studio)
| Pose | Now | Proposed |
|---|---|---|
| S03, S04 right foot | On the floor | Lifted 0.15 and 0.22, lands at S05 |
| S04 right hand | Bent 55, twisted 79 | Straight wrist, reaching down |
| S05 right arm | Bent 65, twisted 76, hand +0.07 | Straight wrist, hand and forearm down |
| S06 right arm | Bent 69, twisted 81, hand +0.05 | Wrist bent 10, hand and forearm down |
| S07 right arm | Bent 72, twisted 72, hand +0.05 | Straight wrist, hand and forearm down |
| S08 right hand | Bent 55, twisted 80, hand +0.15 | Straight wrist, fingertips just leaving |

The foot lift is a choice, because the footage hides that foot. Values: 04_Source\Slide03 contact proposal.json

### Checked against the skill
| Needed | State |
|---|---|
| Separate copy, backup, protected systems untouched | Done |
| One uneven pose, Blender against Studio | Done. S06, all 15 parts within 0.001 studs and 0.02 degrees |
| Labels off for the same pose, not in exports | Done |
| Side, rear three-quarter, closeups | Done in Blender. Studio showed a white view, so the Studio pictures are still open |
| Rear view and first person in Studio | Done for some poses on sheets 3 and 4 |
| Licensed clip first | Six Mixamo files and the CMU list have no slide. Hand-made animation needs Mohamed's OK |
| Watching at normal speed | Not done. Frames only |
| Walls, turns, low stamina, repeated slides, solid beam, stairs, other frame rates | After animating |
| Score | None. Movement can't be scored from still poses |

## Changed files
Only in the test copy DyingSeouls_MovementLab_Slide01_Test.rbxl:
- New: ServerStorage.SlidePoses, ServerStorage.SlidePoseData, Workspace.SLIDE_POSE_REVIEW (still figures behind Station 04).
- New (27 Dec): the animation debug layer, and a ContactIntent attribute on the still figures S01 to S11.
- Changed in the correction pass (27 Dec): SlidePoses, SlidePoseData and the still figures S02 to S11. Copies of the old pose files end in _before_correction.
- No existing script was changed (73 of 73 compared with the original lab).

## Protected
Sprint, first person sprint arms, V5 camera, jumps, all landings, gravity, speeds, stamina, fall damage, roll, vault, climb, hang, shuffle, 2.0 proportions. The corrected 12-stud landing stays in its own file and is not in this lab.

## Checked so far
- Slide values and the slide timing in a real play test in the test copy.
- Pose heights over the floor. The Studio figures match the preview numbers.
- Limbs passing through each other: up to about 0.09 studs in some folded-leg poses, in the preview model.

## Not checked yet
- A solid beam, walls, turning, low stamina, repeated slides. These belong to stage 2.

## Limits
- The slide camera sits at a fixed spot over the hips, so the chest cannot show like in Last Sunrise. From about 0.8 to 0.93 s it passes inside the chest, also in the current slide. Suggestion only: let it move back to the head earlier.
- The new feet reach about 0.9 studs further forward than now.
- No ready-made slide in the six Mixamo files or the CMU list, so stage 2 would be made by hand. Needs Mohamed's OK.

## Rollback
Nothing to undo in the game or the original lab. To go back to the first version of the poses, use 08_Backups\DyingSeouls_MovementLab_Slide03_before_correction_2026-12-27.rbxl. To remove the slide work completely, delete the new items under Changed files, or use 08_Backups\DyingSeouls_MovementLab_Original_2026-12-24.rbxl.

## Independent Slide03 Movement Lab review · 28 Dec 2026
Tested both views in Play at Station 04. Recording saved in Documents\ChatGPT\DyingSeouls\Slide03_Independent_Lab_Review.mp4. Reviewed timestamped frames from normal-speed recordings, without continuous playback. Provisional 7/10 overall. First person 6.5, legs disappear early compared with Last Sunrise. Third person 8, good right hip and hand support, quick recovery. No owner approval recorded.
Station 04 gate is non-colliding. Temporary solid beam runs at matching approach speed blocked at 3.3 studs and cleared at 4.05. Root top near 3.97 during slide. Investigate clearance separately. Play stopped, no place edits saved.

## Slide03 Final V3, correction pass · 28 Dec 2026

Only in the test copy in ParkourAnim/02_Slide/10_Slide03_FinalCorrection_V3. Not approved, not published, not in the main game or the original Movement Lab. V2 is unchanged in 05_TestPlace and in the Baseline folder.

~~~text
Date / editor / movement / stage / candidate / place
  28 Dec 2026 / Claude / Slide / correction pass / Slide03 Final V3
  10_Slide03_FinalCorrection_V3\DyingSeouls_MovementLab_Slide03_FinalCorrection_V3.rbxl
Baseline / approval / rollback
  Baseline: Slide03 V2. No approval yet. Rollback: P, SlideVersion V2, or the Baseline folder
Reference
  Last Sunrise 11-56-58 at 4.68 s and 56.39 s, 17-30-13 at 43.03 s (from behind). No retiming.
Changed
  New: SlideClearance, Slide03V3, Slide03V3Data, SolidBeams_TESTONLY.
  Edited: ParkourClient (slide parts), PosePlayer, MovementAnimations, SlideCompareKey_TESTONLY
Technical result
  8.3 of 10, target 9 not reached
First visible problem
  0.93 to 1.08 s in first person: nothing on screen
Owner decision
  Pending
Next step
  Independent review by Mohamed and ChatGPT
~~~

Press P to switch V2 and V3. Press O for the solid test beams.

### Causes, found before the fixes

- Solid beams: the invisible root box kept its top at 3.97 studs. Head, chest and hips already went low enough.
- Legs leaving early in first person: the feet were planted early and the body had been pushed back to hide the shirt, so the camera passed the legs at about 0.63 s.
- Quick recovery: V2 rose from 0.57 to 0.77 s, before a foot had the weight.

### What changed

- During the slide the root box stops colliding and a 2.9 stud high box takes its place. Beams, posts, walls and floors stay solid. The root box comes back only when it fits and there is room to stand, and after dying.
- Under a low ceiling the pose waits at its lowest point. If the slide ends there, the crouch goes down until the head fits, and jumping is blocked.
- The body stays low until 0.63 s. Right foot plants at 0.66, hips rise from 0.73, the hand lets go at about 0.70, left foot plants at 0.735.
- The planted right foot stays on one spot, up to 0.18 studs wider than the approved pose. The other key poses keep their shape.
- Needs a decision: the slide camera stays down under a low ceiling. The chest and upper arms are hidden in the own view from 0.6 s, and the hands too when looking aside.

### Measured

| | V2 | V3 |
|---|---|---|
| Slide time | 0.88 to 0.90 s | 0.88 to 0.90 s |
| Distance | 14.3 to 14.6 | 14.3 to 14.7 |
| Solid beam, 3.3 studs | stopped | passes |
| Lowest beam passed | not under 3.3 | 2.9. Stopped at 2.5 |
| Last leg view, first person | about 0.62 s | about 0.77 s |
| Right hand above the floor | up to 0.038 | up to 0.017 |
| Right foot slip while planted | 0.16 to 0.18 | 0.05 to 0.08 (target 0.03) |
| Left foot slip while planted | 0.03 to 0.05 | 0.01 to 0.05 |

### Open

- Score by Claude: 8.3 of 10, target 9. Checked from frames, not in motion.
- First person is empty from about 0.93 to 1.08 s, until the protected sprint arms come back.
- Hair goes 0.15 to 0.6 into beams lower than 3.6. It is not solid.
- Feet slide 0.4 to 0.8 while turning during the get up. V2 did too.
- Not tested: a real second player, more than 60 frames a second, a person playing.

![[Slide03 V3 - frame sheet.jpg]]

![[Slide03 V3 - First person comparison.mp4]]

![[Slide03 V3 - Solid obstacles.mp4]]

### Rollback

Set SlideVersion to V2 on ReplicatedStorage.Parkour, or open the file in the Baseline folder.

## Codex independent review · Slide03_FinalCorrection_V3 · 28 Dec 2026
Isolated V3 Lab, P switch, scripted W + Shift then C after 1470 ms. Same 3.3 solid beam, V2 stopped 0.4 studs before entry and V3 crossed. On the 22-stud tunnel V3 camera remained low (~2.0–2.2 studs during crouch) and root collision was back at depth 24.2. Stopped Play without saving place changes.
Reviewed timestamped samples from Video 1, Video 2 and the look-around run. No continuous visual pass. Keep low camera and local torso/upper-arm masking. Review full arm hide threshold (dot < 0.92, about 23 degrees off travel or look.Y below -0.5) for pops on ordinary turns. Reported 0.4–0.8 stud turn slip, hair clipping and remote view still open. Prefer V3 for Lab. Owner approval pending.