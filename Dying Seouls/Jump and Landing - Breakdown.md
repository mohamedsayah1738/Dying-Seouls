# Jump and Landing - Breakdown

Phase 01, stages 1 (research) and 2 (diagnosis). 23 Dec 2026. Follows [[Parkour Animation Development Standard]].

**Status, 24 Dec: jumps and lighter landings accepted for this stage. Corrected heavy landing is the preferred candidate. Not integrated, not published. Next topic: ledge grabbing input, mechanics before animation.** Details: [[Jump and Landing - Animated Candidate]], [[Jump and Landing - Heavy Landing Pass]]

Newest review: `ParkourAnim\01_Jump\Jump and Landing - Pose Correction Pass.pdf`
First review: `ParkourAnim\01_Jump\Jump and Landing - Static Pose Review.pdf`
Research and plan: `ParkourAnim\01_Jump\Jump and Landing - Reference Breakdown and Pose Plan.pdf`
Test copy: `ParkourAnim\01_Jump\JumpDiag_Test.rbxl` (copy of ChatGPT's WristTest.rbxl, source not edited).

## Measured in the current game
- Flight 0.53 s, 3.14 studs, speed stays 13.5. Correct, leave it.
- No dip or push at take-off. Standing jump knees go 8/19 deg to 89/117 deg in 0.1 s.
- Sprint jump always leads right. Wrong foot was down in 4 of 8 jumps.
- Lowest hip height (standing is 2.26 studs): standing jump 1.40, sprint jump 1.79-1.84, 3-stud drop 1.40, 6-stud 1.40, 12-stud 1.60.
- Sprint drops of 3 and 6 studs: planted foot slides 0.40-0.56 studs in 0.1 s. Soles sink up to 0.22.
- Left leg kicks back after a standing jump.
- Real hands and feet never visible in first person while airborne.

## Measured in the references
- Run jumps, CMU 127_25 to 127_28 (120 fps): planted knee about 60 deg, nearly straight at toe-off, free thigh up 72-95, lean 22-25. Lands with feet close together, knees 40-64 then 74-98.
- Standing jumps, CMU 13_39-42 and 16_01-04: crouch 84-116, in the air only 24-44 (no tuck), lowest 58-87.
- Parkour study, Dai 2020, deepest knee: land and run on 77 (0.9 m), 94 (1.8 m). Soft squat 116, 126, 134 (0.9, 1.8, 2.7 m).
- Dying Light damaging fall: both hands low before impact, view kicks up one frame, then down, boot visible, about 0.6 s to recover.

## Hip height targets (Proposed, from study knee angles on our leg lengths)
| Landing | Target | Time |
|---|---|---|
| Standing jump | about 1.45 | about 0.2 s |
| Sprint jump and 3-stud drop at a sprint | about 1.88 | about 0.1 s |
| 6-stud drop at a sprint | about 1.71 | about 0.14 s |
| 12 studs and up | 1.20 or lower (estimate) | about 0.18 s |

Scale used: 3.07 studs per metre. Real times divided by 1.59 for our gravity.

## Pose plan (19 poses, Proposed)
- A1-A7 standing: load, push-off, top, reach, contact, lowest, rise.
- B1-B7 sprint, both feet: plant, push-off, top, reach, contact, lowest, first step.
- C1-C5 drops: falling, light run-out, medium run-out, heavy stop, heavy rise.

## Decisions, 23 Dec (Mohamed)
- No input delay on take-off. Keep height, flight time, gravity and momentum.
- Hip heights and angles are targets, judged by eye. 3.07 studs per metre and the gravity timing are assumptions.
- 12-stud landing stays marked as an experimental extrapolation.
- No forced two-foot landing on running jumps.
- Do not raise limbs or change the camera just to get them in view. Show first-person poses before touching any protected first-person system.

## Static poses
- In JumpDiag_Test.rbxl, ServerStorage: JumpPoseData (revision 2), JumpPoseData_r1 (first version), JumpPoses (builder), JumpPoseSprint (sprint frames), JumpPoseStage (photo stage), JumpPoseDummy, JumpFPProto and JumpFPStates (first-person stills). No game script uses them.
- B1 and B7 are the frozen sprint's own frames. A1 is reference only.
- Kept from the first version: A1, A2, A5, A6, A7, B1, B7, C1.

### Revision 2 (after Mohamed and ChatGPT's review)
- A3, A4: arms no longer symmetrical, A4 lowers them toward the landing.
- B2: front thigh 83 / knee 112, push-off knee 19.
- B3: trailing leg under the hips, thigh 35 / knee 98 (was 11 / 74, real runners 43-72 / 96-115).
- B4: landing leg nearly straight, lean 13. B5: foot 0.30 leg lengths ahead (was 0.46). B6: hips 1.82, lean 34.
- Left foot has its own numbers (runner 127_28), not a mirror.
- C2 hips 1.95 knee 65. C3 hips 1.58 knee 93. C4 hips 1.10, one hand near the floor. C5 hips 1.54, long step out. C4 and C5 stay experimental.

## Lead-in (0.078 s)
Cannot be used without a delay. Lift-off comes one frame (about 0.015 s) after the key. Instead the toes stay on the ground for the first 1-2 frames of the rise (body 0.35 then 0.7 studs up).

## First person
- V5 eye sits about 0.7 studs in front of the head centre, plus 0.35 when falling, so knees and boots fall behind the view.
- Corrected: the sprint hands do NOT stay on screen in a jump. They sink out of view about 0.1 s after take-off and the screen is empty until after landing (measured).
- Last Sunrise in the air: sprint cycle stops, short gap, one bigger slower left arm swing (0.37-0.50 s), right arm follows in long falls, both hands low on landing for 0.1-0.2 s. Clips in 11-56-58: 3.60-4.20, 9.57-10.87, 62.90-64.17, 65.80-65.93.
- Option A: V5 camera + jump arms. Hands always, no legs.
- Option B: A + separate legs drawn about 1.3 studs ahead, only visible looking down or falling. Claude's pick.
- Option C: eye 0.6 studs back in the air. Weak: one hand on heavy landings, a boot tip at full fall tilt.
- Mohamed approved Option B on 23 Dec, for animation in the test copy only.

## Normal jumps in his Last Sunrise recordings (17 Dec 2026)
| File | Time | What |
|---|---|---|
| 17-24-51 | 63.83-64.70 | Standing jump, both arms wide |
| 17-24-51 | 81.2-81.7 | Running jump, both arms wide |
| 17-24-51 | 2.87-3.93 | Running jump off a crate, left arm wide |
| 17-34-56 | 46.47-47.20 | Running jump on flat ground, left arm wide, lands one leg trailing |
| 17-33-39 | 16.3-17.9 | Roof drop, unknown height, damage |
| 11-56-58 | 62.9-64.2, 65.7-66.0 | First person, likely low drops, both hands low on landing |
| 11-56-58 | 87.2-87.8 | First person, hard landing with damage |

17-24-51 and 11-56-58 were read from 480p 30 fps copies.

## Needs Mohamed
- Review of the animated candidate. Poses and Option B were approved 23 Dec for animation in the test copy only.

## Bugs found
- One jump tap took 0.3 stamina instead of 0.1. Fixed in a separate copy, not integrated: [[Stamina jump cost fix]].
- Running out of stamina in the air drops speed 13.5 to 4.8 on landing.
- Falling camera tilt depends on frame rate.
- V5 eye goes up to 0.88 studs inside a wall when you run into it (unmodified game). Not touched: [[V5 camera enters walls - high priority]].

## Licence
CMU motion capture (mocap.cs.cmu.edu, BVH conversion by B. Hahne) is free for research and commercial use. Credit line: "The data used in this project was obtained from mocap.cs.cmu.edu. The database was created with funding from NSF EIA-0196217." Reference only, no capture data is in the game.
