# Animation Plan

## Movement review · 13 December 2026

Use the original Dying Light for timing and weight. The current review is on the Robloxian 2.0 R15 body. Keep first-person play as the goal and use third person to judge the whole body.

### Current in-game decision

> [!important] Studio version 81 review supersedes the earlier Blender selections
> Preserve hanging and the left and right shuffles. The user rejected the rest in-game, including the catch, walk, R15 Fit sprint, jump and landing, vault, slide and both crouch states. No replacement has been approved. Keep the current mechanics in [[Parkour System]].

Compare one licensed R15 or motion capture candidate at a time in a separate Studio copy. Start with free previews. Show the baseline and replacement in normal-speed gameplay on the same avatar and course. Record technical results separately from the user's decision. Check the exact clip and evidence before integrating. See the [movement review log](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/MOVEMENT_REVIEW.md).

### Historical Blender reviews
- **Current crouch review** [Footing.blend](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Footing.blend) and [crouch preview](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Footing_0432-0615.mp4). Heel roll and knees revised. Frames 449–589 cover the previous 161-frame distance in 140 frames. Later movements start 21 frames earlier. Blender only, pending review.
- **Earlier course** [Moving.blend](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Moving.blend) and [connected preview](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Moving_0150-0516.mp4). Both knees lift across the gap and both feet land at 225. Keep moving through jump, vault, slide and crouch recovery with no idle holds. Preserve earlier versions for comparison. Blender only, awaiting feedback.
- The connected course includes the slide and the revised gap jump with a two-foot landing. Keep the slide recovery connected to the crouch.
- **Vault approach awaiting review.** [Stride Vault](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Stride_Vault.blend) removes the pause at 286. [Tracking camera](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Stride_Vault_0257-0344.mp4) and [fixed camera](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Stride_Fixed_0269-0335.mp4). Preserves Board Plant contact and landing. Blender only.
- [Board Plant](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Board_Plant.blend) revises Flow Vault with left hand contact at 303–308. [Close-up](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Board_Close_0299-0314.mp4) and [full-body preview](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Board_Plant_0269-0360.mp4). The barrier remains 0.36 units farther along the course. Palm compression uses Blender Geometry Nodes. Verify hand shape separately before Studio integration.
- Review at normal speed, then scrub takeoff, hand contact, clearance, landing and the next stride. Check the visible mesh for joint folds, crossing legs and floor clipping. Confirm contact from the reverse angle too.

### Files
In C:\Users\digit\Documents\ChatGPT\DyingSeouls
- [Course before the rejected vault](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Roof_Landing.blend) includes the two-foot gap landing.
- [Rejected vault for comparison](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Connected_Vault.blend) has the problem around frames 300–315. Preserve both files.
- [Saved crouch](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Approved_Crouch/Underpass_Crouch.blend) and [R15 Fit sprint](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/R15%20Movement%20RBXMX/Mixamo%20Two%20Cycle%20Sprint%20R15%20Fitted.rbxmx).

### Studio status
Saved in DYINGSEOULS, place 135913109393772, Team Create version 81. All 11 states triggered in a single-client playtest on temporary geometry. Footing.blend supplied the updated jump, slide, vault and crouch clips. Walk, R15 Fit and ledge sequences were retained. Playback uses embedded poses because Open Cloud refused the animation directory. Multiplayer observer playback and production publishing remain unverified. See [[Parkour System]].

## Goal
Recreate Dying Light 1's first-person movement feel on our Roblox 2.0 body with original animations.
- The player should feel like a physical body, not a floating camera with two arms.
- Use DL1 only as reference (not DL2 or The Beast). Never import or copy game assets.

Pay attention to:
- Natural arm swings when walking and sprinting.
- Legs, feet and torso visible when looking down.
- Smooth changes between movement states.
- Head bob in time with footsteps.
- Camera inertia when speeding up, stopping and turning.
- Realistic crouch and slide.
- Hands placed on the edge when climbing and vaulting.
- Landing impact and recovery.
- Weapon weight: windup, follow-through, recovery.
- Animations, camera and movement speed all in sync.

