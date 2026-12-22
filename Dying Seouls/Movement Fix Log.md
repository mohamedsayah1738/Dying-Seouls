# Movement Fix Log

Claude took over the movement animations on Dec 14 (ChatGPT out of usage). Goal: as close to Dying Light 1 movement as possible.

## Rules from Mohamed
- Match DL1 mechanics as closely as possible.
- No jumping out of a slide. The slide has to finish its animation first, then you can jump.
- First person view: seeing the body below the chest is fine. Never see the neck or where the head should be.
- Show before/after gameplay before changing the shared game.

## Fixed (Dec 14)
- Roblox default animations (idle, fall) no longer play under ours. New Animate script plus our own standing idle in PosePlayer.
- Wall climb (walls over about 5 studs) now uses Ledge Catch then Pull-up 02, instead of floating up.
- No walk flicker after a vault; the run carries on in step.
- First person sprint: no double arms, no slow camera tilt/drift, no per-frame jitter.
- Sprint camera steadier: per-step rotation cut to about a third.
- Body no longer swings left/right in first person while running.
- First person camera rides the animated head (through CameraOffset). Moves further forward when looking down. Low and out over the legs during slides.
- Jump: air pose starts on the first jump frame (was about 0.13 s late).
- Slide: jump is blocked until the slide finishes.
- Vault: slower (about 0.62 s) and you keep moving after it.
- Hard landing: big drop without a roll slows you to a crawl, then back to normal in about half a second.

## Fixed (Dec 15)
- Stopping: letting go of W while sprinting skids to a stop in about 0.35 s instead of freezing.
- Vault works on all heights (1.5 / 2.55 / 3.8 tested), hand lands on the real top.
- After a vault you come out at 70% speed and build back to a full sprint over 0.4 s.
- Step-ups 2.5 studs or lower: quick running hop up, no hands.
- Step-ups 2.5 to 5 studs: hands to the edge, push up, knee over (uses the pull-up from part way in).
- Landing roll camera: one clean flip in 0.6 s, ends level (no more over-spin).
- Third person run, matched to DL1 co-op footage:
  - Elbows flared out about 22 degrees, arm swing 25% bigger.
  - Upright body (no extra hunch).
  - Chest twist cut in half, hips 70%, head held steady.
  - Arms swing less across the body.
  - Longer thigh swing (15%) and higher back kick.
- Slide: no pop up at the start, drops straight to about 2.2 studs and stays low, view tilts down 16 and leans 4 (picture only), straight back into the run.
- Slide pose is now a seated DL1 slide: right leg out front, left tucked, left hand back, right hand reaching down by the knee. Leg and hand show in first person. Numbers in SLIDE_SEAT (PosePlayer) and SLIDE_EYE_Y / SLIDE_EYE_Z / SLIDE_PITCH / SLIDE_ROLL (ParkourClient).
- First person vault: view tilts down 28 and leans 6 toward the planted hand, eyes drop 0.7 and move back toward the wall, hand held on the top longer, slightly tighter arc, small dip on landing. Numbers: VAULT_PITCH / VAULT_ROLL / VAULT_EYE_DROP / VAULT_EYE_BACK (ParkourClient), plant window in PosePlayer.
- First person wall climb: eyes 1 stud lower and view tilted up 30 while jumping to the edge so both hands grab above you, dip on the grab, then the view looks down at the hands and the top during the pull-up. Numbers: CLIMB_LOOK_UP / CLIMB_EYE_DROP and climbCurve() in ParkourClient.
- First person drops: view tips down up to 58 the faster you fall, eyes move a bit forward, legs brace forward so the left foot shows, heavy nod (12) and bigger dip on a hard landing. Numbers: FALL_LOOK / FALL_EYE_FORWARD / LAND_NOD (ParkourClient), brace pose in PosePlayer.
- Standing idle redone: weight on the right leg, loose left knee, soft knees, arms close to the body with a small elbow bend, small forward lean, breathing, weight sway, glance to the side every few seconds.

## Ratings vs DL1 (latest)
- Run (third person): 7/10. Acceptable for now.
- Slide (first person): 7.5/10. Acceptable for now. Could stretch the left leg out so both legs show.
- Idle: base stance + fidgets done (option 3), acceptable for now, come back later.
- Vault (first person): 7/10. Acceptable for now, come back later (DL1 holds the hand on the wall longer).
- Wall climb / pull-up (first person): 7/10. Hands could show a bit earlier on the way up.
- Roof drop / landing (first person): 7.5/10. Both feet could show more clearly.
- Stopping skid: 7.5/10. Vault (third person): 8/10. Step-up: 7/10. Roll camera: 8/10.

## Running (acceptable for now, come back later)
- Current rating against DL1: about 7/10.
- Next steps to get to 8: heavier step (sink into each footfall), a bit more shoulder roll (try chest twist 60-65% instead of 50%).
- Roblox hands are one block, so no open hands without custom hands.
- All run numbers are at the top of ReplicatedStorage.Parkour.Sprint09 (ARM_SWING, ARM_OUT, HUNCH, HEAD_DOWN, HIP_SWING, KICK, TWIST, HIP_TWIST, HEAD_STEADY, ARM_CROSS).

