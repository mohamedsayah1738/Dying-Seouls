---
tags: [dying-seouls, first-person, arms, test]
date: 2026-12-22
status: waiting for review
---

# First person arms V7 (test)

Test copy only: DYINGSEOULS_ArmsV7.rbxl. Main game not touched. V6d kept in DYINGSEOULS_ArmsV6.rbxl.
Follows [[First person arms V6 - test]].

## Hands
- Plain Roblox 2.0 hands and forearms, kept for now. No more hand modelling.
- V7 hand mesh shelved (ArmsV7/FP_HandV7.blend, FPArmMeshes.hand7, not used). Fist cover and sleeves off.

## Motion (solver _solveV7, V6d code untouched, N cycles V7 -> V5 -> V6)
- Hand paths measured from Last Sunrise 1221 (1).mp4 frame by frame.
- Shoulder drive: shoulder pushes forward, in and up just before its hand. Other shoulder goes back a little.
- Elbow keyed per phase. Wrist roll keyed through the swing, wrist flex and side bend on a loose spring.
- Follow-through: hand spring 34 rad/s, damping 0.62.
- Kept from V6d: camera, 0.25 deg roll, stride 0.683 s, FOV, stamina, peak timing, 0.25 s hold, instant release in traversal, turn lag.

## Round 2 (22 Dec)
- Left elbow gap: the solver now keeps the elbow off the screen. It picks the nearest elbow spot around the shoulder-wrist line that the camera can't see (elbowMargin 0.06), smoothed so it never jumps.
- Left elbow bend: reach 0.99 -> 0.88, so the arm stays bent on the drive.
- Right hand: path moved out, shoulder (1.0, -1.6, -0.38), reach 0.93. Size now 4.9% (LS 4.5-4.8%).
- Wrist: the 2.0 hand read as an open hook with a positive forearm roll. Right roll now -15 -> -8 -> 8 -> 0, left -30 -> -22 -> -8 -> -15. Thumb and knuckles face the camera.
- Correction: LS left hand peaks at the same height as the right (top 0.68-0.70). An earlier note said small and low; that was a mask error.

## Timing over many strides (relative to the right hand's peak)
| | LS (32 strides) | V6d | V7 |
|---|---|---|---|
| Right enters | -0.076 s | -0.081 s | -0.077 s |
| Right leaves | +0.078 s | +0.067 s | +0.077 s |
| Left enters | +0.266 s | +0.266 s | +0.257 s |
| Left peak | +0.347 s | +0.352 s | +0.323 s |
| Right peak top | 0.694 | 0.711 | 0.697 |
| Right size | 4.5% | 5.4% | 4.9% |
| Right x in / peak / out | 0.865 / 0.789 / 0.734 | 0.810 / 0.804 / 0.677 | 0.858 / 0.807 / 0.742 |

## Tests
- Neutral pad (8 strides), city boulevard (-393, 4.5, -378) with slalom turns and a 180, neutral and sunset (ClockTime 17.35, game grade on).
- Frame-to-frame hand movement matches LS (median 0.094 vs 0.088 screen per frame), no pops.
- Not done this round: stairs, jump, vault, slide, climb, hang, shuffle, perspective switch.

## Files (ArmsV7/motion/round2)
- V7r2_sprint_LS_V6d_V7_8strides.mp4
- V7r2_city_turns_neutral_V6d_V7.mp4, V7r2_city_turns_sunset_V6d_V7.mp4
- V7r2_timing_per_stride.png
- FirstPersonV5_withV7test_r2.module.lua (hash 33630:605681457)

## Honest rating
- Sprint: 9/10. Not 9.5 yet.
- Left hand peaks about one frame early on some strides.
- Left forearm is skin coloured and wide, so it covers more of the corner than the LS sleeve.

