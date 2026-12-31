---
title: Dying Seouls Movement Checks
tags: [dying-seouls, animation, qa]
---
# Movement checks by family

> [!important] Animation validator · skill 1.3
> For every animated candidate run the shared validator on its own evidence. Use the control and the failure case first. Report technical gaps separately from 1× visual judgment. The historical Low Vault command is only for that archive. See [[Skills/dying-seouls-animation/validation|Validator instructions]] · [[Animation validation — Low Vault 01 evidence|Low Vault results]]

> [!important] Labeled working avatar · v2
> Use the labeled Robloxian 2.0 R15 from setup through every technical demo. Character-left blue and right orange, explicit text at knees, feet, elbows and other joints, visible FRONT and contact markings. Require labeled proof before posing and a labeled 1× diagnostic for motion. Pair it with a clean check of the same rig. The regular dressed avatar alone cannot satisfy this review. Keep overlays out of gameplay and exports. See [[Character Animation — Rig Labeling and Debug Standard]] and [[Dying Seouls — Claude movement prompts]].


[[Dying Seouls Animation Skill]] · [[Parkour Animation Development Standard]] · [[Movement Fix Log]]

> [!important] Read only the relevant sections
> Past measurements describe specific builds. Recheck them in the active copy. Use the latest owner decision and record the candidate ID. Suggested poses and previous tests grant no integration approval.

## Walk, sprint and first-person arms

[[First person camera V5 - integration]] · [[First person arms V7 - test]] · [[V5 camera enters walls - high priority]]

- Check the support leg against the opposite arm, pelvis travel, shoulder counter-rotation, foot roll and stride continuity. No planted-foot skating, weightless knees or mirrored piston swings. The owner's Studio review overrides Blender preferences.
- Protect the V5 baseline including 80° first-person FOV and 0.25° configured roll. Verify actual settings and viewport before comparing. Separate the configured angle from measured gameplay roll. Preserve the project's approved camera and clean third-person view.
- Use plain 2.0 hands. Keep gloves and sleeves for customization. Avoid sculpted fingers, hidden seams disguised by cuffs and camera changes to force a match. Check the thumb projecting beyond the forearm throughout rise, peak and fall. Watch both a bright background and a sunset silhouette for hooks, stumps, wrist rings and elbow protrusions. A correct static pose can roll away at speed.
- Record hand-only area separately from visible forearm or sleeve area. Use the same landmark and normalized screen coordinates at entry, peak and exit. Historical comparisons used about 0.68 s per stride and 0.34 s between hand peaks. Report capture resolution and frame uncertainty. Avoid tuning sub-frame differences from a single 30 fps stride.
- Diagnose elbow hiding, shoulder reach, twist and wrist follow-through separately. Use colored segment masks to identify any bump. Test fast turns in both directions on a clear route and independently stop against a wall. Log horizontal velocity, stamina, action state and arm visibility. A collision can interrupt a sprint legitimately. Check for flicker, duplicated arms, exposure in third person and clean handover on the first traversal frame.

## Jump, landing, drops and rolls

[[Jump and Landing - Animated Candidate]] · [[Jump and Landing - Heavy Landing Pass]] · [[Jump and Landing - Final Polish List]] · [[Stamina jump cost fix]]

- Standing, walking, sprint and both take-off feet. Match the grounded foot and outgoing stride. Show extension at take-off without delaying input. Check the trailing knee under the hips, landing reach and compression after visible contact. Avoid a T-pose and repetitive sprint arms in the air.
- Verify light 3-stud, intermediate 6-stud and heavy 12-stud drops from rest and sprint. Treat the highest pose as extrapolated until supported. Track contact, minimum hip height, chest and arm follow-through and one continuous recovery. Reject a bounce, double dip, freeze or premature restart when input changes. Check either side of the active hard-landing threshold and both roll outcomes without adjusting damage or speed rules.
- Check steep downward views, boot and shin clearance beside curved walls and roof edges, first-person shadow, roll exit and landing hands. A visual leg offset can penetrate geometry. Check repeated jumps and stamina charges separately from pose quality. Preserve V5.

## Slide and crouch

[[Sliding — Reference, Animation and Testing]]