## Idle (come back later)
- Base stance in code matched to DL1 co-op players standing: upright, feet shoulder width, light lean on one leg, arms close with small elbow bend, breathing, sway, small glances.
- Fidgets every 8-15 s standing still: weight shift to the other leg, look over the shoulder, shoulder roll. Stops if you move.
- Numbers are in the IDLE table in ReplicatedStorage.Parkour.PosePlayer.

- First person sprint camera: tried a left/right tilt (2 degrees) and footstep nod to match DL1. Mohamed checked DL1 footage: DL1 does not do that, so it was removed. Keep the sprint view level.

## Still to do
- Slide, vault, ledge catch, pull-up, landing vs the DL1 clips.
- Feet on slopes and stairs (no foot IK yet).
- Other players see vault/slide/pull-up at about 16 updates a second; pull-up ledge point doesn't reach them.

## Test area (delete all of this at cleanup)
- Workspace.AnimTest course (now also has Step_3 and Step_2 boxes).
- ReplicatedStorage.AnimTestTools.
- StarterPlayer.StarterPlayerScripts.AnimTestCam (G = front view camera).
- Infinite stamina in the test area: inTestArea() and the check in spend() at the top of ParkourClient.

## Backups
- ServerStorage.Backup_Anim_v95 (13 scripts, disabled).
- C:\Users\digit\Documents\ChatGPT\DyingSeouls\Backup_Anim_v95

## Feet on slopes and stairs (Dec 15)
- Added foot IK in PosePlayer (footIK + legIK). Works for idle, walk, run, crouch idle and crouch walk while on the ground. Fades out for jumps, vaults, slides and climbs.
- Each foot raycasts the ground under it. Hips follow the lower foot, the other knee bends so both feet stay planted.
- Test pieces in AnimTest: Stairs (0.8 stud steps, x 70-78, z 60-68) and Ramp20 (20 degree ramp, x ~93-107, z 60-68). Delete at cleanup.
- Tested: standing across a step edge, feet 0.8 apart in height, both touching (gap under 0.1). Across the ramp, both feet touching. No errors.
- Bug found by Mohamed: legs crushed on stairs. Cause: the floor guess (root height minus HipHeight) was 0.3 off, and worse on stairs.
- Fix: the floor is now a raycast under the middle of the body. Hips only go down. Max adjust 1.0 stud.
- Strength: full when standing, half when walking, off when running.
- Retested: walking up the stairs, leg length stays 1.1-1.3 (normal, no crushing). Standing across a step edge: one leg straight, the other bent on the higher step.
- Rating vs DL1: 7.5
- Bug 2 found by Mohamed: feet sticking out / legs bent while walking on stairs.
- Fix: foot IK is now ONLY on when standing still (idle, crouch idle). Walking and running use the normal clips.
- Floor height is now learned on flat ground (the HipHeight guess was 0.32 off), then used on stairs.
- Hips move straight down in world space.
- Test switch: character attribute NoFootIK turns it off (test only, remove at cleanup).
- Retested at 23 spots on the stairs: every foot touches its step (gap 0.05-0.11), the foot on the lower step stays straight, the foot on the higher step bends. No errors.
- Added toe check (Mohamed asked): a ray from heel to toe at foot height. If a wall or step is in front, that foot slides back so the toes just touch it (max 0.8 stud). Standing only.
- Tested: standing 0.1-0.5 studs into the first step. Before: toes 0.1-0.5 inside the step. After: 0 inside, toes stop at the step face.
- Bug 3 found by Mohamed: leaning forward ("Michael Jackson") at the stairs, and floating.
  - Lean cause: toe check pulled only the feet back. Fix: the whole body moves back instead, so it stays upright.
  - Float cause: any guess of "the floor under the body" is wrong on stairs, because Roblox holds the body between step heights. Fix: each foot is compared only with the ground under that foot. The body moves up or down to the lower foot, so that leg stays straight. The foot on the higher step bends its knee.
  - Tried checking the foot corners too: made toes catch the step and the heel float. Removed.
- Final test, 75 standing spots on the stairs (facing up, down, sideways): float/sink at most 0.10, toes in a step 1 time (sideways on an edge, small), straight leg always fully straight, no lean, no errors.
- Still open: feet don't tilt on slopes, so on the 20 degree ramp the toe or heel goes a bit into the ramp.

## Claude handoff for movement and animation

[Read first](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Claude-Movement-Full/START-HERE.md) · [Video index](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Claude-Movement-Full/WATCH.html) · [ZIP](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Claude-Movement-Full.zip)

Six Last Sunrise recordings and the earlier short reference verified against originals by SHA-256. 159 MP4 files including historical and duplicate exports. The code export is historical v95 plus separate later reviews and notes. Studio was disconnected. Compare the current scripts before making changes. No shared edits, approvals or external transfer.

## Last Sunrise parkour code archive
[ZIP](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/LastSunrise-Parkour-Code.zip) · [All source](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/LastSunrise-Parkour-Code/All-Code.txt) · [Differences](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/LastSunrise-Parkour-Code/Changes.txt)
Five historical review places, 65 extracted scripts and six standalone files. Rejected trials only. Verified source content against saved files. No gameplay changes.