## Round 3: left arm only (22 Dec)
Right arm, camera, speed, cadence, FOV and traversal fixes unchanged. Plain 2.0 mesh unchanged.
- 5.8 s in the round 2 neutral city clip: the left fingers curled upward into a hook, the hand base showed a ring at the wrist, and the forearm ran long across the corner.
- Wrist roll: forearm roll -120 deg at the top (was -22). The back of the hand and knuckles face the camera, so the curled fingers no longer read as a hook.
- Wrist seam: wristScale 0.3 (hand bends much less against the forearm) and handTuck 0.15 (hand sits slightly into the forearm).
- Forearm exposure: shoulder moved low and out (3.1, -2.05, -0.7), reach 0.9. The elbow stays off screen and only the end of the forearm shows. Left hand keys raised so it still peaks near LS height.
- Code: new per-arm options wristScale, handTuck, driveInward (unused, defaults to the shared value).

| Left hand | LS | V7 r2 | V7 r3 |
|---|---|---|---|
| Peak top | 0.689 | 0.695 | 0.697 |
| Enters / peak / leaves (s from right peak) | +0.266 / +0.347 / ~0.43 | +0.261 / +0.331 / +0.428 | +0.254 / +0.323 / +0.413 |
| x in / peak / out | 0.144 / 0.230 / 0.280 | 0.124 / 0.142 / 0.258 | 0.113 / 0.099 / 0.118 |
| Size on screen | hand 1.6% + sleeve ~5% | 5.9% (hand + forearm) | 5.3% (mostly hand) |

- Limit: the 2.0 arm is too short to send the hand further inward while the elbow stays off screen. Moving the shoulder inward made the hand much bigger (tested, 9.8%), so it was not kept.
- Files (ArmsV7/motion/round3): V7r3_LS_r2_r3_city.mp4, V7r3_city_turns_neutral_r2_r3.mp4, V7r3_city_turns_sunset_r2_r3.mp4, V7r3_left_swing_frames.jpg, FirstPersonV5_withV7test_r3.module.lua (hash 34095:969931167)
- Rating: left arm silhouette clearly better than r2. Sprint overall 9/10, not 9.5: the left hand does not travel inward like LS.

## Round 4: left hand trajectory (22 Dec)
Kept from round 3: wrist roll (back of hand and knuckles to camera), wristScale 0.3, handTuck 0.15. Right arm, camera, speed, cadence, FOV, traversal and the third-person body unchanged.
- Step 1, no extension: elbow rule relaxed (elbowMargin 0.0, was 0.06) and shoulder moved in and forward. The hand travelled in (0.13 -> 0.27), but the elbow sat further inside the screen.
- Step 2, foreScale 1.1 (first-person forearm 10% longer, approved): same travel with less elbow on screen. Kept. 5% was tried in the numbers test, 10% gave the cleaner elbow.
- Left shoulder (2.4, -1.9, -1.1), reach 0.9, keys travel 0.11 -> 0.245 -> 0.32.
- The longer forearm only changes the first-person copy of the arm. V5/V6 put the normal size back.

| Left hand | LS | r3 | r4 |
|---|---|---|---|
| x in / peak / out | 0.144 / 0.230 / 0.280 | 0.113 / 0.099 / 0.118 | 0.136 / 0.184 / 0.288 |
| Peak top | 0.689 | 0.697 | 0.685 |
| Peak time (s after right peak) | +0.347 | +0.323 | +0.336 |
| Size on screen | hand 1.6% + sleeve ~5% | 5.3% | 5.0% |

- Right arm check: peak top 0.696, size 4.9% (same as r3).
- Visible: a small piece of the elbow at the bottom left edge on some frames. It stays joined to the forearm.
- Files (ArmsV7/motion/round4): V7r4_LS_r3_r4_synced.mp4 (strides lined up; LS sped up 1.3% to match the 0.683 s stride), V7r4_city_turns_neutral_r3_r4.mp4, V7r4_city_turns_sunset_r3_r4.mp4, V7r4_left_swing_frames.jpg, FirstPersonV5_withV7test_r4.module.lua (hash 34908:984056666)
- Rating: sprint 9.3/10. Left hand now crosses the screen like LS. Still short of 9.5: the left hand peaks a little left of LS (0.18 vs 0.23) and the bare forearm is wider than the LS sleeve.

