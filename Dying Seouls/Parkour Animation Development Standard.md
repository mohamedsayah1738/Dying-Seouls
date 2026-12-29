---
title: Parkour Animation Development Standard
date: 2026-12-23
tags: [dying-seouls, parkour, animation, standard]
---
# Parkour Animation Development Standard

> [!important] Labeled working avatar · v2
> Use the labeled Robloxian 2.0 R15 from setup through every technical demo. Character-left blue and right orange, explicit text at knees, feet, elbows and other joints, visible FRONT and contact markings. Require labeled proof before posing and a labeled 1× diagnostic for motion. Pair it with a clean check of the same rig. The regular dressed avatar alone cannot satisfy this review. Keep overlays out of gameplay and exports. See [[Character Animation — Rig Labeling and Debug Standard]] and [[Dying Seouls — Claude movement prompts]].


Permanent rules from Mohamed, 23 Dec 2026. Read this before any parkour animation work. The text below is his directive, unchanged (only heading marks added). See also [[Working Rules]], [[Animation Plan]], [[Parkour System]].

---

DYING SEOULS — MASTER PARKOUR ANIMATION DIRECTIVE
Priority: Maximum visual quality, physical credibility and responsiveness
Character: Roblox R15 2.0
Primary movement references: Last Sunrise, Dying Light 1 and real-world parkour
Development environment: Blender and Roblox Studio
Target quality: 9.5/10
Implementation status: Isolated development and testing only
## 1. ABSOLUTE RULE — DO NOT GUESS
You are explicitly instructed never to guess, fabricate, approximate without disclosure or assume that an animation looks correct.

This applies to:
- Body positioning.
- Joint rotations.
- Hand orientation.
- Finger and thumb orientation.
- Foot placement.
- Movement duration.
- Animation playback speed.
- Camera movement.
- Weight distribution.
- Environmental contact.
- Momentum.
- Animation transitions.
- Reference-game measurements.
Before creating an animation, establish how the movement actually works through appropriate visual references.

If a reference does not show a particular body part, camera angle or movement clearly enough:
1. Identify exactly what cannot be established.
2. Search for additional appropriate references.
3. Look for real-world footage demonstrating that specific technique.
4. Distinguish verified measurements from proposed artistic decisions.
5. If the missing information materially affects the animation and cannot be recovered, ask me before proceeding with that decision.
Never invent measurements and present them as reference data.

Never claim that an animation matches a reference simply because the timing is similar.

Never describe a movement as visually successful solely because the code executed without errors.
Evidence classification
Every important design decision must fall into one of these categories.
Classification	Meaning
Verified	Directly observed in reference footage
Measured	Extracted from identifiable frames or gameplay data
Mechanically established	Confirmed through the existing game controller
Proposed	An artistic or technical solution requiring evaluation
Unknown	Insufficient evidence to establish the correct behavior
Do not silently convert an unknown into a proposed solution and present it as verified.

The movement descriptions below establish our desired behavior. They are not claims that every reference game uses those exact techniques or timings. Validate them before implementation.
## 2. PROTECTED EXISTING SYSTEMS
The following systems must remain protected throughout development.
- Existing R15 2.0 character proportions.
- Approved V5 first-person camera.
- Current camera roll settings.
- First-person FOV.
- Existing sprint cadence.
- Latest sprint animation candidate.
- ChatGPT's latest left-hand animation and approved static pose.
- Existing sprint momentum.
- Movement acceleration and deceleration.
- Stamina consumption and recovery.
- Damage and fall damage.
- Staircase foot-placement corrections.
- Ledge detection and corrected ledge positioning.
- Existing working traversal states.
- Map geometry and environmental assets.
- Character customization compatibility.
Do not modify these systems to make an animation easier to produce.

If an existing mechanical limitation prevents a convincing animation, identify that limitation and explain the minimum necessary change separately.

Do not implement that mechanical change without authorization.
## 3. MANDATORY REFERENCE ANALYSIS
Before developing any movement, create a reference breakdown specifically for that movement.

Do not rely exclusively on your general understanding of parkour.
Required reference angles
Angle	What must be established
First person	Hand visibility, arm movement, environmental interaction
Third-person side	Body trajectory, joint flexion, momentum
Third-person front	Hand spacing, shoulder movement, leg separation
Third-person rear	Hip rotation, trailing leg, foot placement
Elevated	Obstacle clearance and hand placement
Close-up	Wrist orientation, palm contact and foot contact
If these angles are unavailable from Last Sunrise or Dying Light, use an appropriate real-world parkour reference or licensed motion-capture example.

