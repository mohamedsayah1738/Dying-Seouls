# Jump and Landing - Final Polish List

24 Dec 2026. Parked on purpose. Do not work on these until Mohamed asks for final polish.

Preferred candidate: `ParkourAnim\01_Jump\heavy\HeavyLanding_Test.rbxl`, saved copy in `01_Jump\backups\HeavyLanding_PreferredCandidate.rbxl`. Not integrated into the main game.

## 12 stud landing
- [ ] First person shows little of the deeper crouch, because the V5 camera follows the old hidden body.
- [ ] First person, looking down: a shin can dip up to 0.15 studs into the floor for about four frames.
- [ ] Sprinting crouch is short, because the game returns sprint speed in about 0.48 s. Needs a gameplay decision.
- [ ] Visible change of landing type just above 8 studs, where the hard landing rule starts. Needs a gameplay decision.
- [ ] The end of a long fall prepares for a heavy landing even when a roll follows. Roll not compared side by side with the old version.
- [ ] No reference as high as 12 studs. Still an experimental extrapolation.

## Jumps and lighter landings
- [ ] Uneven frames can move a planted foot up to about 0.1 studs in one frame.
- [ ] Walking jumps are a blend of approved poses, not an approved pose.
- [ ] Looking steeply down in a sprint jump: the last sprint hand stays visible for about 0.15 s, and a thin strip of the real shirt can show.
- [ ] First-person shadow follows the old jump.
- [ ] Right arm answers only on falls over about 12 studs, or on landing.
- [ ] Rolls, crouch jumps and very small steps use the old animation.
- [ ] First-person legs near walls: up to 0.18 studs on curved surfaces, single frames up to 0.58 beside a parapet, one street run in six with 0.72.

## Not tested yet
- [ ] A real second player.
- [ ] Map textures.

## Separate items
- [[V5 camera enters walls - high priority]]
- [[Stamina jump cost fix]]

## Before integration
- [ ] Mohamed approves this exact candidate for the main game.
- [ ] Remove the test items listed in [[Jump and Landing - Animated Candidate]].
