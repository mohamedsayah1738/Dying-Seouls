# First person arms V6 (test, not in the game)

Status: test only, round 2 (22 Dec 2026). Not in the main game. Version 227 untouched. Waiting for Mohamed to review and approve.

## Where it is
- Test copy: DyingSeouls/DYINGSEOULS_ArmsV6.rbxl (a byte copy of the v227 + stair fix place, script hashes checked against v227 before any change).
- Press N in a playtest to switch V5 / V6. A label at the top shows which one is on.
- Inside the copy: ReplicatedStorage.Parkour.FirstPersonV5 has V6 added next to V5. The V5 code is unchanged (V6 is only added lines). The approved V5 module is backed up at ServerStorage.Backups.FirstPersonV5_V5approved.
- Test-only script: StarterPlayer.StarterPlayerScripts.ArmsV6Toggle (N switch, label, live tuning). Never goes into the game.
- Source copies: DyingSeouls/ArmsV6/FirstPersonV5_withV6test.module.lua and ArmsV6Toggle.client.lua.

## Not changed (locked)
Camera roll 0.25, FOV 80, vertical bob, camera rhythm, sprint speed, stamina, third person animations, stair fix, parkour. V6 only moves the first person arm parts.

## What was measured (Last Sunrise 1221 (1).mp4, 0:05 to 0:08.3)
Skin tracking at 30 fps. After 0:08.3 the view turns, so the left hand data after that was not used. Clip 0127 was not usable (the brick walls fooled the skin mask).
- Stride 0.667 to 0.700 s (ours 0.683).
- Right hand: comes in at the bottom right (x 0.87), rises to its top at 0.69 of screen height, then moves inward and down (x 0.71). About 0.21 s on screen. Rise about 0.10 s, fall about 0.11 s.
- Left hand: starts half a stride after the right. Top at 0.69, x 0.14 to 0.29 inward. Its black sleeve forearm shows from the corner.
- Hand roll through the swing: right 16 to 25 degrees, left -9 to +32 degrees (blob angle).
- Cannot be measured from the footage: elbow and shoulder (off screen), exact wrist bend. Left hand looks about a third the size of the right in LS. I could not find why from the footage, so I did not copy it.

## V5 vs Last Sunrise (before changes)
- V5 hands go straight up and back down the same path. LS hands sweep diagonally inward.
- V5 forearm is vertical under the hand. In LS the forearm comes in at an angle from the screen corner.
- V5 hand has no roll through the swing.
- V5 left and right are mirror copies.

## What V6 does
- Hand path follows key points taken from the LS footage (position and roll through the stride), then corrected in 3 measured passes.
- Shoulder wide and low, elbow pointing out, so the forearm comes in diagonally from the corner like LS.
- Hand follows its path on a spring (follow-through, no snap at the turnarounds).
- Small shoulder push and lift with each swing.
- Hands lag slightly when turning (inertia), limited to 0.25 studs.
- Wrist bends a little against the hand's speed.
- Left and right use different paths (not mirrored).
- Arms still hide in the air, in parkour moves and when not sprinting, same as V5. V6 now restarts cleanly after they come back.

## Results (in-engine, same street spot, same pitch)
Error to the LS hand paths (screen units, both hands, each stride phase):
- V5: 0.095 overall, sideways path 0.105, height 0.079
- V6 (before the wide shoulder change): 0.054 overall, sideways 0.011, height 0.051
- V6 final: right hand path enters x 0.88, top 0.68, exits x 0.69 (LS 0.87, 0.69, 0.71).
Jitter check (largest hand move in one frame): V6 0.066 to 0.079, V5 0.080 to 0.081. No NaN. During turns V6 0.048 to 0.064, V5 0.074 to 0.081.
Upper arm: a small piece shows at the screen corner at times (up to about 2% of the screen box). V5 shows none.

## Videos (DyingSeouls/ArmsV6/)
- ArmsV6_LS_V5_V6.mp4: Last Sunrise | V5 | V6, 7 s, normal speed. Synced by the right hand top.
- rec2_V5.mp4 and rec2_V6.mp4: full 10 s straight sprints, same start, full stamina.
- V6_turns_jump_stop.mp4: sprint, 90 and 180 degree turns, jump, stop.
- No hashes yet: hash these from the copies on this PC before any approval record (the upload folder rewrites MP4s).
- 30 fps only: Studio capture and the LS clip are both 30 fps, so 60 fps was not possible.