## Decision (22 Dec)
V7 round 4 is the preferred sprint candidate. The Blender hybrid is archived (see [[Hybrid viewmodel - test]]). No more sprint animation redesigns for now; revisit when customizable clothing and sleeves come in.

## Low-stamina wall flicker fix (22 Dec)
Test copy only: DYINGSEOULS_HybridViewmodel_Test.rbxl (module back to exact r4, then this fix). Main game not touched.
- Cause: the arms switched on at 1% of the walk-sprint range. V5.walk is 4.8, the same as walking speed, so walking into a wall with empty stamina sat right on the line and swapped the first-person arms and the real arms back and forth.
- Fix (arm gate only, V6/V7): arms come on above 0.3 of the range (about 7.4 studs/s) held for 0.12 s, and go off after 0.25 s at or under 0.05. Traversal still drops them at once. V6Hold still works. V5 table, camera and movement settings unchanged.
- Rough wall (trash bags + building, full stamina into empty): toggles during the bumping 9 -> 0.
- Clean wall: on once, off once. No double arms anywhere.
- Still possible: with Shift held and empty stamina, regen lets you sprint for about half a second (12 studs/s), so the arms come up once and drop. That is the stamina system, left as is.
- Module: ArmsV7/motion/round4/FirstPersonV5_withV7test_r4_flickerfix.module.lua (hash 35655:544922732)

## Remaining tests (22 Dec, V7 + fix)
Checked with a frame log (double arms, first-person arms in third person, hand jumps > 0.12 of the screen, errors).
- Turns +45 / -90 / +90 while sprinting: clean (largest hand move 0.104 per frame).
- 1st <-> 3rd person: while sprinting, five quick presses, during a slide, standing: clean. Real arms visible in third person after the camera fade.
- Stairs (test-only flight, 10 steps up and down): arms stay on, no toggles. One frame of 0.22 at the drop off the bottom step on the first run (0.105 on the second) - the existing quick lower when leaving the ground.
- Hang / shuffle: not tested. The hang only grabs ledges the client registers from the map; it could not be triggered by script (tried a test ledge and an AC unit). Needs a manual test.
- Visual check not done this time: Studio's 3D view went white on the owner's PC part way (Edit and Play). Logic results only.

## Waiting
Waiting for review. Nothing goes into the main game until approved.

## Independent Studio check — hang and shuffle blocked
Isolated DYINGSEOULS_HybridViewmodel_Test.rbxl, V7 selected. Staged an airborne approach to tagged L15693 and held W + Space. The normal controller reported hang L15693 and Ledge Hold. D and A produced no lateral travel. D direction matched the ledge tangent. Client error at ParkourClient line 1122, attempt to index number with 'Lerp'. Confirmed in Edit source that local held = rawMove() at 978 masks the CFrame from 362 and 657. Proposed fix for Claude — rename numeric held and its uses at 978, 982, 994 and 1042 to moveInput. Leave the CFrame at 1122 unchanged. Retest both directions, release, pull-up and sprint recovery. White 3D viewport and no solid surface confirmed at this tag, so visual contact remains unverified. No scripts edited. Main game not checked.


## V7 Final — last sprint revision (23 Dec)
Status: candidate, waiting for approval. Main game not touched. Nothing published.
- Test place: DYINGSEOULS_V7Final_Test.rbxl (from the test copy: V7 r4 + low-stamina flicker fix + `moveInput` rename).
- Untouched backup: DYINGSEOULS_V7r4_flickerfix_BACKUP.rbxl (and DYINGSEOULS_ArmsV7.rbxl as before).
- Module: ArmsV7/motion/final/FirstPersonV5_withV7final.module.lua (35870:344612565). ParkourClient 45963:257814752 and Config unchanged.
- Only the V7 value table changed (39 lines). Same V7 solver, springs, shoulder drive, wrist follow-through, timing lead, flicker gate, handover. No new animation system, no hand redesign, no sleeves.