- Check the proposed right hip and supporting right hand, leading left leg, folded right knee and balancing left arm against the authorized reference. Track pelvis descent, floor travel, clearance, release, foot recovery and first running contact. Judge a moving palm against intended travel. Do not lock a sliding contact in space.
- The earlier 0.9 s slide had a seated overlay from about 0.17–0.72 s. Inspect PosePlayer, Traversal02 and the active clip before changing keys. Check soles and actual hip clearance from floor level. Test a solid low beam, side walls, turns, low stamina, repeated slides, crouch exit and sprint recovery. Check headroom through the whole transition.
- First person should read clearly at the edges with the center usable. Inspect both legs, left hand, the chest crossing the camera near recovery and any extended feet near walls. A Blender-only pose review or a white viewport cannot verify gameplay. Confirm hand-keying and pose approval separately.
- Learned from Slide03 (28 Dec, test copy, not approved yet):
  - A solid beam lower than about 4 studs stops the player even when the visible body fits. The invisible root box top stays at 3.97 during a slide. Check whether the obstacle is solid before blaming the pose.
  - The hip part collides too. Keep it about 0.06 over the floor and let the thigh carry the contact, or physics lifts the whole body.
  - The slide camera sits at a fixed spot. Check the collar and sleeves from 0.10 to 0.16 s and from 0.6 to 0.9 s, from several sprint steps. One clean recording can miss a one-frame flash.
  - Blend free arms and legs by joint turns. Blending by foot or hand position made them spin.
  - Restart the sprint on the step that matches the end pose. For Slide03 that is clip frame 26.43 of 30.
  - Test a wall close to the supporting hand. A hand 2 studs out goes through it.
  - Studio pictures come out white when its window is minimized.
- Learned from Slide03 V3 (28 Dec, test copy, not approved yet):
  - Turning off only the root box and adding a short box in its place lets the body under a beam while walls, posts and floors stay solid. Changing the collision group made the body lose the floor.
  - Don't resize the root box. The Roblox camera reads its size.
  - Check where a slide ends, not only where it passes. Going from lying back to crouching lifts the head unless the chest folds first and the chin goes down.
  - A crouch that is lowered must not start its blend from an already lowered pose, or it goes down twice.
  - A planted foot can slide sideways while its forward position is still. Measure the toe point in both directions.
  - For outside cameras use third person. In first person the body turns to face the camera and the test is wrong.
  - Tell other players when a pose waits, or their copy of the character stands up inside the ceiling.

## Vault, climb and mantle

- Classify the move from observed supporting hands, foot use and obstacle dimensions. Distinguish speed, safety and two-hand vaults. Check approach stride → final planted foot → reach → loaded palm → hip clearance → release → landing step → return to running. For a safety vault verify the supporting foot. For two hands verify each contact separately. Preserve incoming momentum and real duration.
- Separate a knee-high step, vault, direct climb and pull from hang in logs. For a mantle check grip, chest reaching the lip, center of mass passing over it, supported knee or foot, hand release and a stable stand. Test shallow and deep tops, low headroom, oblique approaches and blocked exits. Look for teleportation, floating palms and legs kicking above the torso.
- Learned from [[Speed Vault 01 — Reference, Poses and Testing]]:
  - Lower the body first, then place the hand. If the body is lowered afterwards, the hand sinks into the obstacle by the same amount.
  - Check that the hips stop rising once the hand is off. If they still go up, nothing is lifting him.
  - Check that the takeoff foot still pushes when the move starts. The root box can already be going up.
  - Test on a solid barrier, and measure the real shoe and hand shape, not the joint.
  - Stamina can run out after a few vaults in a row. Check that the state really says vault before measuring.
- Learned from [[Speed Vault 01 — Correction Pass]]:
  - Check the way between two poses, not only the poses. Two clean poses can still blend through the obstacle.
  - Measure the whole shoe. Heel and toe alone miss the middle.
  - Roblox reports speed 0 while a script moves the body. Work the speed out from how far he moved.
  - Test early, normal and late presses. A fixed landing spot with a fixed time makes late presses slower.
  - Look at the free arm in first person too. A good arm from outside can look like a hook from the player's eyes.
  - In the test place K turns the sleeves on. Keep them off for pictures.