Ask permission before using my personal recordings for a new reference search.
Frame-by-frame breakdown
For each movement, establish:
- First frame of anticipation.
- Last frame of ordinary locomotion.
- First frame of environmental contact.
- Frame of maximum body compression.
- Frame of maximum exertion.
- Frame of maximum elevation.
- Frame of maximum joint extension.
- First frame of contact release.
- First landing frame.
- Maximum landing compression.
- First recovery step.
- First frame of ordinary locomotion resuming.
Record timestamps, source frame rate and the documented source.

For each important frame, inspect the following:
- Head direction.
- Neck position.
- Spine curvature.
- Chest rotation.
- Shoulder elevation.
- Upper-arm direction.
- Elbow flexion.
- Forearm rotation.
- Wrist orientation.
- Palm direction.
- Hip position.
- Pelvis rotation.
- Leading knee.
- Trailing knee.
- Ankle movement.
- Foot orientation.
- Current support points.
- Direction of travel.
Do not invent joint angles when perspective prevents accurate measurement.
## 4. BODY MECHANICS STANDARD
Every movement must demonstrate a believable relationship between the character's body and the environment.
### 4.1 Center of mass
The pelvis and torso must move in a way that makes physical sense.
- During a jump, the body must appear to generate upward force through the legs.
- During a vault, the body must pass over or around the supporting arm.
- During a climb, the character must pull and push against the environment.
- During hanging, the body must appear suspended below the supporting hands.
- During shuffling, the body must transfer weight between supporting grips.
- During landing, the legs and torso must absorb the impact.
The character should never appear to be suspended by an invisible attachment pulling the torso toward its destination.
### 4.2 Weight transfer
At every important contact frame, determine:
- Which limb is supporting the character?
- Where is the character's weight moving?
- Which joint is absorbing the force?
- Which limb is preparing for the next contact?
- Which limb is providing balance?
- When does the previous support release?
If these questions cannot be answered visually, inspect the animation again.
### 4.3 Joint behavior
Avoid:
- Hyperextended elbows.
- Knees bending unnaturally.
- Collapsed wrists.
- Shoulders rotating through the torso.
- Arms intersecting the chest.
- Feet intersecting the opposite leg.
- Unnecessary simultaneous limb movement.
- Sudden changes in joint direction.
- Mechanical snapping caused by inverse kinematics.
- Visible separation between Roblox body parts.
Use the actual R15 2.0 mesh throughout testing.

A skeleton displaying correct joint coordinates does not prove that the visible character looks correct.
## 5. VAULTING — DETAILED DEVELOPMENT SPECIFICATION
Vaulting is one of the most important movements in Dying Seouls.

The existing problem is that vaulting feels instantaneous, mechanical and insufficiently connected to the obstacle.

The player should feel like they are physically using the obstacle to continue moving through the environment.
### 5.1 Vault classification
Investigate and establish the appropriate technique for each obstacle type.
Vault type	Intended environmental use
Step-over	Small barriers and low obstructions
Speed vault	Low barriers approached at running speed
Safety vault	Controlled traversal over suitable obstacles
Two-handed vault	Wider or higher obstacles requiring additional support
Mantle	Obstacles requiring the body to climb onto the upper surface
Do not assign arbitrary stud thresholds.

Measure the current character, existing map obstacles and traversal controller before determining which techniques are appropriate.

Document proposed thresholds separately.
### 5.2 Speed vault
#### Phase A — Approach
The character must remain connected to the sprint animation.
- The running stride continues naturally.
- The head remains directed toward the intended landing area.
- The torso begins preparing for the obstacle.
- The supporting arm begins disengaging from its ordinary sprint swing.
- The opposite arm prepares to counterbalance.
- The final supporting foot prepares for takeoff.
- The hips begin orienting toward the intended clearance side.
Do not reset the character into an idle pose before initiating the vault.

Do not visibly pause at the obstacle.