## Not tested yet
- Stairs, vault, slide, climb, first/third person switch, other frame rates (cannot set frame rate from here).
- The turn test ran into a building. One frame showed a large forearm across the top left while facing a wall. Needs checking before approval.

## Round 2 (22 Dec 2026)
### Forearm across the screen in turns
- Cause: the turn lag pushed the hands the wrong way (they led the turn instead of trailing it) and by too much (up to 0.25 studs). In a fast turn this swung the left forearm in toward the middle.
- Fix: hands now trail the turn in screen space, at most 4% of the screen width, and each hand stays on its own side (never past 42% from its edge).
- Repeated 90 and 180 degree turns: no arm crossed the middle.

### Hand shape and orientation (R15 2.0 kept)
- R15 2.0 hand mesh is about 0.76 x 0.94 x 0.75 studs with an open thumb. The LS hand is a closed low-poly fist seen from the thumb side.
- V5 and the first V6 showed the back of the hand with the fingers toward the camera.
- Now: hand turned 30 degrees about the forearm so the thumb side faces the camera, and the right hand leans 15 degrees more inward. It reads as a fist like LS.
- Right arm a little bent (reach 0.82) so the right hand sits closer and bigger, like LS. Tried the same on the left: it got too big and showed the open wrist, so the left stays straight.
- Tried moving the left shoulder further forward to make the left hand smaller: the upper arm and sleeve edge come into view. Not used.
- Main reason the LS left arm looks smaller: its forearm is a black sleeve, and only the small fist is skin. Our forearm is bare skin (the avatar's shirt doesn't cover it). This is a clothing and mesh difference, not something the movement can fix. Only fix would be a sleeve on the first person arms. Not done; your call.

### Visibility, coverage and timing (neutral light, skin pixels, 7.5 s of running)
- Right hand on screen: LS 26% of the time, V5 17%, V6 28%.
- Right hand size when visible: LS 2.9% of the screen, V5 1.7%, V6 2.5%. Biggest: LS 5.4%, V5 4.5%, V6 4.9%.
- Left hand on screen: LS 28%, V5 17%, V6 20%. LS left is mostly black sleeve, so its skin numbers are small.
- Stride timing: our stride 0.683 s, LS 0.667 to 0.700 s. The right hand peaks about 0.12 of a stride after it appears in LS and about 0.17 in V6.

### Traversal and camera tests (V6)
- Slide, vault and climb: the arms hide and come back cleanly. During those moves the body's own arms show (same as V5).
- Jump and land: arms hide in the air and come back on landing.
- Stairs (the stair-fix spot): camera 0.92 to 1.40 above the root, same system as V5. V6 does not touch the camera.
- First/third person switch (V): arms go off in third person and come back in first person.
- Found and fixed: when speed hovered around walking speed (pushing into a wall after a switch), the arms flickered on and off every frame. V5 does the same (42 flips in the test). V6 now holds them for 0.25 s (6 flips). V5 is unchanged.
- Frame rate: can't be changed from here, not tested.

### New videos (DyingSeouls/ArmsV6/)
- ArmsV6b_LS_V5_V6_straight.mp4: LS | V5 | V6, neutral light, same street, synced by the right hand, normal speed, 30 fps.
- ArmsV6b_turns.mp4: LS turn (reference, not synced) | V5 | V6, 90 then 180 degree turns.
- V6b_traversal.mp4: slide, vault, climb (recorded just before the right hand was brought closer).
- Neutral light is test only (set while recording, not saved in the place).
- V5 and V6 start at the same spot, but their stride phase differs. So in the synced video the V6 runner is a few studs further along.

### Test-only bits to remove before any integration
- ArmsV6Toggle script (N switch, label, V6Tune live tuning).
- The V6Hold line in _drawArms (freezes the stride to look at a pose).
- The attribute overrides V6Lead, V6RShoulder, V6LShoulder.

## Self rating
8.3/10. The hand path, turn behaviour and right hand look are now close to LS. Not 9.5: the left forearm is bare skin where LS has a black sleeve, the R15 2.0 open-thumb hand is not a real fist, and our right hand peaks a little late in the swing.

## Round 3 - fist and sleeve (22 Dec 2026, test copy only)