- Learned from [[Speed Vault 01 — Animation]]:
  - Run the motion on the distance to the obstacle, not on a clock. Then the hand and shoes still fit when he presses early or late.
  - While the takeoff foot pushes, keep the pose at floor height even if the root box already rises. Otherwise the foot leaves without a push.
  - Pick the takeoff foot from the running cycle. If no foot is down, use the one that comes down next.
  - A press before he is in reach starts the normal jump first. Test that too.
  - In first person check the frame right after a move ends, and test diagonals. An arm can flash for one frame or look cut off at the elbow.
  - High barriers need the elbow over the edge before the hand comes down. Measure the forearm, not only the hand.
  - When cutting recordings into comparisons, count frames. Jumping to a frame number is off by several frames in Studio recordings.
- Learned from [[Speed Vault 02 — Final Correction Pass]]:
  - A longer time at the same speed needs a longer way. Work out the available distance first, then the time.
  - On a late press take less time, not less speed. Keep a shortest time for getting the hips over the edge.
  - Time on the floor counts too. Taking the weight while running on costs no speed.
  - Keep a hand low in first person after the legs leave. That cut the empty screen from about 0.45 to 0.2 s.
  - Test a wall beside him and little floor behind. The free arm and the chest go into them even when the feet fit.
  - The free arm can already be inside the barrier in the sprint before a diagonal vault.
  - Compare how far the back tips next to Last Sunrise. Measure ours, judge theirs by eye, and say so.
  - Other Studio windows in Play can pull the test down to a few frames a second. Check the frame rate before trusting a run.
- Learned from [[Low Vault 01 — Reference, Poses and Testing]]:
  - Check speed and lift in the code before posing. If the body leaves the floor in the first frame, no pose can show a push-off.
  - Take the first and last pose from frames of the real walk. Then the poses in between have something to match.
  - Look at a planted arm from the front too. From the side a folded elbow can look fine.
  - Hide the neighbour figures when filming a row of poses. Their hands get into the picture.
  - Test place figures far from the player may not be loaded. Load them before filming.
- Learned from [[Safety Vault 02 — Reference, Poses and Testing]], still poses only:
  - In a safety vault the top shoe leaves before the hand. Check that order against full footage first.
  - Look from above with the upper body hidden. That shows whether the leg really has room between hand and shoe.
  - Measure the sole against the depth of the top. A 1.2 sole does not fit on a rail.
  - Compare barrier height with hip height, for the footage and for our body. A box at hip height and one at chest height are different moves.
  - In first person the head can be past both supports. Then nothing shows without a forced look down.

## Catch, hang, shuffle, release

[[Hang controller fix - test results]]

- Check the actual ledge registration, wall, walkable top and overhead clearance before blaming motion. Compare ledge coordinates with real geometry. A floating marker or failed standing probe is a map or eligibility issue. Never move ledges to pass a pose test. Verify the intended input reaches catch and hold rather than direct climb.
- Inspect both visible palms meeting the lip and fingers wrapping before the body settles. Document fixed-mesh limits. Absorb momentum through shoulders and elbows, then let hips and feet settle. Hang should carry weight with restrained secondary motion.
- Rightward travel loads the left grip, releases and reaches with the right, establishes the new right grip, shifts the torso, then repositions the left. Reverse anatomical roles for left. Test each direction, consecutive reaches, reversal, end stops, release, drop, pull-up and return to sprint. Reject simultaneous hand release, an unsupported lateral glide and wrist-only proof of grip.

## Combat, props and new moves

Keep all actors in a fixed witness view. Track both grips, prop axis and tip, body preparation, impact, recipient reaction, follow-through and recovery. Remove trails and effects for a separate diagnostic take. Check readable spacing and believable balance. For unfamiliar actions first identify support, intent, contact, camera visibility and the playable exit. Mark unknowns before proposing keys.

## Review matrix

Run applicable checks and explain omissions. Include starts and stops, interruptions, strafing, 45°, 90° and 180° turns both ways, stairs, uneven ground, stamina depletion and recovery, perspective switches, death and respawn, restart, different frame rates and a second-player view where available. Check real Studio output and normal light plus sunset. Keep isolated geometry separate from a city test. Never report scripted input as a human steering test.

Use standard §14 weights for a complete review. Physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. With missing views report qualitative findings and unverified categories. A visible defect remains open even if the numbers pass.