Do not add an exaggerated preparatory crouch unless established by the reference.
#### Phase B — Final ground contact
Inspect the final grounded foot carefully.
- The foot must appear planted against the ground.
- The ankle, knee and hip must compress appropriately.
- The torso continues traveling forward.
- The supporting leg generates the takeoff.
- The free leg begins moving into the clearance position.
- The reaching shoulder advances naturally.
The character must appear to push away from the ground.

Avoid launching the entire character upward while both legs remain in a neutral running pose.
#### Phase C — Hand reach
The supporting hand must reach toward a specific point on the obstacle.

Determine:
- The physical top surface.
- The nearest appropriate contact edge.
- The available hand-placement area.
- The direction of travel.
- The character's shoulder position.
- The available arm reach.
The hand should approach the surface with its palm oriented appropriately for support.

The wrist should progressively rotate into the contact pose.

The elbow must retain sufficient flexion to absorb the incoming load.

The shoulder must participate in the reach.

Do not simply translate the hand toward the obstacle while leaving the upper arm and shoulder stationary.
#### Phase D — Hand plant
This is a critical inspection point.

At contact:
- The visible palm meets the obstacle.
- The hand does not float above the surface.
- The hand does not disappear inside the obstacle.
- The supporting shoulder moves into a believable load-bearing position.
- The elbow absorbs the initial force.
- The chest continues traveling forward.
- The pelvis begins clearing the obstacle.
- The supporting foot releases from the ground according to the verified technique.
Once the hand is planted, maintain the intended contact point in world space until release.

The hand must not slide across the obstacle because the character's root continues moving.

Use appropriate inverse kinematics and contact locking where necessary.
#### Phase E — Body clearance
The character must demonstrate an intentional vaulting technique.
- The hips rotate toward the clearance side.
- The supporting arm bears the appropriate load.
- The leading leg establishes the clearance path.
- The trailing leg follows naturally.
- Both feet clear the visible obstacle geometry.
- The knees bend according to the required clearance.
- The opposite arm counterbalances.
- The torso remains oriented toward continued travel.
Inspect from the side and above.

Reject the animation if:
- A knee passes through the obstacle.
- A foot clips the far edge.
- Both legs float horizontally without physical justification.
- The hips remain completely rigid.
- The supporting arm appears to exert no force.
- A leg performs an unnecessary kick.
#### Phase F — Push-off and release
The supporting arm must visibly contribute to the release.
- The elbow extends naturally.
- The shoulder moves through the support phase.
- The body passes beyond the supporting hand.
- The hand releases when it is no longer required to support the body.
- The supporting arm follows through.
- The hips begin returning toward the direction of travel.
- The landing leg extends toward the ground.
The hand must not remain attached to the obstacle after the body has moved beyond a believable reach.
#### Phase G — Landing
- The landing foot makes visible contact with the ground.
- The ankle and knee absorb the impact.
- The torso follows through.
- The opposite leg prepares for the next stride.
- The arms transition back toward ordinary running.
- The character preserves existing forward momentum.
The landing must look like the next step of a continuous running sequence.
#### Phase H — Sprint recovery
Determine which arm and leg should lead the subsequent sprint cycle.

Blend into the appropriate existing sprint phase.

Avoid:
- Resetting both arms.
- An unnecessary idle frame.
- An additional artificial jump.
- A visible foot shuffle.
- Sudden camera movement.
- Instantly switching between incompatible limb positions.
### 5.3 Safety vault
A safety vault must have its own recognizable technique.

Do not create it by slowing down the speed vault.

The intended sequence is:
1. Approach with controlled forward movement.
2. Reach toward the obstacle.
3. Establish supporting hand contact.
4. Bring the appropriate supporting foot onto the obstacle.
5. Transfer weight between the planted hand and foot.
6. Open the hips to create clearance.
7. Bring the free leg through the available space.
8. Transfer weight toward the landing area.
9. Release the hand.
10. Push away from the obstacle.
11. Land and resume locomotion.
Verify the correct supporting hand and opposing foot relationship using actual reference footage.

The planted foot must remain visibly supported by the obstacle.
### 5.4 Two-handed vault
Research the appropriate two-handed technique before creating it.

For a suitable two-handed vault:
- Both hands reach toward the obstacle.
- The shoulders advance before the hips clear the obstacle.
- The palms establish support.
- The elbows absorb load.
- The torso compresses appropriately.
- The knees tuck toward the chest as necessary.
- The feet clear the obstacle.
- The arms push the character through the movement.
- The hands release at the correct point.
- The legs prepare for landing.
Do not force a two-handed technique onto every medium-height obstacle.

