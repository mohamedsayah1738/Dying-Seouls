# Jump and Landing - Animated Candidate

23 Dec 2026. Follows [[Jump and Landing - Breakdown]] and [[Parkour Animation Development Standard]].

**Status, 24 Dec: Mohamed and ChatGPT are satisfied with the jumps and the lighter landings for this stage. The corrected 12 stud landing is the preferred candidate: [[Jump and Landing - Heavy Landing Pass]]. Leftovers: [[Jump and Landing - Final Polish List]]. Not integrated.**

Everything is in `ParkourAnim\01_Jump\animated\` (six videos, report PDF, `source\`).
Test copy: `ParkourAnim\01_Jump\JumpDiag_Test.rbxl`
Before this work: `backups\JumpDiag_Test_before_animation.rbxl`. Also ServerStorage.Backups.BeforeJumpAnim_2026-12-23 inside the test copy.

## How it is built
- ReplicatedStorage.Parkour.Jump03 (new): builds the jump, fall and landing from the approved poses. Curves, not straight blends. Chest, head and arms follow with small delays. Feet are pinned to the ground by leg IK.
- ReplicatedStorage.Parkour.JumpFP (new): first-person arms and legs, on the player's own screen only.
- JumpPoses and JumpPoseData (revision 2) copied next to them.
- Changed: MovementAnimations, PosePlayer, ParkourClient (two lines).
- Not changed: FirstPersonV5, Sprint09, Jump02, Config, FirstPersonBody, CameraModeToggle, network scripts.
- In first person the hidden real body keeps the old clips, because the V5 camera rides on its head. Other players see the new ones.

## Measured
- Press to moving 16-17 ms, unchanged.
- Planted foot slide 0.000-0.006 on sprint jumps, 3 and 6 stud drops, 0.006-0.063 on 12. Standing 0.16 in total.
- Left arm in 0.12 s, highest 0.25-0.27, out 0.48-0.50. Both hands low 0.65-0.77. Sprint arm of the correct stride back at 0.85-0.87.
- FOV 80. V5 eye in the air matches the old version within about 0.002 studs.
- 0.035 ms per frame in the air, 0.048 ms on landing.

## Leg offset (first proposed as 1.3 studs)
Unrestricted it goes into walls. It is now 0 to 1.7 studs, cut down by checks against nearby walls, and small when looking steeply down. Left over: up to 0.18 on curved surfaces, single frames up to 0.58 beside a parapet, and one street run in six with 0.72 (not reproduced).

## Remaining defects
- Walking jumps are a blend of approved poses, not an approved pose.
- Looking steeply down: last sprint hand visible for about 0.15 s after takeoff, and a thin strip of the real shirt can show.
- First-person shadow follows the old clips.
- Right arm answers only on falls over about 12 studs, or on landing.
- Rolls, crouch jumps and very small steps keep the old clip.
- 12-stud landing is an experimental extrapolation. Corrected on 24 Dec, see [[Jump and Landing - Heavy Landing Pass]].
- Not tested with a real second player, or with map textures.

## Before any integration
- Needs Mohamed's approval of this exact candidate.
- Remove JumpTest_TESTONLY and the other test items (JumpPoseData_r1, JumpPoseStage, JumpPoseDummy, JumpFPProto, JumpFPStates).
- [[Stamina jump cost fix]] stays separate.
- [[V5 camera enters walls - high priority]] stays separate.
