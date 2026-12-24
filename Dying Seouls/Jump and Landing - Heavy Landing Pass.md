# Jump and Landing - Heavy Landing Pass

24 Dec 2026. One correction pass on the 12 stud landing only. Follows [[Jump and Landing - Animated Candidate]].

**Status, 24 Dec: preferred candidate (Mohamed). No more landing changes for now. Isolated copy only. Not integrated, not published.** Leftovers: [[Jump and Landing - Final Polish List]]

Files: `ParkourAnim\01_Jump\heavy\` (three videos, `source\`)
Test copy: `heavy\HeavyLanding_Test.rbxl`
Saved copy of the preferred candidate: `backups\HeavyLanding_PreferredCandidate.rbxl`
Comparison copy with the old landing: `heavy\HeavyLanding_Before.rbxl`
Rollback: `backups\JumpDiag_AnimatedCandidate.rbxl` (unchanged). `JumpDiag_Test.rbxl` was not touched either.

## What was wrong (Measured)
- Sprinting, the hips dropped to 1.50 studs, bounced up to 1.88, then dropped again to 1.41. The knee clearance code was lifting the whole body. The deep pose never showed.
- Offline, every sprint drop from 10 to 14 studs had about the same depth (1.41).
- For one frame at contact the feet were drawn up to 0.78 studs over the ground.
- The body reached its low pose and waited there.

## How the landing is picked
- Fall height becomes a level in 1.5 stud steps. 8 studs and up is a hard landing, the same limit as the roll.
- The new poses are only used for hard landings, and fade in with the level: a third at level 5, two thirds at level 6, full from level 7. In the game a 10 stud drop came out as level 5 and a 12 stud drop as level 7.
- Drops of 7 studs and less never reach the new code.

## What changed
- Jump03: a separate heavyLanding part, legs reach ahead before contact, hips keep falling after contact, chest and arms follow later, eased knee clearance, a real step out of the crouch.
- JumpPoseData: nine new poses (HP and HT for the end of the fall, H1 to H3 moving, S1 to S4 standing). Old poses untouched.
- MovementAnimations: hard landings only. Starting to move, or letting go of the keys, continues from the crouch instead of cutting away.
- Not changed: JumpFP, V5 camera, Sprint09, Config, ParkourClient, speeds, roll and damage limits.

## Measured, sprinting, in the game
| Drop | Lowest hips before | After |
|---|---|---|
| 3 studs | 1.96 | same |
| 6 studs | 1.73 | same |
| 8 studs | not measured in the game | 1.76 |
| 10 studs | not measured in the game | 1.45 |
| 12 studs | 1.41 | 1.14 |

Standing still, 12 studs: 1.10 after. Walking: 1.15 before, 1.14 after, without the bounce.
Knees at the lowest point about 115 to 128 degrees. Deepest torso lean about 68 degrees.

## Protected movements
- Offline, same input: standing jump, both walking jumps, eight sprint jump phases, 3 and 6 stud drops give exactly the same pose on every frame (difference 0.0).
- In the game: same states and matching body numbers. Small differences come from frame timing.

## Where it comes from
- Measured motion capture: knee bends of 116 to 134 degrees in soft squat landings from 0.9 to 2.7 m (Dai 2020). Our knees stay in that range.
- Artistic adaptation: wider arms, torso lean and foot spread, because the avatar is short and blocky.
- Experimental extrapolation: everything about 12 studs. No reference of that height was found, and no new research was done.

## Remaining
- The game gives the sprint back within about 0.48 s, so the sprinting crouch cannot be held longer. That is the gameplay timing, not touched.
- An 8 stud drop measures 7.98 in the game, so it still gets the lighter landing. Over 8 the game switches to a hard landing, so there is still a visible step at that height, as before.
- Uneven frames can move a planted foot up to about 0.1 studs in one frame. With even frames it is 0.001.
- First person, 12 studs: a shin can dip up to 0.15 studs into the floor for about four frames. Only visible when looking down.
- The first-person view still shows the old body height, because the V5 camera rides on the old hidden body. The deeper crouch is mostly a third person improvement.
- The end of a long fall also prepares for the heavy landing before a roll. The roll itself is unchanged.
- Not tested with a second real player.