### Changes
- Left: shoulder (2.4, -1.9, -1.1) -> (2.4, -2.2, -1.4), reach 0.9 -> 0.98, elbow pole 0.6 lower, mid-swing keys up to 0.05 further in, entry keys 0.02 out. Result: peak further in, less forearm across the corner, smaller hand, elbow still hidden.
- Right: shoulder (1.0, -1.6, -0.38) -> (1.3, -1.6, -0.6), reach 0.93 -> 0.95, fist roll 8-21 -> 14-33 deg (tilted inward), forearm twist -15..8 -> -22..-2, elbow pole further out, peak keys 0.02 in and 0.015 up. Result: thumb up and inward like LS, forearm on a diagonal, hand a little smaller.
- Both: entry/exit keys raised so each hand shows ~100 ms either side of its peak like LS (before it popped up later and dropped sooner).
- Tuned with an offline copy of the V7 solver + real 2.0 arm meshes (ArmsV7/motion/final/v7sim.py), then checked in Studio.

### Measured (same session, straight sprint, 12 strides)
| | LS | r4 | Final |
|---|---|---|---|
| Right in / peak / out | 0.865 / 0.789 / 0.734 | 0.855 / 0.805 / 0.732 | 0.868 / 0.794 / 0.715 |
| Right top / size | 0.694 / 4.5% | 0.709 / 4.50% | 0.705 / 4.24% |
| Left in / peak / out | 0.14 / 0.23 / 0.28 | 0.138 / 0.197 / 0.299 | 0.140 / 0.241 / 0.289 |
| Left top | 0.689 | 0.698 | 0.683 |
| Stride / left after right | 0.692 / 0.347 s | 0.68 / 0.34 s | 0.679 / 0.346 s |
- Left peak in r4 and LS is the skin blob centre. LS has a black sleeve, so its number is the fist only. Final's fist alone sits further in than LS's fist; the blob matches.

### Tests (Final, frame log: double arms, arms in third person, hand jumps > 0.12, errors)
All passed: 10+ straight strides, start/stop, repeated sprint, walk -> sprint, sprint -> walk, 45 / 90 / 180 turns, strafe A/D, stairs up/down (test-only flight), stamina exhaustion and recovery, sprinting into a wall (arms off once, stayed off), jump (arms stay as r4), vault -> sprint, slide -> sprint, 1st/3rd person, neutral and sunset light. Largest hand move per frame 0.135 at jump take-off (existing drop on leaving the ground).

### Files (ArmsV7/motion/final)
final_compare_straight_normal.mp4, final_compare_city_turns_neutral_normal.mp4, final_compare_city_turns_sunset_normal.mp4 (LS | r4 | Final, original speeds, lined up on one right-hand peak, LS not retimed), final_compare_straight_3xslow.mp4 (labelled retimed), final_strip_right_arm.jpg, final_strip_left_arm.jpg, raw/ (unmodified runs).

### Rating (honest)
Natural movement 8.5, similarity to LS 8.5, hand orientation/silhouette 8.5, fluidity 8.5, camera/footstep sync 9.5, stability 9.5 -> 8.7/10. Same scale: r4 about 8.2. Better than r4, not 9.5.
- Limits: bare 2.0 forearm (LS has a sleeve) and blocky 2.0 fist; small crease in the left fist (mesh); the dynamics (weight, follow-through) are r4's, only shapes/arcs changed.
- Continuous playback was not watched by Claude; reviewed frame by frame and as frame sheets. Owner should watch at normal speed.