The environmental context must determine whether the movement is believable.
## 6. LEDGE GRABBING — DETAILED DEVELOPMENT SPECIFICATION
This includes catching a ledge after jumping, catching during a fall and transitioning into a stable hanging position.

The character must appear to arrest their own downward movement using their hands and upper body.
### 6.1 Environmental detection
Before designing the animation, inspect:
- Actual ledge position.
- Top-surface position.
- Front wall normal.
- Ledge depth.
- Available grip width.
- Available hand-placement area.
- Wall clearance.
- Shoulder reach.
- Space beneath the ledge.
- Potential foot-bracing surfaces.
- Standing clearance above the ledge.
Use the existing corrected ledge system.

Do not modify building geometry or reposition ledges to accommodate an incorrect animation.

If the ledge data is incorrect, report that separately.
### 6.2 Pre-contact reach
During the approach:
- The head remains directed toward the intended grip.
- The chest rotates toward the wall.
- The shoulders elevate and advance.
- The elbows progressively extend.
- The hands rotate into a suitable gripping orientation.
- The leading hand reaches first if supported by the reference.
- The second hand follows appropriately.
- The legs retain believable forward and downward momentum.
The arms must begin reaching before the character reaches the ledge.

Avoid the hands suddenly appearing above the player's head on the contact frame.
### 6.3 Initial grip
At the first grip frame:
- Verify that the actual visible hand reaches the edge.
- The palm must establish contact.
- The curled portion of the 2.0 hand must visibly wrap over the edge.
- The wrist must sit in a believable position relative to the edge.
- The forearm must extend naturally toward the supporting shoulder.
- Neither hand should penetrate the wall.
- Hand spacing must respect the character's shoulder width and available ledge space.
The grip must be inspected from the front, side, above and first person.

A stationary wrist positioned near a ledge does not constitute a successful grip.

Inspect the geometry of the hand itself.
### 6.4 Catch and impact absorption
When the hands establish support, the remainder of the body must respond to its existing momentum.

The following should be visible where supported by the reference:
- The body continues downward briefly.
- The shoulders respond to the sudden load.
- The upper body settles beneath the hands.
- The elbows and shoulder girdle absorb force.
- The torso moves toward the wall.
- The hips continue their existing trajectory.
- The legs swing or compress according to available clearance.
- The feet prepare to brace against the wall.
Do not freeze the entire character on the first contact frame.

Do not introduce exaggerated bouncing.

The intensity of the reaction should correspond to the incoming movement, within the capabilities of the existing controller.
### 6.5 Stabilization
Following the initial catch:
- The body settles beneath the supporting hands.
- The shoulders remain engaged.
- The head returns toward the intended direction.
- The legs stabilize.
- The feet establish wall support if available.
- Residual body movement gradually decreases.
- The character blends into the hanging idle.
The transition must preserve the original hand contact points.
## 7. HANGING IDLE
The player must appear to be actively supporting their body weight.
### 7.1 Upper body
- Shoulders should reflect sustained physical tension.
- Arms must appear loaded.
- Elbows must remain within believable anatomical limits.
- The chest remains appropriately close to the wall.
- The head must not intersect the ledge.
- The spine should respond naturally to the hanging posture.
### 7.2 Lower body
When wall support is available:
- Knees bend appropriately.
- Feet brace against the wall.
- Ankles align with the supporting surface.
- Hips remain at a believable distance from the wall.
When wall support is unavailable:
- Legs hang beneath the torso.
- Knees retain natural flexion.
- Residual swinging gradually settles.
- The character must not appear to stand on an invisible platform.
### 7.3 Secondary movement
Investigate subtle secondary animation such as:
- Breathing.
- Small shoulder adjustments.
- Minor changes in grip tension.
- Subtle leg stabilization.
- Controlled weight redistribution.
Avoid constant exaggerated motion.

The character should appear physically engaged without looking exhausted after every ledge catch.
## 8. LEDGE SHUFFLING — HIGHEST PRIORITY FOR NATURAL MOVEMENT
The existing left and right movement feels excessively mechanical.

This must be addressed through believable alternating hand contacts and body-weight transfer.

