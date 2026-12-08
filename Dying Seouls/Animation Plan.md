# Animation Plan

Paused Dec 8. Nothing built yet. Pick up here.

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

## Decisions so far (Dec 8)
- Hand-keyed animations, not mocap. Mohamed won't record himself.
- First-person arms first.
- Start with movement feel: walk, sprint, stop and turn inertia, crouch, slide, jump, landing and roll, with the camera synced.
- Ticked items in the checklist below are the ones to build.

## Still to decide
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

## Already in the game (Dec 8)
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