Avoid:
- Too much camera shake.
- Exaggerated head bob.
- Robotic loops.
- Sudden transitions.

## Earlier plan (Dec 8, superseded by the movement review above)
- Hand-keyed animations, not mocap. Mohamed won't record himself.
- First-person arms first.
- Start with movement feel: walk, sprint, stop and turn inertia, crouch, slide, jump, landing and roll, with the camera synced.
- Ticked items in the checklist below are the ones to build.

## Workflow options considered on Dec 8
How to build them:
- **Keyframed in code (Claude's recommendation).** Poses keyframed inside Studio and played on the 2.0 body by a script.
  - No Blender or publish step.
  - Stays in sync with speed, footsteps and camera.
  - Can react live (body lags when turning or stopping).
- **Blender.** Same hand-keyed quality.
  - Needs Blender open with the MCP add-on running.
  - Each clip is fixed and has to be published in Studio's Animation Editor.
- Either way: good indie quality, not Techland mocap level. A few key moves could later be polished by a hired animator or with Mixamo.

## Checklist (ticked = build these)

### Basic movement
- [ ] Idle breathing
- [x] Walking forward
- [x] Walking backward
- [x] Strafing left and right
- [ ] Jogging
- [x] Sprinting
- [ ] Sprint acceleration
- [ ] Sprint deceleration
- [ ] Turning momentum
- [ ] Exhausted running

### Ground movement
- [x] Crouch transition
- [x] Crouch walking
- [x] Standing up
- [x] Slide initiation
- [ ] Sliding loop
- [ ] Slide recovery

### Parkour
- [x] Standing jump
- [x] Running jump
- [x] Free falling
- [x] Soft landing
- [x] Hard landing
- [ ] Landing roll
- [x] Ledge grabbing
- [x] Ledge climbing
- [x] Ladder climbing
- [x] Pipe climbing
- [x] Low obstacle vault
- [x] High obstacle vault
- [ ] Balancing
- [ ] Ziplining
- [ ] Grappling

### Combat
- [x] Unarmed idle
- [ ] Left punch
- [ ] Right punch
- [ ] Regular kick
- [x] Dropkick
- [ ] Sliding kick
- [x] One-handed weapon idle
- [x] One-handed weapon swing
- [x] Two-handed weapon idle
- [x] Two-handed weapon swing
- [x] Heavy attack
- [x] Weapon recovery
- [x] Weapon switching

### Camera and body
- [ ] Idle breathing sway
- [x] Walking head bob
- [x] Sprinting head bob
- [x] Sideways camera sway
- [ ] Turning inertia
- [x] Jump camera movement
- [x] Landing camera shake
- [x] Slide camera tilt
- [x] Combat camera recoil
- [x] Visible feet and torso
- [x] Weapon movement synchronization

## Dec 8 baseline before custom clips
- Roblox 2.0 body (R15) for every player.
- Body, arms and legs visible in first person. Default Roblox walk and run only.
- Code camera: head bob, landing dip, sprint FOV, roll spin. See [[Parkour System]].
- No custom animations yet.

## DL1 references
Folder (outside the vault, 72 MB, not in the repo):
C:\Users\digit\Documents\ChatGPT\DyingSeouls\DyingLight1_Movement_References

- Each clip is a short MP4 with one PNG frame.
- Sources and timestamps are listed in SOURCES.md in that folder.
- Folders:
  - Arm_Swings
  - Camera_Shake
  - Climbing
  - Crouching
  - Jumping
  - Kicking
  - Landing
  - Melee_Combat
  - Sliding
  - Sprinting
  - Vaulting
  - Visible_Feet
  - Walking

## Later, outside the player
- Zombies: shamble, chase, grab, attack, hit reactions, falling, death.
- Runners need their own fast set.

## Rules
- No recording himself.
- Don't capture animations from Dying Light footage. Use it as reference only.


## Next movement review · 2026-12-16
See [[Last Sunrise parkour reference]] for Mohamed's clip. Start with uninterrupted vaults and fast ledge catches, then review swings, cushioned landings, ziplines and peripheral airflow. Deferred while map work continues.
