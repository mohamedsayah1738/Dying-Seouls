# Weapons and combat

## Classes
- One-handed: machetes, wrenches, pipes.
- Two-handed: bats, swords, large axes.
- Each weapon has its own striking position.
- Two-handed weapons swing horizontally and slower. Not overhead bonks on the head.
- One-handed weapons come first. No guns.

## First-person arms (current)
- Use the avatar's default Roblox 2.0 arms, slimmed down. The custom gloves and fingers were dropped ("forget the fingers", "make the arms normal").
- His values: arms offset (0, -1.0, 0.05); slim 0.72 for upper and lower arms, 0.85 for hands.
- Left hand open, palm facing away, during one-handed swings (not at rest).
- Wrists visible on both hands. The right hand grips the handle with the wrist showing.
- The arm ends never show on screen ("arms detaching from the body").

## When the hands show (his rule, 2026-11-27)
- One-handed weapon at rest (not swinging): only the weapon shows, coming up from the bottom-right corner. No hands. See pose 0 in [[References/References|References]].
- Running: the hands show depending on whether it's a one- or two-handed weapon (see his running video).
- Jumping: the hand shows for a moment.
- Every swing starts from rest and goes back to rest. The arm comes up from the bottom first. No skipped frames, no popping from nothing to the hand at the right edge.
- Left hand: open with the palm facing away only while a one-handed weapon is being swung. At rest, just follow the video (weapon only).
- The watch is on the left wrist. During the forehand the left arm sits low across the bottom of the screen while the right hand swings.

## One-handed swings (copy his Dying Light swing video)
- Forehand: right to left.
- Backhand: a real swing, the whole arm sweeps left to right.
- After a swing the arm drops below the screen and comes back up from the bottom. It never just resets.
- Swings a bit slower than first built (about 25% slower was asked).
- The camera turns a little opposite to the swing: swinging right moves the view a bit left, and the other way round.
- No spasm or flip between the first and second swing.

## Running with a weapon (copy his running video)
- Only the weapon bobs, coming up from the bottom of the screen.

## Status
- One-handed swings rebuilt to the rules above. He still needs to review them in Studio with the window open.
- Two-handed swings: not redone yet (still the old overhead poses).
- Weapons in the game: Military Machete, Steel Pipe (one-handed), Nail Bat (two-handed). No wrench yet.
- His swing and running reference videos are not saved anywhere. Add them to [[References/References|References]].

## Blender swing test (started 2026-11-27)
- The code-built swings were replaced by animating in Blender against his reference video, checked pose by pose.
- Blender scene "Forehand Test": camera matched to the game (vertical FOV 70), arms rig FP_Rig, hands moved with R_HandTarget / L_HandTarget and elbow poles.
- Renders go to G:\SeoulTextures\Blender\forehand_test. Checkpoint 2a: rest + contact poses shown side by side with the reference.
- Checkpoint 2b: all 8 key poses rendered next to the reference ("Forehand test - all 8 poses"). Close: 0 rest, 3 sweeping, 4 contact. To fix: 2 (fist too low, should be about 60% down the screen), 5 and 6 (blade should be off-screen to the left), 1 and 7 roughly right.
- He rejected checkpoint 2b (2026-11-27): the hands overlapped each other, the blade went through the fist, the right arm was in front of the left at contact when it should be under it, and the left arm didn't show in the follow-through.
- Wrong call: Claude built custom arms in Blender without being asked.
- Update (2026-11-27, later): he does want custom first-person arms, but realistic like Dying Light (gloves with real fingers, jacket sleeves). Not blocky like krunker.io or other block shooter games. Route still to decide: a Mixamo character's arms, a first-person arms pack from Fab, or an avatar from Roblox's generator (R15 with finger joints). He sends the pick first so it can be checked before downloading.
- Plan once picked: rig the arms onto Roblox's arm joints so the collaborator's parkour moves drive them, test every parkour move with screenshots, then redo the swings.

## Models
- He wants to make weapon models in Blender, both on his own and by Claude through the Blender MCP connection.
- First model planned: a pipe wrench with a red handle.