## V7 Final — left arm joint fix (23 Dec)
Status: candidate, waiting for approval. Main game not touched. Nothing published.
- Test place: DYINGSEOULS_V7Final_Test.rbxl. Module FirstPersonV5 35870:344612565 -> 35997:286641264. ParkourClient 45963:257814752 and Config 1058:529061715 unchanged.
- Source: ArmsV7/motion/final/jointfix/FirstPersonV5_withV7final_jointfix.module.lua

### Defect (sunset comparison, 5.9-6.0 s)
- A second skin lump under the left forearm. It was the elbow and upper arm coming on screen.
- Cause: in V7 Final the left reach went 0.9 -> 0.98 and the shoulder moved. That straightened the elbow to about 10-23 deg (r4 about 52 deg).
- The 10% forearm extension is not the cause. Without it the elbow stayed straight and more upper arm showed. Kept.
- Elbow gap 0 and wrist tuck 0.15 (as designed) in every version. Wrist bend only 0-6 deg.

### Fix
- Left only: shoulder (2.4, -2.2, -1.4) -> (2.0, -2.2, -1.3), reach 0.98 -> 0.9. Keys, timing, poles, twist, forearm scale, right arm, camera all unchanged.
- Elbow bend back to 46-59 deg, elbow below the screen.

### Measured (straight sprint, before -> after)
- Left in / peak / out: 0.140 / 0.241 / 0.289 -> 0.138 / 0.264 / 0.303. Top 0.683 -> 0.665. Area 4.22% -> 4.06%.
- Left timing after right (in / peak / out): 0.258 / 0.342 / 0.424 -> 0.254 / 0.345 / 0.431 s. Stride 0.682 -> 0.680 s.
- The left hand now peaks about 0.02 further out and 0.02 higher than V7 Final (LS peak 0.23).
- Right arm code unchanged; its small number changes (area 4.24 -> 4.48%) are run-to-run/lighting variation in the skin mask.

### Elbow hiding check (frames 3-5 of the sweep)
- The elbow-hiding code rotates the elbow around the shoulder-wrist line until it is off screen (up to 53 deg at phase 0.54-0.59).
- Yes, it causes the diagonal -> upright turn: with it the forearm tilts 47 -> 58 deg on screen (+4 and +6 deg per frame); with it off the forearm stays diagonal (53 -> 40 deg, under 3.3 deg per frame) but 2.5x more upper arm shows (0.29% -> 0.73% of the screen).
- The hand roll (about 20 deg per frame at phase 0.49-0.56) happens with the elbow hiding off too. It comes from how the forearm and hand orientation is worked out (shortest turn from the rest pose, which gets unstable when the forearm points far from rest, 117-145 deg). The elbow hiding adds to it. This roll is what makes the hand look like a hook.
- Same code in r4. Not changed yet. Image: elbow_hiding_check.jpg.

### Regression tests (joint fix, frame log)
All passed: no double arms, no FP arms in third person, body arms hidden whenever FP arms show, no script errors.
- 13 straight strides, walk -> sprint, sprint -> walk, stop, repeated sprint, strafe A/D, 45 / 90 turns, 15 / 25 / 10 / 180 city turns (sunset), jump, 1st -> 3rd -> 1st person, stamina exhaustion and recovery, vault x3 -> sprint, slide -> sprint, stairs up and down, sprint into wall (arms off once, stayed off), neutral and sunset light.
- Largest hand move per frame 0.125 during the vault run (r4 and Final had 0.135 at jump take-off). All others 0.105 or less.

### Files (ArmsV7/motion/final/jointfix)
jointfix_compare_straight_normal.mp4, jointfix_compare_city_turns_sunset_normal.mp4 (LS | Final before | Final after, normal speed, LS not retimed), elbow_hiding_check.jpg, left_arm_isolation.png, left_arm_fixed_swing.png, first_person_swing_final_vs_fixed.jpg, raw/.

