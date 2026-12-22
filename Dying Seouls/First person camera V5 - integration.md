# First person camera V5 - integration

21 Dec 2026. Approved by Mohamed (V5 Final Camera Integration message, 14:48): V5 with shake roll lowered from 0.28 to 0.25. Saved to Team Create as version 226 ("V5 first person sprint camera and arms"). Not published.

## Approved settings
- Shake pitch 0.40, roll 0.25, scale 0.7, pivot 0
- Stride 0.683 s, shake locked to it (5 waves every 2 strides)
- FOV 80 in first person (third person stays 70)
- Sprint speed 13.5 (unchanged)
- Arms: length 0.27, shoulder offset -0.25
- Head sway and step roll from V2, A/D lean 5.1 deg

## What changed in the game
- New: ReplicatedStorage.Parkour.FirstPersonV5 (all the V5 numbers and the first person arms)
- ParkourClient (StarterCharacterScripts):
  - loads FirstPersonV5
  - ParkourCamera: V5 turns on while running on the ground in first person, fades out in the air, during vault/climb/slide/hang and on landing nods, rolls and hard landings
  - eye is averaged over one stride while running, then the measured head sway is added
  - first person FOV fixed at 80; the slide keeps its +4.5 widen; the old sprint FOV kick is gone
  - ParkourRoll: V5 shake, step roll and A/D lean are added to the existing view turn, so they come off every frame with it (no drift, aim untouched)
  - on death the V5 arms are removed
- Sprint09: FP_V5 = true turns off its old first person shake and arms. Footstep sounds and the third person run are unchanged.
- Not changed: Config, FirstPersonBody, PosePlayer, MovementAnimations, ParkourServer, stamina, damage, map, lighting.

## Backups and rollback
- Whole place before the change: C:\Users\digit\Documents\DyingSeouls\Backup_BeforeV5Camera_2026-12-21.rbxl
- Scripts before the change: ServerStorage > Backups > BeforeV5Camera_2026-12-21 (ParkourClient, Sprint09, FirstPersonBody, Config, disabled)
- Test place with V1-V5: C:\Users\digit\Documents\DyingSeouls\DYINGSEOULS_CameraTest.rbxl (V5 original with roll 0.28 is in its ServerStorage)
- Code copies: C:\Users\digit\Documents\DyingSeouls\CameraTest_Backup and C:\Users\digit\Documents\ChatGPT\DyingSeouls\FirstPersonCamera_V5

Quick off switch (keeps everything else): in Sprint09 set FP_V5 = false, and in ParkourClient remove the fpv5 lines. Full rollback: copy the Source of the two backup scripts over the live ParkourClient and Sprint09, then delete Parkour.FirstPersonV5. Or open the Team Create version history and restore the version before 226.

## Approval record
- MovementCandidates.json: FirstPersonCamera / fpcam-v5-roll025, decision Approved.
- Check-Movement.ps1 could not be run from Claude (no shell on this PC). The same checks were run on the record and file hashes and passed. To run it yourself: ./Check-Movement.ps1 -Movement FirstPersonCamera -Candidate fpcam-v5-roll025

## Test results (single client Studio Play, 60 fps)
- Roll 0.25 in the test copy measured 0.222 deg against 1221.mp4's 0.248 (up/down 2.29 px, 3.67/s).
- Straight sprint on the map: shake on, arms on, real arms hidden, FOV 80, aim back to the exact start angle after stopping.
- Running into a vault: V5 off during the vault camera, back on after.
- Slide: slide tilt and +4.5 FOV take over, V5 arms fade out, back to 80 after.
- A/D lean about 4-5 deg.
- Stamina drains and refills as before (no test stamina change in the game).
- Third person (V): no V5 effects, FOV 70; back to first person blends to 80.
- Death and respawn: works again after respawn.
- Stop and restart Play: still works. Output: no errors (only the existing Cloud warning).

## Not tested
- Mouse turns (90 and 180), stairs, rooftops, ledge grab, shuffles and pull-up, continuous landings on the map, other frame rates, multiplayer. Claude can't move the mouse or steer through the map in Play.

## Independent Play check · 21 December 2026
The main place 135913109393772 was already running. The client reported PlaceVersion 0, so version 226 comes from the handoff. No saved Studio edits or publication. Test footage is in Documents/ChatGPT/DyingSeouls/V5-Seoul-review-12448000027.