Simply moving the character horizontally while playing an arm animation is unacceptable.
### 8.1 Rightward shuffle
#### Phase A — Preparation
- The character looks or orients slightly toward the intended movement.
- The left hand remains firmly planted.
- The torso begins redistributing weight.
- The left shoulder prepares to support the body.
- The appropriate foot prepares to reposition.
#### Phase B — Right-hand release
- The right hand releases its existing grip.
- The left hand remains stationary against the ledge.
- The right elbow bends naturally.
- The right shoulder begins moving toward the destination.
- The torso remains supported.
There must be no frame during an ordinary shuffle where both hands unintentionally release.
#### Phase C — Right-hand reach
- The right shoulder advances.
- The right arm reaches laterally.
- The hand follows a believable clearance path around the ledge.
- The torso rotates slightly.
- The hips follow with appropriate delay.
- The lower body counterbalances.
Do not stretch the arm beyond the available anatomical reach.
#### Phase D — New right-hand grip
- The right palm contacts the new grip location.
- The visible curled hand establishes support over the edge.
- The wrist settles into the correct orientation.
- The hand becomes stationary relative to the ledge.
- Weight gradually transfers toward the right side.
The new grip must be established before releasing the old supporting grip.
#### Phase E — Body transfer
- The right shoulder accepts the load.
- The chest moves laterally.
- The hips follow the chest.
- The feet reposition against the wall when applicable.
- The left arm transitions from supporting to trailing.
The character's torso must not move as a rigid block.
#### Phase F — Left-hand repositioning
- The left hand releases.
- The left elbow bends.
- The left shoulder follows the movement.
- The left hand reaches toward the new resting grip.
- The hand establishes contact.
- Normal hanging hand spacing is restored.
#### Phase G — Recovery or continuous movement
If input stops:
- Settle into a stable hanging position.
- Preserve both established grip locations.
- Avoid snapping into a predefined idle pose.
If input continues:
- Blend directly into the next shuffle.
- Maintain alternating weight transfer.
- Preserve movement continuity.
### 8.2 Leftward shuffle
Apply the appropriate corresponding sequence in the opposite direction.

Do not blindly mirror a movement if doing so causes:
- Incorrect wrist orientation.
- Uneven hand placement.
- Incorrect foot contact.
- Unnatural shoulder rotation.
- Mesh penetration.
Test both directions independently.
### 8.3 Direction reversal
Test the following situations:
- Switching direction before releasing a hand.
- Switching direction while reaching.
- Switching direction immediately after a new grip.
- Switching direction during weight transfer.
- Switching repeatedly with rapid input.
The character must maintain a believable supporting grip.

Do not snap the entire animation back to its starting frame.
### 8.4 End of ledge
When approaching the end of a valid ledge:
- Do not reach into empty space.
- Do not allow a hand to grip an invisible extension.
- Respect the last valid contact point.
- Maintain support until a valid movement becomes available.
- Preserve the existing controller's restrictions.
Do not implement corner traversal without separate authorization.
## 9. PULL-UPS AND MANTLING
The character must visibly lift their own body.
#### Phase A — Preparation
- Establish both hand contacts.
- Engage shoulders and upper back.
- Move the chest toward the wall.
- Prepare the feet for assistance when available.
- Establish the intended direction of ascent.
#### Phase B — Initial pull
- Elbows bend.
- Shoulders engage.
- The chest begins rising.
- The torso approaches the edge.
- The feet assist where appropriate.
- The hips follow the upper body.
Avoid moving the hips upward independently of the arms.
#### Phase C — Chest clearance
- The chest reaches the edge.
- The character begins transitioning from pulling to pressing.
- The wrists adapt to support the body above the edge.
- The torso leans forward over the supporting hands.
- The shoulders move into a position that allows upward pressing.
#### Phase D — Knee placement
- Establish which knee should lead.
- Rotate the hips appropriately.
- Bring the leading knee toward the upper surface.
- The knee clears the visible edge.
- Establish believable knee or foot contact.
- Transfer weight onto the upper surface.
Do not allow the knee to pass through the wall.
#### Phase E — Push and recovery
- The arms press against the surface.
- The hips rise above the edge.
- The trailing leg clears the obstacle.
- The leading foot establishes a stable position.
- The hands release when support is no longer necessary.
- The character transitions into standing, walking or running.
The final body position must correspond to the actual landing surface.
## 10. FIRST-PERSON ARM REQUIREMENTS
First-person presentation is a separate visual requirement from third-person animation.