### Open
- Forearm turn and hand roll from the elbow hiding and forearm orientation. Waiting for approval before any change.

## Codex left arm test, December 23
Isolated copy only in Documents\ChatGPT\DyingSeouls\ArmReview\SprintTest.rbxl. Claude joint fix is the baseline. Removed stepped elbow hiding and resting-axis roll on the V7 left viewmodel. Used a stride-dependent camera-space diagonal, solved back from the wrist with a floating first-person shoulder, shifted wrist by (0.07, -0.17, 0.15) studs, kept 1.1 forearm scale. V5 camera, traversal, right arm, speed and avatar unchanged.
SprintComparison.mp4 shows baseline left and revised right at original speed. turns.mp4 includes scripted 180, stop/restart and jump input. Sampled frames only. Peak visible hand rotation between adjacent measured samples 5.77 degrees in the turn test. Blocky hand and wrist crease remain. No full traversal regression or sunset confirmation. No approval or integration.

### Forward rotation trial
Owner rejected previous flat left arm. ArmReview/SprintTest.rbxl now uses the right arm as a direction reference for the left forearm, with left wrist offset (-0.22,-0.12,0.12) and 0.09 tuck. Source FirstPersonV5.forward.test.lua. RotationComparison.mp4 shows previous vs forward, ForwardTurn.mp4 includes a scripted turn and restart. Sampled frames only. Hand is still angular. No full regression pass, approval or main game edit.

### Horizontal position and forearm angle review
ArmReview/SprintTest.rbxl is the isolated position trial. BeforePosition.rbxl preserves the earlier forward rotation. Source FirstPersonV5.position.test.lua. ArmPaths.mp4 compares Last Sunrise, before and revised at normal speed. ArcTurn.mp4 contains turn and restart test. Phase-based lateral offset and arm rotation around hand, left pivot depth reduced 9% to keep elbow out of view. Camera, timing and vertical animation curves unchanged. Estimated peak horizontal positions from top visible hand band on 320x180 grid, left 24.2% vs LS 23.9%, right 75.0% vs LS 75.0%. Reviewed sampled frames including scripted 180. Bare forearm is fuller, reference sleeve obscures exact angle. Nearby scenery can occlude hand. No approval or main game changes.

## ChatGPT baseline — final distance adjustments (23 Dec)
Status: candidate, waiting for approval. Main game, map and ledge data not touched. Nothing published.
- New baseline: ChatGPT's SprintTest.rbxl / FirstPersonV5.position.test.lua (ChatGPT\DyingSeouls\ArmReview). His files were only read, not changed.
- Isolated copy: ArmsV7/cgpt_adjust/SprintTest_ClaudeAdjust.rbxl (untouched copy: SprintTest_ChatGPT_baseline_BACKUP.rbxl).
- Module 36637:129829595 -> 36775:623085734. ParkourClient 45963:257814752 and Config 1058:529061715 unchanged. Camera, FOV, shake, speed, stamina, cadence, traversal unchanged.

### Changes (2 lines)
- Hand depth: right 1 -> 0.91 (about 9% closer), left 0.91 -> 0.855 (about 6% closer). The arm moves along the line from the camera through the hand, so each hand's screen path stays the same and only its size grows.
- Left forearm direction: up component .44 -> .30. Forearm about 3.5 deg flatter on screen (median -137.9 -> -141.4 deg); the hand position does not move.