> [!warning] Approval check blocked
> Check-Movement.ps1 for FirstPersonCamera / fpcam-v5-roll025 failed. The candidate Lua hash matched. FirstPersonCamera_V5_vs_LastSunrise.mp4 was 0FF4925E3AF1F65FEBCA48B4AE8F7B617CFBC4D97F238830576001D2CECCDF5D. The record expects D788BF69696F683EF0B106847F9C83D583BDAD87B4204C8EE3ED4E05ED79E407. Recover the original evidence or review replacement evidence and record its approval before publishing. The record is unchanged.

- Street.mp4 and Corner.mp4 show 13.5 studs/s and 80 degree FOV at full sprint. Keyboard steering turned 89.9 degrees with speed maintained. Street footage motion estimate at 540p was 2.12 px vertical, 0.264 degrees roll, about 3.68 Hz. Scenes differ from 1221.mp4. Arm visibility could not be quantified reliably in sunset lighting.
- Roof.mp4 shows a straight roof run. Landings.mp4 shows three jumps and returns to running. Turn.mp4 is inconclusive for a level U-turn because the terrain changed. Mouse input stayed locked. Other frame rates, multiplayer and ledge interactions remain unverified.
- StairRepeat.mp4 shows a repeatable rise after stopping. Start around (-162.17, 0.1, -34.04), face (-0.559, 0, -0.829) and sprint for 1.9 seconds. On both attempts root Y settled at 12.874 while camera height above root rose from roughly 1.1 to 2.72 studs versus about 1.68 idle on level ground. Head height also rose. Check stair pose and foot placement before adjusting camera shake. Cause unconfirmed.

## Stair landing bug - cause found (21 Dec)
Sprinting up the Duplex 04 blue stairs and stopping on the landing, the view kept rising about 1 stud after the body stopped.
- Not the camera and not V5. The camera follows the head, and the whole body (hips, head, feet) was lifted 1.02 studs above where it should stand.
- Cause: the standing foot IK in PosePlayer looks for the ground with a ray that also hit see-through parts. On that landing a decorative concrete trim (Merged_Pilot_2 ConcreteTrim, CanCollide off) sits 2.7 studs above the real floor, so the IK lifted the body by its 1 stud maximum.
- Fix (approved by Mohamed 21 Dec 15:19, in the game since Team Create version 227): the IK ray only counts solid parts (RespectCanCollide = true). One line in PosePlayer. Backup in ServerStorage > Backups > BeforeStairFix_2026-12-21.
- Tested in the copy: same stair run settles at 1.68 above the root (normal standing height) instead of 2.72. Walking down, stopping halfway, backing up the stairs, sprinting back to the landing: no rise. Straight sprint, jump, landing and slide unchanged. No errors.

## Approval check video (21 Dec)
- The record's video hash (D788BF...) was taken from the file in Claude's workspace. Before it was copied to this PC that file changed (now 0FF492...), so the PC copy never matched. Re-running the same ffmpeg command gives different bytes again (x264 is not bit-exact between runs), so the D788BF video can't be recovered.
- The 0FF492... video (same V5 footage) was shown to Mohamed for review as replacement evidence. The record stays unchanged until he approves it.
- Main game check after the fix (v227): same stair run settles at 1.67 above the root, V5 sprint roll 0.35, arms on, FOV 80, no errors. PosePlayer before the fix: ServerStorage > Backups > BeforeStairFix_2026-12-21.

## Reference footage correction (21 Dec)
- The Last Sunrise clip used for the V3-V5 shake measurements and in the comparison video is 1221 (1).mp4 (29.1 s, sent in chat at 02:37), not 1221.mp4 (15.1 s). 1221 (1).mp4 is the same recording starting at 1221.mp4's 6.87 s and running past its end. "1221.mp4 0:05-0:14" in earlier notes means 1221 (1).mp4 0:05-0:14.
- The old comparison video was labelled "1221, 0:05". The right half is our V5 recording from DYINGSEOULS_CameraTest.rbxl (Studio capture wob-12448000023, brick-wall test lane, V5 roll 0.25, 0:01.5-0:08.5).
- New relabelled video: FirstPersonCamera_V5/FirstPersonCamera_V5_vs_LastSunrise_relabelled.mp4, SHA-256 1ECB87F7753E1FB04483E3920368C3A96319ED2A397D6C63F786AED80A42B7BE (hashed from the copy on this PC). Approved by Mohamed on 21 Dec 2026. MovementCandidates.json now uses this file, this hash and the source "1221 (1).mp4". Version 227 confirmed in version history.
- Why the first hash broke: Claude's output folder rewrites MP4 files after they are written (size changed when copied there), so hashes must be taken from the copy on this PC.