### What was made
- Made in Blender: FP_FistSleeve.blend (DyingSeouls/ArmsV6/).
  - Fist: curled running fist, relaxed thumb, knuckle bumps. 948 triangles in the game.
  - Sleeve: dark charcoal (40, 40, 44), Fabric material, wrist cuff, a few folds. 936 triangles.
- In the test copy: new ModuleScript ReplicatedStorage.Parkour.FPArmMeshes holds the mesh data. FirstPersonV5 builds them on the client with EditableMesh.
- First person only. They sit in the first person arm model. The R15 2.0 character and third person animations are not touched.
- Fist size: fistScale = 1.3 (1.2 looked small, 1.4 too big against the cuff).

### Toggles (test only)
- J = fist on/off, K = sleeve on/off, N = V5/V6. The label at the top shows all three.

### Right hand timing (checked over 8 strides against 4 LS strides)
- LS: up to peak 0.083 s, on screen 0.200 s, top 0.68-0.69.
- V6 before: up to peak 0.116 s, on screen 0.233 s.
- V6 now (R keys compressed x0.82): up to peak 0.100 s, on screen 0.200 s, top 0.69.

### Left hand visibility
- LS 28%. V6 now 30% with fist and sleeve. Swing not changed, the bigger fist and sleeve reached it.

### Unchanged
- V5 camera settings, speed, FOV, stamina, V6 turn fixes.

### Videos (DyingSeouls/ArmsV6/)
- ArmsV6c_LS_V6_V6new_straight.mp4: LS | V6 round 2 | V6 new, synced strides, neutral light.
- ArmsV6c_turns.mp4: LS | V6 round 2 | V6 new, 90 and 180 degree turns.

### Not checked yet
- Traversal (slide, vault, climb) with the new meshes.
- Inside of the sleeve cuff from odd angles.

### Test-only bits to remove before any integration
- ArmsV6Toggle script, V6Hold, V6Tune, FPFlip attribute.

### Self rating
- Fist mesh 6.5/10 (reads as a fist, but faceted and the thumb is blocky).
- Sleeve 8/10.
- Overall V6 about 8.6/10.

## Independent V6c Studio review

Tested in DYINGSEOULS_ArmsV6.rbxl with the N switch, fists and sleeves enabled for V6. Temporary straight lane and obstacles in Play only. Same approach at 13.5 studs/s, first person 80 FOV, default slide boost retained. These are normal-speed captures with differing start offsets. Compare by action onset. No integration approval.

- Vault 3.2 studs high. Compare around 1.73–1.79 seconds. At 0.12 s into Physics the left hand projected to (280,686) in V5 and (281,685) in V6 on an 812 px high viewport. LocalTransparencyModifier was 0 in V5, 1 in V6. V6 showed the body hands at 0.25 s when the left hand was already below the frame. This tests visibility, not exact palm contact.
- Slide. From the first FOV increase the avatar hands became visible after 0.35 s in V5 and 0.59 s in V6. See the right side at 2.01–2.32 s.
- Climb 6.5 studs high. Both completed. V6 handed off at 0.23–0.25 s, close to first visible hand entry. Both hands visible near 1.88 s. Dark sleeves give way to bare arms.
- Suspect FirstPersonV5_withV6test.module.lua, _drawArms around lines 294–300. Limit v6Seen hold to normal grounded locomotion near walk speed. Immediately clear on traversal and restore avatar arms before contact. Avoid duplicate hands. Preserve camera and movement settings. Retest the wall-push flicker and traversal before smoothing the fist.
- Last Sunrise comparison applies to sprint only. No matched traversal reference in the supplied V6c clips. No multiplayer or frame-rate sweep.

[Matched Studio recordings](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/V6c_Studio_Review.zip)

## Round 4 - traversal arms, smooth fist, sleeves everywhere (22 Dec 2026, test copy only)

Started from ChatGPT's independent V6c review (DyingSeouls/ChatGPT/V6c_Studio_Review.zip).

### 1. Traversal arm visibility (fixed)
- Cause: the 0.25 s anti-flicker hold in _drawArms also ran during vault, slide and climb, so the sprint arms stayed up too long.
- Fix: ParkourClient now passes its mode to FirstPersonV5:step. In slide, vault, climb and hang the sprint arms let go on the first frame. The hold now only runs in normal movement (wall push, jump take-off).
- A knee-high step-up counts as normal running (it is a "Move" with no hands), so stairs and step-ups do not drop the arms.
- Results (same frame log for every run, onset = first frame of the move):