A technically correct third-person animation may still look unacceptable in first person.

For each movement, establish the following independently:
- How much of the hand should be visible.
- How much forearm should be visible.
- Whether the thumb should face the camera.
- Whether the back or palm should face the camera.
- How the arm enters the screen.
- How it establishes environmental contact.
- How long the arm remains visible.
- How the arm leaves the screen.
- How it transitions into sprinting.
Use the approved sprint pose as the visual standard for hand quality.

Do not sacrifice actual environmental contact merely to force a particular screen position.
First-person rejection criteria
Immediately reject any candidate displaying:
- A hand resembling a stump.
- A visibly disconnected wrist.
- A hook-shaped gripping pose where inappropriate.
- An unexplained elbow protrusion.
- An exposed flat mesh surface that breaks the illusion of a hand.
- An arm passing through the camera.
- Duplicate arms.
- A hand appearing inside an obstacle.
- An arm disappearing during a required contact.
- A sudden switch between incompatible hand orientations.
Do not depend on future clothing, gloves or sleeves to conceal defects.

The bare avatar must look convincing first.
## 11. ANIMATION ENGINEERING REQUIREMENTS
For every movement, inspect the interaction between:
- Authored animation.
- Procedural corrections.
- Inverse kinematics.
- Root movement.
- Character collision.
- Animation priorities.
- Animation blending.
- Camera positioning.
- First-person viewmodels.
- Existing controller states.
Establish which system is responsible for each movement component.

Avoid multiple systems independently correcting the same joint without a defined order of operations.

Where appropriate:
- Use Blender for deliberate body mechanics and authored poses.
- Use Roblox Studio for real environmental adaptation.
- Use inverse kinematics to maintain valid hand and foot contacts.
- Use animation markers to identify important movement events.
- Preserve a consistent relationship between animation and actual character displacement.
Do not introduce animation playback changes that cause the visual movement to become disconnected from the physical movement.
## 12. MANDATORY STATIC POSE APPROVAL
This is extremely important following our experience with sprinting.

Before producing the complete animation, establish the movement's critical poses inside Roblox Studio.

For vaulting, demonstrate:
1. Final approach.
2. Hand placement.
3. Weight-bearing position.
4. Maximum clearance.
5. Hand release.
6. Landing.
For ledge grabbing, demonstrate:
1. Pre-contact reach.
2. Initial grip.
3. Maximum load.
4. Stabilized hang.
For shuffling, demonstrate:
1. Starting hang.
2. Supporting hand.
3. Reaching hand.
4. New grip.
5. Weight transfer.
6. Recovery.
For pull-ups, demonstrate:
1. Initial hang.
2. Initial pull.
3. Chest clearance.
4. Knee placement.
5. Final push.
6. Standing recovery.
Present all critical poses for a movement together in one organized comparison sheet.

Do not send every individual pose as a separate approval request.

Compare the actual Studio result against identifiable reference frames.

Do not use AI-generated concept images as proof of an implemented animation.

Once the important poses are approved, animate between them while preserving their visual quality and contact positions.
## 13. MANDATORY QUALITY ASSURANCE
Every completed movement must be tested under the following conditions where applicable.
Test	Requirement
Normal movement	Convincing physical execution
Full sprint	Existing momentum preserved
Walking approach	Appropriate movement selection
Angled approach	Natural alignment
First person	Convincing hand presentation
Third person	Convincing full-body mechanics
Repeated movement	No accumulating errors
Rapid directional changes	No snapping or broken contact
Low stamina	No unintended flickering
Interrupted movement	Appropriate recovery
Different obstacle heights	No visible penetration
Different obstacle widths	Correct support and clearance
Neutral lighting	Geometry clearly inspected
Sunset lighting	Actual gameplay appearance verified
Different frame rates	Consistent timing where testable
Respawn	Correct restoration
Perspective switching	No duplicate or missing limbs
Contact verification
Where possible, measure and report:
- Hand displacement during planted contact.
- Foot displacement during planted contact.
- Mesh penetration.
- Visible gaps.
- Maximum unexpected joint rotation.
- Character displacement during the animation.
- Entry and exit velocity.
- Duration of each important phase.
- Animation and controller synchronization.
Establish acceptable tolerances from the avatar scale, reference evidence and existing game requirements. Do not invent tolerances merely to produce a technical pass.
## 14. VISUAL REVIEW AND SCORING
Use a consistent scoring standard throughout development.
Category	Weight
Physical credibility	20%
Body weight and momentum	15%
Environmental contact	20%
Fluidity and follow-through	15%
First-person presentation	15%
Reference resemblance	10%
Technical stability	5%
Rating definitions
Rating	Meaning
1–3	Fundamentally broken
4–5	Functional but visibly artificial
6–7	Acceptable prototype
8	Good gameplay foundation with noticeable weaknesses
8.5	Strong candidate with minor visible problems
9	Highly convincing
9.5	Excellent, polished and consistent
10	Exceptional execution with no meaningful observed defects
A high numerical score cannot override an obvious visual defect.