### Tested before committing
- Tried: (0.91 / 0.855, .44), (0.91 / 0.855, .38), (0.91 / 0.855, .30). .38 changed the forearm only 1.5 deg, so .30 was kept.
- Upper arms: coloured test runs (upper arm magenta, forearm green, hand blue) show 0 upper-arm pixels for both arms in baseline and adjusted.
- Hand paths (straight, 10-13 strides, in / peak / out x): right 0.856/0.767/0.716 -> 0.863/0.768/0.713; left 0.135/0.184/0.279 -> 0.132/0.179/0.297. Top of hand: right 0.688 -> 0.682, left 0.690 -> 0.695.
- Size on screen: right 4.36% -> 4.95%, left 4.61% -> 5.12%.
- Timing unchanged: stride 0.679 -> 0.683 s, left peak after right 0.344 -> 0.338 s.
- Nearest visible arm part to the camera 0.16 studs (no near-plane clipping seen). No wrist seams or new hook shapes seen in the frame sheets.
- Bigger hands show a few frames earlier/later at the screen edge at entry and exit (expected from size).
- In both versions the arms switch off during the 35 deg corner turns and come back after (existing behaviour, not changed). One baseline run came back on the opposite arm; a second baseline run matched the adjusted run, so that was run-to-run variation.

### Files (ArmsV7/cgpt_adjust)
adjust_compare_normal.mp4 (Last Sunrise | ChatGPT baseline | Adjusted, normal speed: straight sprint, then 35 deg corners and a 180 turn; Last Sunrise is its straight-run footage), FirstPersonV5.adjusted.lua, stride_sheet_chatgpt_vs_adjusted.jpg, raw/.

## Adjusted version — two open issues checked (23 Dec)
Investigation only. Nothing changed. Adjusted values kept and frozen. Main game not touched.

### Skin protrusion under the left forearm (adjust_compare_normal.mp4, about 12.4 s)
- It is the end of the left upper arm (elbow end) peeking into the bottom-left corner. Confirmed with test colours (upper arm magenta).
- Only in the adjusted version, only at the fastest point of the 180 turn, for about 1 frame (0.08% of the screen). Not seen in straight sprinting or the 35 deg turns, and not in ChatGPT's baseline in the same run.
- Likely cause: during fast turns the hands are pushed sideways (turn lag), and with the left arm now 6% closer its upper arm reaches the corner. Not changed yet.

### Arms disappearing during cornering
- The arms do not switch off because of turning. They stayed on through all 35 deg turns and the 180 (turn speed up to about 300 deg/s).
- In the test route the character ran into a parked car (Seochon_Fill.car.F_car_079) right after the first corner. Shift and W were still held and walk speed stayed at sprint, but real speed fell to about 0.3 studs/s.
- The arm gate is speed-based (on above running speed, off after 0.25 s below it), so the arms correctly went off while blocked and came back when running resumed. Working as designed; the test route was the problem.

## Hands — final correction (23 Dec)
Status: candidate in the isolated copy (ArmsV7/cgpt_adjust/SprintTest_ClaudeAdjust.rbxl), waiting for approval. Main game not touched.
- Module 36775:623085734 -> 37442:982836865. Source: ArmsV7/cgpt_adjust/FirstPersonV5.hands.lua. Only the hand's own rotation and tuck changed; Roblox 2.0 meshes, distances, paths, elbows, camera, speed and timing unchanged.
- Right hand (frozen): wrist bent in 25/-10/-25 deg, hand 0.04 out of the forearm (was 0). Reads as a fist with the thumb crease.
- Left hand: thumb rolled up to the tip (40/80/-5 deg) and the wrist follow-through flex taken back out of the hand, so the thumb stays up while running. Tuck 0.09 -> 0.05.
- Left tested while running: 16 candidates over 4 runs, about 3 strides each, rise/peak/fall frames compared with LS. Final checked over 8 strides plus corners and a 180.
- Measured (straight): stride 0.680 s, left peak 0.340 s after right (unchanged). Left peak x 0.176 -> 0.181. The thumb makes the left hand's outline reach about 3% higher (top 0.685 -> 0.656) and 13% bigger on screen. Right unchanged.
- Known: a small rounded bump (heel of the hand) shows on the outer side of the left wrist. No gaps, no open hook seen.
- Files: left_hand_rise_peak_fall.jpg, left_wrist_gameplay_normal.mp4, hands_peak_closeup.jpg, raw/.