| Test | V6c (ChatGPT) | Improved V6 | V5 (same measure) |
|---|---|---|---|
| Vault: sprint arms after onset | held | 1 frame | - |
| Vault: real hand on screen | 0.25 s | 0.10 s | - |
| Slide: real hand on screen | 0.59 s | 0.415 s | 0.416 s |
| Climb: sprint arms after onset | 0.23 s | 0 frames | - |
| Climb: real hands on screen | - | 0.22 s (when the animation brings them up) | - |
| Frames with both arm sets visible | - | 0 | - |

- Wall-push fix kept: V6 lowers the arms once, no flicker. V5 still flickers there (checked).
- Jump, landing, stairs: no arm drop-outs. First/third person switch (V key): arms and sleeves go away in third person and come back at once.

### 2. New fist (Blender)
- FP_FistSleeve.blend, object FP_Fist2. Built with the "fistgen" text block in the file.
- One smooth curled finger mass, 3 soft finger grooves, soft knuckle bumps, rounded thumb resting on the index finger, smooth wrist, light palm crease.
- Lines are slightly darker by vertex shade (no black outlines, no texture). No normal map: the shading comes from the shape.
- 1202 vertices, 2400 triangles. Stored packed in FPArmMeshes (10-bit vertices, 11-bit indices). fistScale stays 1.3.
- Old blocky fist is no longer in the test copy (it is still in the .blend as FP_Fist_R_low).

### 3. Sleeves during traversal (fixed)
- When the sprint arms are off in first person, the real arms get the same charcoal sleeve on the forearm and a charcoal upper arm. First person only.
- The sleeve now has an inside, so the open cuff no longer shows skin through it.

### Locked settings
- Not changed: V5 camera, 0.25 roll, bob, FOV 80, sprint speed, stamina, third person animations, staircase fix, parkour, R15 2.0.

### Videos and images (DyingSeouls/ArmsV6/)
- ArmsV6d_straight_LS_V6c_V6improved.mp4: Last Sunrise | V6c | improved V6, strides synced, normal speed.
- ArmsV6d_turns_LS_V6c_V6improved.mp4: LS reference | V6c | improved V6, 90 then 180 turns (synced by the turn).
- ArmsV6d_traversal_V6c_vs_V6improved.mp4: ChatGPT's V6c clips next to the improved V6 (vault, climb, slide), synced by the start of each move.
- ArmsV6d_traversal_more.mp4: ledge grab, jump + vault + stairs + 1st/3rd person switch, wall push.
- ArmsV6d_fist_closeups.png: Blender views and in-game right and left fist.

### Outstanding issues
- Hang (holding a ledge and shimmying) was not reached in the tests. The 12 stud ledge turned into a jump-up climb. Hang uses the same code path ("Hang" mode), but it has not been seen on screen.
- Knee-high step-up (no-hands hop) not tested on its own. The 2 stud box was vaulted instead.
- Very close up in a climb, the sleeve cuff edge looks a bit ragged from the inside.
- Pressed against a wall, the camera sees through the wall. This is the V5 camera (also in V5), not the arms. Camera is locked, so it was not touched.
- The turn and wall tests ran on a flat test lane, not the city map.
- One third-person frame right after switching shows the arms hidden (Roblox's own zoom fade). Same in V5.

### Test-only bits to remove before any integration
- ArmsV6Toggle script (N, J, K, label, V6Tune), V6Hold, FPFlip attribute.
- V6dTestTools_TESTONLY LocalScript (neutral light, frame log).
- Workspace folder V6dTestLanes_TESTONLY (lanes, posts, turn pad, walls, stairs, at Y 300).

### Self rating
- Fist 8/10: smooth and reads as a relaxed fist. Finger lines are soft, maybe too soft at a distance.
- Sleeves 8.5/10: continuous now, cuff edge close up is the weak spot.
- Traversal handover 9/10.
- Overall similarity to Last Sunrise about 8.8/10. Not 9.5 yet: LS hands are larger and more detailed, and the remaining gap is mostly fist size and the left hand's swing shape.