Do not increase your score simply because you have spent considerable time working on a movement.

Do not claim a 9.5 if the movement still looks mechanical.
## 15. USAGE AND DEVELOPMENT EFFICIENCY
We cannot repeat the amount of time spent developing sprinting.

Follow this development process:
#### Stage 1 — Research
Gather the necessary reference material and establish the movement breakdown.
#### Stage 2 — Diagnosis
Identify the exact problems with the current implementation.
#### Stage 3 — Static poses
Create and internally inspect the critical poses.

Present them together for visual approval.
#### Stage 4 — Animation
Produce the complete movement using the approved poses.
#### Stage 5 — Internal corrections
Perform your own visual inspection and resolve obvious defects before presenting the result.
#### Stage 6 — Final comparison
Deliver the normal-speed comparison and technical results.
Revision limits
- Do not send me unsuccessful internal experiments individually.
- Do not repeatedly ask me to choose between minor numerical adjustments.
- Do not perform endless angle searches without identifying the underlying cause.
- Do not rebuild an entire animation when only one contact is defective.
- Do not repeatedly process identical footage.
- Reuse verified measurements.
- If two focused correction passes fail to resolve the same issue, stop adjusting values and diagnose the underlying architecture.
- Clearly communicate genuine limitations before spending additional usage on an unsuitable approach.
You are responsible for exercising visual judgment.

I should not have to repeatedly point out obvious defects that are already visible in your own screenshots.
## 16. FINAL DELIVERY REQUIREMENTS
For every movement, provide:
1. Normal-speed comparison video — reference, previous version and candidate.
2. First-person gameplay video — actual Roblox Studio capture.
3. Third-person gameplay video — full character visible.
4. Slow-motion inspection — environmental contact and weight transfer.
5. Critical pose comparison sheet.
6. Concise list of changes.
7. Known visual and technical limitations.
8. Honest rating with justification.
9. Saved isolated test copy.
10. Updated Obsidian documentation.
11. Backup and rollback instructions.
Clearly distinguish:
- What you directly observed.
- What you measured.
- What you inferred.
- What remains untested.
- What requires my approval.
If you cannot continuously watch footage at normal speed, disclose that limitation.

Do not present frame-by-frame inspection as continuous playback.

Do not integrate anything into the shared game without my explicit approval for that exact candidate and the required movement approval checks.
## 17. DEVELOPMENT ORDER
Work on one movement family at a time.
Phase	Movement
01	Jumping and landing
02	Low-speed and running vaults
03	Safety and higher vaults
04	Ledge catching
05	Hanging idle
06	Left and right shuffling
07	Pull-ups and mantling
08	Ledge releases and drops
09	Sliding
10	Rolling
11	Combined traversal transitions
Do not begin multiple movement families simultaneously.

Before beginning Phase 01, save these instructions in the project's Obsidian vault as the permanent Parkour Animation Development Standard and reference them in future animation sessions.

Your first assignment is to research and diagnose jumping and landing. Produce the verified reference breakdown and critical pose plan before creating the complete animation.

DO NOT GUESS. DO NOT INVENT MEASUREMENTS. DO NOT SACRIFICE VISUAL QUALITY FOR TECHNICAL COMPLETION. DO NOT MODIFY THE MAIN GAME WITHOUT APPROVAL.

## Shared workflow for every movement
Start each assignment with [[Dying Seouls Animation Skill]] and [[Dying Seouls Movement Checks]]. The latest owner assignment determines the active family and stage.
