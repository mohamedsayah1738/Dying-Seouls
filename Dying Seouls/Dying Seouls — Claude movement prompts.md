# Dying Seouls — Claude movement prompts

Version 2 · 15 movements, 2 audits, 47 standalone prompts. Use the labeled Robloxian 2.0 rig from the start. Copy one block at a time. Movement numbers identify prompts, not project folders.

After Speed Vault 02, use 01–03 for other vaults. For ledges start with 04. Use 07 from a hang or 08 from the ground. Sections 12–15 are optional. Approve specific pose IDs before the animation prompt. Include the candidate, view and timestamp with any correction. Sections 16–17 are read-only.

[[Character Animation — Rig Labeling and Debug Standard]] · [[Dying Seouls Animation Skill]] · [[Dying Seouls Movement Checks]]

## Contents

- [[#01 - Walking and low-speed vault]]

- [[#02 - Safety vault]]

- [[#03 - Higher and two-hand vault]]

- [[#04 - Ledge grab and catch]]

- [[#05 - Hanging idle and wall brace]]

- [[#06 - Shuffle left, right and reverse]]

- [[#07 - Ledge pull-up and mantle from hang]]

- [[#08 - Direct wall climb from the ground]]

- [[#09 - Higher ledge reach and transfer]]

- [[#10 - Ledge release and controlled drop]]

- [[#11 - Landing roll]]

- [[#12 - Low step-up and step-over]]

- [[#13 - Crouch, crouch walk and slide exit]]

- [[#14 - Walk, jog, stop and direction changes]]

- [[#15 - Window traversal and sill clearance]]

- [[#16 - Combined traversal and animation transitions]]

- [[#17 - Movement Lab final regression and handoff]]

## 01 - Walking and low-speed vault

### 01 · Pose review

~~~text
DYING SEOULS   /   01   /   WALKING AND LOW-SPEED VAULT
POSE REVIEW   ·   Assignment key LowVault

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on walking and low-speed vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for LowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Keep the walk and jog approach distinct from a sprint. Find the actual walk-vault branch and its boundary with step-up, safety vault and speed vault. Identify whether the current technique uses one hand, two or a supporting foot. If the branch is really a safety vault, report the overlap and avoid creating a duplicate.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show a normal last walking step, a modest lowering of the hips, then a short reach. Establish support before lifting the trailing shoe. Rotate the pelvis only as far as needed for clearance. Lead the landing with a reaching foot, compress gently and continue at the original walking pace. If input stops, show the existing stop response. No acceleration into a sprint.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LowVault-01  Stride choice
  Body or state — Mark the last two heel and toe contacts. Identify the foot still carrying weight when the input is accepted and the arm available to reach.
  Player view — Preserve the walk silhouette until the shoulder commits.
  Failure check — Reject a one-frame foot swap or a pre-vault sprint fist.

LowVault-02  Preparation
  Body or state — Track pelvis lowering relative to the ankle, front knee travel and slight chest turn toward the support. Keep the trailing heel free to rise.
  Player view — The obstacle should grow in view at approach speed.
  Failure check — If he stops before reaching, compare root travel with the stance foot.

LowVault-03  Reach
  Body or state — Advance shoulder before straightening the elbow. Match the grip surface to the selected technique. Keep the other arm close enough to clear a neighboring wall.
  Player view — A forearm may appear low on the plant side. Keep the exit visible.
  Failure check — A hand reaching past a thin rail is a failed plant.

LowVault-04  Load
  Body or state — Show the last supported toe push and the palm taking load. Identify the overlap between these contacts and any evidenced flight interval.
  Player view — Follow the actual hand toward the lip without moving the eye.
  Failure check — If the torso lifts before either support drives, isolate the root track.

LowVault-05  Cross
  Body or state — Pass the lead knee beside the planted arm. Clear the far corner with the trailing toe and keep the free shoulder counterbalancing the pelvis.
  Player view — A fleeting shoe edge is sufficient when it projects into view.
  Failure check — If a shoe bears weight on top, verify the branch is not a safety vault.

LowVault-06  Release
  Body or state — Let the pelvis pass the grip before the arm follows. Extend the lead leg toward the floor and keep the trailing knee flexed.
  Player view — Clear the view in time to read the first step.
  Failure check — No second rise after the last push or wrist glued behind the back.

LowVault-07  Exit
  Body or state — Check sole loading, ankle compliance and first two walking steps. Compare held input to released input.
  Player view — Return the walk presentation once, on the actual outgoing step.
  Failure check — Reject a run restart, planted heel sliding or unrequested idle.

09. First-person continuity
Show a brief low reach and the obstacle passing beneath the view. Keep the far floor readable. Exit to walking hands. No leftover sprint fist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Plot pelvis travel along the approach against toe-off, hand plant, release and first sole contact. Compare the final two approach steps with the first two exit steps. Use Speed Vault 01 only as a contrasting technique.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Walk, jog and sprint immediately on each side of the existing threshold. Try both approach feet, a thin rail, a deep top, an angle and a blocked landing. Measure horizontal displacement over time. Check the new pose never fires on a knee-high step or replaces the sprint vault.
LowVault-T1  Bracket the observed walk-to-run boundary with two adjacent supported input conditions. Identify the actual state at each.
LowVault-T2  Repeat the same top from both lead feet and with input released over the far lip. Check reach and exit without an extra step.
LowVault-T3  Compare a knee-high step, a thin top and a full-width barrier. A refusal must leave the old movement available.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 01 · Animation after approval

~~~text
DYING SEOULS   /   01   /   WALKING AND LOW-SPEED VAULT
ANIMATION AFTER APPROVAL   ·   Assignment key LowVault

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on walking and low-speed vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for LowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Keep the walk and jog approach distinct from a sprint. Find the actual walk-vault branch and its boundary with step-up, safety vault and speed vault. Identify whether the current technique uses one hand, two or a supporting foot. If the branch is really a safety vault, report the overlap and avoid creating a duplicate.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show a normal last walking step, a modest lowering of the hips, then a short reach. Establish support before lifting the trailing shoe. Rotate the pelvis only as far as needed for clearance. Lead the landing with a reaching foot, compress gently and continue at the original walking pace. If input stops, show the existing stop response. No acceleration into a sprint.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LowVault-01  Stride choice
  Body or state — Mark the last two heel and toe contacts. Identify the foot still carrying weight when the input is accepted and the arm available to reach.
  Player view — Preserve the walk silhouette until the shoulder commits.
  Failure check — Reject a one-frame foot swap or a pre-vault sprint fist.

LowVault-02  Preparation
  Body or state — Track pelvis lowering relative to the ankle, front knee travel and slight chest turn toward the support. Keep the trailing heel free to rise.
  Player view — The obstacle should grow in view at approach speed.
  Failure check — If he stops before reaching, compare root travel with the stance foot.

LowVault-03  Reach
  Body or state — Advance shoulder before straightening the elbow. Match the grip surface to the selected technique. Keep the other arm close enough to clear a neighboring wall.
  Player view — A forearm may appear low on the plant side. Keep the exit visible.
  Failure check — A hand reaching past a thin rail is a failed plant.

LowVault-04  Load
  Body or state — Show the last supported toe push and the palm taking load. Identify the overlap between these contacts and any evidenced flight interval.
  Player view — Follow the actual hand toward the lip without moving the eye.
  Failure check — If the torso lifts before either support drives, isolate the root track.

LowVault-05  Cross
  Body or state — Pass the lead knee beside the planted arm. Clear the far corner with the trailing toe and keep the free shoulder counterbalancing the pelvis.
  Player view — A fleeting shoe edge is sufficient when it projects into view.
  Failure check — If a shoe bears weight on top, verify the branch is not a safety vault.

LowVault-06  Release
  Body or state — Let the pelvis pass the grip before the arm follows. Extend the lead leg toward the floor and keep the trailing knee flexed.
  Player view — Clear the view in time to read the first step.
  Failure check — No second rise after the last push or wrist glued behind the back.

LowVault-07  Exit
  Body or state — Check sole loading, ankle compliance and first two walking steps. Compare held input to released input.
  Player view — Return the walk presentation once, on the actual outgoing step.
  Failure check — Reject a run restart, planted heel sliding or unrequested idle.

09. First-person continuity
Show a brief low reach and the obstacle passing beneath the view. Keep the far floor readable. Exit to walking hands. No leftover sprint fist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Plot pelvis travel along the approach against toe-off, hand plant, release and first sole contact. Compare the final two approach steps with the first two exit steps. Use Speed Vault 01 only as a contrasting technique.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Walk, jog and sprint immediately on each side of the existing threshold. Try both approach feet, a thin rail, a deep top, an angle and a blocked landing. Measure horizontal displacement over time. Check the new pose never fires on a knee-high step or replaces the sprint vault.
LowVault-T1  Bracket the observed walk-to-run boundary with two adjacent supported input conditions. Identify the actual state at each.
LowVault-T2  Repeat the same top from both lead feet and with input released over the far lip. Check reach and exit without an extra step.
LowVault-T3  Compare a knee-high step, a thin top and a full-width barrier. A refusal must leave the old movement available.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 01 · Focused correction

~~~text
DYING SEOULS   /   01   /   WALKING AND LOW-SPEED VAULT
FOCUSED CORRECTION   ·   Assignment key LowVault

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on walking and low-speed vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for LowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Keep the walk and jog approach distinct from a sprint. Find the actual walk-vault branch and its boundary with step-up, safety vault and speed vault. Identify whether the current technique uses one hand, two or a supporting foot. If the branch is really a safety vault, report the overlap and avoid creating a duplicate.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show a normal last walking step, a modest lowering of the hips, then a short reach. Establish support before lifting the trailing shoe. Rotate the pelvis only as far as needed for clearance. Lead the landing with a reaching foot, compress gently and continue at the original walking pace. If input stops, show the existing stop response. No acceleration into a sprint.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LowVault-01  Stride choice
  Body or state — Mark the last two heel and toe contacts. Identify the foot still carrying weight when the input is accepted and the arm available to reach.
  Player view — Preserve the walk silhouette until the shoulder commits.
  Failure check — Reject a one-frame foot swap or a pre-vault sprint fist.

LowVault-02  Preparation
  Body or state — Track pelvis lowering relative to the ankle, front knee travel and slight chest turn toward the support. Keep the trailing heel free to rise.
  Player view — The obstacle should grow in view at approach speed.
  Failure check — If he stops before reaching, compare root travel with the stance foot.

LowVault-03  Reach
  Body or state — Advance shoulder before straightening the elbow. Match the grip surface to the selected technique. Keep the other arm close enough to clear a neighboring wall.
  Player view — A forearm may appear low on the plant side. Keep the exit visible.
  Failure check — A hand reaching past a thin rail is a failed plant.

LowVault-04  Load
  Body or state — Show the last supported toe push and the palm taking load. Identify the overlap between these contacts and any evidenced flight interval.
  Player view — Follow the actual hand toward the lip without moving the eye.
  Failure check — If the torso lifts before either support drives, isolate the root track.

LowVault-05  Cross
  Body or state — Pass the lead knee beside the planted arm. Clear the far corner with the trailing toe and keep the free shoulder counterbalancing the pelvis.
  Player view — A fleeting shoe edge is sufficient when it projects into view.
  Failure check — If a shoe bears weight on top, verify the branch is not a safety vault.

LowVault-06  Release
  Body or state — Let the pelvis pass the grip before the arm follows. Extend the lead leg toward the floor and keep the trailing knee flexed.
  Player view — Clear the view in time to read the first step.
  Failure check — No second rise after the last push or wrist glued behind the back.

LowVault-07  Exit
  Body or state — Check sole loading, ankle compliance and first two walking steps. Compare held input to released input.
  Player view — Return the walk presentation once, on the actual outgoing step.
  Failure check — Reject a run restart, planted heel sliding or unrequested idle.

09. First-person continuity
Show a brief low reach and the obstacle passing beneath the view. Keep the far floor readable. Exit to walking hands. No leftover sprint fist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Plot pelvis travel along the approach against toe-off, hand plant, release and first sole contact. Compare the final two approach steps with the first two exit steps. Use Speed Vault 01 only as a contrasting technique.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Walk, jog and sprint immediately on each side of the existing threshold. Try both approach feet, a thin rail, a deep top, an angle and a blocked landing. Measure horizontal displacement over time. Check the new pose never fires on a knee-high step or replaces the sprint vault.
LowVault-T1  Bracket the observed walk-to-run boundary with two adjacent supported input conditions. Identify the actual state at each.
LowVault-T2  Repeat the same top from both lead feet and with input released over the far lip. Check reach and exit without an extra step.
LowVault-T3  Compare a knee-high step, a thin top and a full-width barrier. A refusal must leave the old movement available.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 02 - Safety vault

### 02 · Pose review

~~~text
DYING SEOULS   /   02   /   SAFETY VAULT
POSE REVIEW   ·   Assignment key SafetyVault

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on safety vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for SafetyVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate SafetyVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Establish the deliberate hand-and-foot-supported technique from a clear side or three-quarter reference. Identify the supporting hand and opposing foot from visible evidence. Check that both have room. If there is no safety-vault state, demonstrate it on an isolated rig only.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Load the last grounded foot, reach and plant the supporting palm. Place the opposing shoe on solid top surface. Show two distinct contacts sharing weight. Turn the hips to open a channel between arm and braced leg. Pass the free leg through it, reach down to the far floor, unload the hand and push off the top foot as support changes. Keep the head tracking the exit. Do not fake it by slowing Speed Vault 01.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

SafetyVault-01  Select supports
  Body or state — Mark the reference palm and opposing loaded sole. Mirror only after identifying the source orientation and the available top area.
  Player view — Show the landing lane and working side.
  Failure check — If the support foot is obscured, seek another angle before choosing it.

SafetyVault-02  Approach
  Body or state — Keep the last stance foot grounded as the hips lower. Turn the rib cage slightly toward the planting side and bring the opposite knee up.
  Player view — A short reaching forearm should precede the leg.
  Failure check — No early sideways teleport or sprint-sized airborne dive.

SafetyVault-03  Hand plant
  Body or state — Set the palm sufficiently inside the edge to support the wrist. Bend the elbow under load without burying the forearm in the near face.
  Player view — Keep the grip below the sight line to the far floor.
  Failure check — Check real palm overlap, thumb orientation and wrist alignment.

SafetyVault-04  Foot plant
  Body or state — Land the opposing sole on the top. Show the contact patch and ankle angle from above and from outside. Keep the supporting knee flexed.
  Player view — The bracing shoe can appear briefly on the side opposite the palm.
  Failure check — A heel touching air while the foot claims full support fails.

SafetyVault-05  Thread
  Body or state — Open the hips and move the free knee and shoe between the two supports. The free arm counters rotation. Preserve space between shin, forearm and obstacle.
  Player view — Let the crossing leg sweep through the lower periphery.
  Failure check — Reject a calf passing through the wrist or a leg popping to the far side.

SafetyVault-06  Transfer
  Body or state — Reach the free leg toward the far floor. Unload hand and braced foot in the observed order. Let the braced ankle push before it follows.
  Player view — The view should clear as the free shoe descends.
  Failure check — No support peeling away before weight has another path.

SafetyVault-07  Walk out
  Body or state — Load the far foot with the pelvis moving over it. Bring the second leg through to a natural step and return both arms to locomotion.
  Player view — Resume the correct phase without a duplicate fist.
  Failure check — No stalled squat, sliding foot or instant jump to full sprint.

09. First-person continuity
Show the supporting forearm at the lower edge and a brief glimpse of the passing leg. Leave the landing area visible. Avoid showing a knee passing through the wrist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Diagram the interval of simultaneous palm and shoe support. Measure both contact patches in obstacle coordinates and the smallest shin-to-arm gap. Show why the pose differs from a slowed speed vault.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Inspect palm and full sole together from above. Check heel overhang, planted foot slip, shin-to-wrist clearance and free shoe clearance. Test both travel directions, narrow rail without a foothold, angled approach and blocked exit. Reject unsuitable geometry in the report without changing detection.
SafetyVault-T1  Compare a full foothold to a rail that only fits the palm. Show where valid support ends.
SafetyVault-T2  Record both handed configurations if the current state permits them. Check for an inverted thumb after mirroring.
SafetyVault-T3  Approach obliquely, then obstruct the far floor. Inspect the support triangle and ensure the old refusal behavior remains.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 02 · Animation after approval

~~~text
DYING SEOULS   /   02   /   SAFETY VAULT
ANIMATION AFTER APPROVAL   ·   Assignment key SafetyVault

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on safety vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for SafetyVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate SafetyVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Establish the deliberate hand-and-foot-supported technique from a clear side or three-quarter reference. Identify the supporting hand and opposing foot from visible evidence. Check that both have room. If there is no safety-vault state, demonstrate it on an isolated rig only.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Load the last grounded foot, reach and plant the supporting palm. Place the opposing shoe on solid top surface. Show two distinct contacts sharing weight. Turn the hips to open a channel between arm and braced leg. Pass the free leg through it, reach down to the far floor, unload the hand and push off the top foot as support changes. Keep the head tracking the exit. Do not fake it by slowing Speed Vault 01.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

SafetyVault-01  Select supports
  Body or state — Mark the reference palm and opposing loaded sole. Mirror only after identifying the source orientation and the available top area.
  Player view — Show the landing lane and working side.
  Failure check — If the support foot is obscured, seek another angle before choosing it.

SafetyVault-02  Approach
  Body or state — Keep the last stance foot grounded as the hips lower. Turn the rib cage slightly toward the planting side and bring the opposite knee up.
  Player view — A short reaching forearm should precede the leg.
  Failure check — No early sideways teleport or sprint-sized airborne dive.

SafetyVault-03  Hand plant
  Body or state — Set the palm sufficiently inside the edge to support the wrist. Bend the elbow under load without burying the forearm in the near face.
  Player view — Keep the grip below the sight line to the far floor.
  Failure check — Check real palm overlap, thumb orientation and wrist alignment.

SafetyVault-04  Foot plant
  Body or state — Land the opposing sole on the top. Show the contact patch and ankle angle from above and from outside. Keep the supporting knee flexed.
  Player view — The bracing shoe can appear briefly on the side opposite the palm.
  Failure check — A heel touching air while the foot claims full support fails.

SafetyVault-05  Thread
  Body or state — Open the hips and move the free knee and shoe between the two supports. The free arm counters rotation. Preserve space between shin, forearm and obstacle.
  Player view — Let the crossing leg sweep through the lower periphery.
  Failure check — Reject a calf passing through the wrist or a leg popping to the far side.

SafetyVault-06  Transfer
  Body or state — Reach the free leg toward the far floor. Unload hand and braced foot in the observed order. Let the braced ankle push before it follows.
  Player view — The view should clear as the free shoe descends.
  Failure check — No support peeling away before weight has another path.

SafetyVault-07  Walk out
  Body or state — Load the far foot with the pelvis moving over it. Bring the second leg through to a natural step and return both arms to locomotion.
  Player view — Resume the correct phase without a duplicate fist.
  Failure check — No stalled squat, sliding foot or instant jump to full sprint.

09. First-person continuity
Show the supporting forearm at the lower edge and a brief glimpse of the passing leg. Leave the landing area visible. Avoid showing a knee passing through the wrist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Diagram the interval of simultaneous palm and shoe support. Measure both contact patches in obstacle coordinates and the smallest shin-to-arm gap. Show why the pose differs from a slowed speed vault.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Inspect palm and full sole together from above. Check heel overhang, planted foot slip, shin-to-wrist clearance and free shoe clearance. Test both travel directions, narrow rail without a foothold, angled approach and blocked exit. Reject unsuitable geometry in the report without changing detection.
SafetyVault-T1  Compare a full foothold to a rail that only fits the palm. Show where valid support ends.
SafetyVault-T2  Record both handed configurations if the current state permits them. Check for an inverted thumb after mirroring.
SafetyVault-T3  Approach obliquely, then obstruct the far floor. Inspect the support triangle and ensure the old refusal behavior remains.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 02 · Focused correction

~~~text
DYING SEOULS   /   02   /   SAFETY VAULT
FOCUSED CORRECTION   ·   Assignment key SafetyVault

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on safety vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for SafetyVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate SafetyVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Establish the deliberate hand-and-foot-supported technique from a clear side or three-quarter reference. Identify the supporting hand and opposing foot from visible evidence. Check that both have room. If there is no safety-vault state, demonstrate it on an isolated rig only.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Load the last grounded foot, reach and plant the supporting palm. Place the opposing shoe on solid top surface. Show two distinct contacts sharing weight. Turn the hips to open a channel between arm and braced leg. Pass the free leg through it, reach down to the far floor, unload the hand and push off the top foot as support changes. Keep the head tracking the exit. Do not fake it by slowing Speed Vault 01.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

SafetyVault-01  Select supports
  Body or state — Mark the reference palm and opposing loaded sole. Mirror only after identifying the source orientation and the available top area.
  Player view — Show the landing lane and working side.
  Failure check — If the support foot is obscured, seek another angle before choosing it.

SafetyVault-02  Approach
  Body or state — Keep the last stance foot grounded as the hips lower. Turn the rib cage slightly toward the planting side and bring the opposite knee up.
  Player view — A short reaching forearm should precede the leg.
  Failure check — No early sideways teleport or sprint-sized airborne dive.

SafetyVault-03  Hand plant
  Body or state — Set the palm sufficiently inside the edge to support the wrist. Bend the elbow under load without burying the forearm in the near face.
  Player view — Keep the grip below the sight line to the far floor.
  Failure check — Check real palm overlap, thumb orientation and wrist alignment.

SafetyVault-04  Foot plant
  Body or state — Land the opposing sole on the top. Show the contact patch and ankle angle from above and from outside. Keep the supporting knee flexed.
  Player view — The bracing shoe can appear briefly on the side opposite the palm.
  Failure check — A heel touching air while the foot claims full support fails.

SafetyVault-05  Thread
  Body or state — Open the hips and move the free knee and shoe between the two supports. The free arm counters rotation. Preserve space between shin, forearm and obstacle.
  Player view — Let the crossing leg sweep through the lower periphery.
  Failure check — Reject a calf passing through the wrist or a leg popping to the far side.

SafetyVault-06  Transfer
  Body or state — Reach the free leg toward the far floor. Unload hand and braced foot in the observed order. Let the braced ankle push before it follows.
  Player view — The view should clear as the free shoe descends.
  Failure check — No support peeling away before weight has another path.

SafetyVault-07  Walk out
  Body or state — Load the far foot with the pelvis moving over it. Bring the second leg through to a natural step and return both arms to locomotion.
  Player view — Resume the correct phase without a duplicate fist.
  Failure check — No stalled squat, sliding foot or instant jump to full sprint.

09. First-person continuity
Show the supporting forearm at the lower edge and a brief glimpse of the passing leg. Leave the landing area visible. Avoid showing a knee passing through the wrist.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Diagram the interval of simultaneous palm and shoe support. Measure both contact patches in obstacle coordinates and the smallest shin-to-arm gap. Show why the pose differs from a slowed speed vault.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Inspect palm and full sole together from above. Check heel overhang, planted foot slip, shin-to-wrist clearance and free shoe clearance. Test both travel directions, narrow rail without a foothold, angled approach and blocked exit. Reject unsuitable geometry in the report without changing detection.
SafetyVault-T1  Compare a full foothold to a rail that only fits the palm. Show where valid support ends.
SafetyVault-T2  Record both handed configurations if the current state permits them. Check for an inverted thumb after mirroring.
SafetyVault-T3  Approach obliquely, then obstruct the far floor. Inspect the support triangle and ensure the old refusal behavior remains.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 03 - Higher and two-hand vault

### 03 · Pose review

~~~text
DYING SEOULS   /   03   /   HIGHER AND TWO-HAND VAULT
POSE REVIEW   ·   Assignment key HighVault

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on higher and two-hand vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for HighVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HighVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the height and depth where the existing speed technique breaks down. Investigate the reported four-stud forearm penetration. Identify a supported two-hand technique from footage. A tall wall requiring a climb is a separate case.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show approach compression, final foot drive, both palms establishing support, shoulders advancing over the support, brief elbow loading, pelvis rising, knees tucking and legs clearing. Preserve the technique’s actual leg path. Extend through the shoulders to unload the hands, reach a landing foot down and absorb the impact into the exit. No unsupported extra rise or knees snapping through the chest.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HighVault-01  Eligibility
  Body or state — Measure wall height against chest and shoulder and top depth against two real palms. Identify the existing transition into direct climb.
  Player view — Keep the target top and destination readable before commitment.
  Failure check — Reject forcing this technique when no second grip fits.

HighVault-02  Drive
  Body or state — Track the last loaded foot and free knee. Keep the pelvis driving forward as the shoulders advance. Both elbows retain enough bend to absorb contact.
  Player view — Hands approach from distinct sides.
  Failure check — No knees folding fully before the grounded foot has pushed.

HighVault-03  First and second palm
  Body or state — Record each contact independently. Show the actual spacing and stagger. Use the matching visible surface of each rigid hand.
  Player view — Check each wrist separately from the player's eyes.
  Failure check — No simultaneous lock imposed solely for symmetry.

HighVault-04  Compression
  Body or state — Let the shoulders travel over the palms. Load both elbows while the hips rise behind the chest. Check forearms against the near edge.
  Player view — The lip passes under the arms, without an artificial camera kick.
  Failure check — Reject the historical arm-through-wall pose even if both hands are planted.

HighVault-05  Clearance
  Body or state — Tuck or pass the legs along the verified route. Measure both thighs, knees and shoes through the inside and far corners of the obstacle.
  Player view — Knees stay low enough to preserve a landing cue.
  Failure check — Reject shoe tunneling between two clean keys.

HighVault-06  Push
  Body or state — Straighten through the supporting chain, clear the hands in the evidenced order and extend the landing foot before descent ends.
  Player view — Hands clear the center without disappearing at full extension.
  Failure check — No extra height added after both hands have released.

HighVault-07  Exit
  Body or state — Show first forefoot contact through weight acceptance to the next two strides. Match the correct exit foot rather than reusing a speed-vault frame number.
  Player view — Resume the actual locomotion presentation once.
  Failure check — No double dip or forced 180-degree chest correction.

09. First-person continuity
Let both hands enter from their own sides. Show only the leg silhouettes the projection supports. Keep the far edge visible as the hands clear. No camera boost.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Revisit the four-stud test where Speed Vault 01 reported 0.27 studs of forearm and 0.09 of upper-arm penetration. These are historical defects. Compare the actual new swept mesh, including shoe edges, throughout the crossing.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Check each palm independently and sample the full arm against the near edge. Test standard, four-stud-high, thin and deep barriers plus low headroom. Compare whole-shoe clearance with the 0.15-stud project target. Show which geometries require a different technique. Do not force it on all medium walls.
HighVault-T1  Compare the standard fixture with the four-stud wall from an identical start. Identify where either palm cannot anchor.
HighVault-T2  Repeat on 0.5 and 3 stud depths where available. Show near and far corners from above.
HighVault-T3  Test a low ceiling, a wall near the free side and a blocked landing. Report fallback state and the moment it is selected.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 03 · Animation after approval

~~~text
DYING SEOULS   /   03   /   HIGHER AND TWO-HAND VAULT
ANIMATION AFTER APPROVAL   ·   Assignment key HighVault

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on higher and two-hand vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for HighVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HighVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the height and depth where the existing speed technique breaks down. Investigate the reported four-stud forearm penetration. Identify a supported two-hand technique from footage. A tall wall requiring a climb is a separate case.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show approach compression, final foot drive, both palms establishing support, shoulders advancing over the support, brief elbow loading, pelvis rising, knees tucking and legs clearing. Preserve the technique’s actual leg path. Extend through the shoulders to unload the hands, reach a landing foot down and absorb the impact into the exit. No unsupported extra rise or knees snapping through the chest.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HighVault-01  Eligibility
  Body or state — Measure wall height against chest and shoulder and top depth against two real palms. Identify the existing transition into direct climb.
  Player view — Keep the target top and destination readable before commitment.
  Failure check — Reject forcing this technique when no second grip fits.

HighVault-02  Drive
  Body or state — Track the last loaded foot and free knee. Keep the pelvis driving forward as the shoulders advance. Both elbows retain enough bend to absorb contact.
  Player view — Hands approach from distinct sides.
  Failure check — No knees folding fully before the grounded foot has pushed.

HighVault-03  First and second palm
  Body or state — Record each contact independently. Show the actual spacing and stagger. Use the matching visible surface of each rigid hand.
  Player view — Check each wrist separately from the player's eyes.
  Failure check — No simultaneous lock imposed solely for symmetry.

HighVault-04  Compression
  Body or state — Let the shoulders travel over the palms. Load both elbows while the hips rise behind the chest. Check forearms against the near edge.
  Player view — The lip passes under the arms, without an artificial camera kick.
  Failure check — Reject the historical arm-through-wall pose even if both hands are planted.

HighVault-05  Clearance
  Body or state — Tuck or pass the legs along the verified route. Measure both thighs, knees and shoes through the inside and far corners of the obstacle.
  Player view — Knees stay low enough to preserve a landing cue.
  Failure check — Reject shoe tunneling between two clean keys.

HighVault-06  Push
  Body or state — Straighten through the supporting chain, clear the hands in the evidenced order and extend the landing foot before descent ends.
  Player view — Hands clear the center without disappearing at full extension.
  Failure check — No extra height added after both hands have released.

HighVault-07  Exit
  Body or state — Show first forefoot contact through weight acceptance to the next two strides. Match the correct exit foot rather than reusing a speed-vault frame number.
  Player view — Resume the actual locomotion presentation once.
  Failure check — No double dip or forced 180-degree chest correction.

09. First-person continuity
Let both hands enter from their own sides. Show only the leg silhouettes the projection supports. Keep the far edge visible as the hands clear. No camera boost.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Revisit the four-stud test where Speed Vault 01 reported 0.27 studs of forearm and 0.09 of upper-arm penetration. These are historical defects. Compare the actual new swept mesh, including shoe edges, throughout the crossing.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Check each palm independently and sample the full arm against the near edge. Test standard, four-stud-high, thin and deep barriers plus low headroom. Compare whole-shoe clearance with the 0.15-stud project target. Show which geometries require a different technique. Do not force it on all medium walls.
HighVault-T1  Compare the standard fixture with the four-stud wall from an identical start. Identify where either palm cannot anchor.
HighVault-T2  Repeat on 0.5 and 3 stud depths where available. Show near and far corners from above.
HighVault-T3  Test a low ceiling, a wall near the free side and a blocked landing. Report fallback state and the moment it is selected.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 03 · Focused correction

~~~text
DYING SEOULS   /   03   /   HIGHER AND TWO-HAND VAULT
FOCUSED CORRECTION   ·   Assignment key HighVault

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on higher and two-hand vault in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Vaulting — Reference and pose brief
• Speed Vault 01 — Animation
Also read the latest note for HighVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HighVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the height and depth where the existing speed technique breaks down. Investigate the reported four-stud forearm penetration. Identify a supported two-hand technique from footage. A tall wall requiring a climb is a separate case.
Speed Vault 01 and the requested 0.72-second experiment are neighboring work, not timing templates for this move. Verify the current decision before using either as a comparison. Track position projected along approach and exit, especially on diagonals. A scripted root can report zero assembly velocity while moving. Use displacement divided by elapsed time. Report incoming, lowest sustained, average crossing and outgoing speed with the distance and interval used. Separate intended braking from a one-frame clamp. Never extend the landing or shorten the action for a score.

07. Body mechanics and continuity
Show approach compression, final foot drive, both palms establishing support, shoulders advancing over the support, brief elbow loading, pelvis rising, knees tucking and legs clearing. Preserve the technique’s actual leg path. Extend through the shoulders to unload the hands, reach a landing foot down and absorb the impact into the exit. No unsupported extra rise or knees snapping through the chest.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HighVault-01  Eligibility
  Body or state — Measure wall height against chest and shoulder and top depth against two real palms. Identify the existing transition into direct climb.
  Player view — Keep the target top and destination readable before commitment.
  Failure check — Reject forcing this technique when no second grip fits.

HighVault-02  Drive
  Body or state — Track the last loaded foot and free knee. Keep the pelvis driving forward as the shoulders advance. Both elbows retain enough bend to absorb contact.
  Player view — Hands approach from distinct sides.
  Failure check — No knees folding fully before the grounded foot has pushed.

HighVault-03  First and second palm
  Body or state — Record each contact independently. Show the actual spacing and stagger. Use the matching visible surface of each rigid hand.
  Player view — Check each wrist separately from the player's eyes.
  Failure check — No simultaneous lock imposed solely for symmetry.

HighVault-04  Compression
  Body or state — Let the shoulders travel over the palms. Load both elbows while the hips rise behind the chest. Check forearms against the near edge.
  Player view — The lip passes under the arms, without an artificial camera kick.
  Failure check — Reject the historical arm-through-wall pose even if both hands are planted.

HighVault-05  Clearance
  Body or state — Tuck or pass the legs along the verified route. Measure both thighs, knees and shoes through the inside and far corners of the obstacle.
  Player view — Knees stay low enough to preserve a landing cue.
  Failure check — Reject shoe tunneling between two clean keys.

HighVault-06  Push
  Body or state — Straighten through the supporting chain, clear the hands in the evidenced order and extend the landing foot before descent ends.
  Player view — Hands clear the center without disappearing at full extension.
  Failure check — No extra height added after both hands have released.

HighVault-07  Exit
  Body or state — Show first forefoot contact through weight acceptance to the next two strides. Match the correct exit foot rather than reusing a speed-vault frame number.
  Player view — Resume the actual locomotion presentation once.
  Failure check — No double dip or forced 180-degree chest correction.

09. First-person continuity
Let both hands enter from their own sides. Show only the leg silhouettes the projection supports. Keep the far edge visible as the hands clear. No camera boost.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Revisit the four-stud test where Speed Vault 01 reported 0.27 studs of forearm and 0.09 of upper-arm penetration. These are historical defects. Compare the actual new swept mesh, including shoe edges, throughout the crossing.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Check each palm independently and sample the full arm against the near edge. Test standard, four-stud-high, thin and deep barriers plus low headroom. Compare whole-shoe clearance with the 0.15-stud project target. Show which geometries require a different technique. Do not force it on all medium walls.
HighVault-T1  Compare the standard fixture with the four-stud wall from an identical start. Identify where either palm cannot anchor.
HighVault-T2  Repeat on 0.5 and 3 stud depths where available. Show near and far corners from above.
HighVault-T3  Test a low ceiling, a wall near the free side and a blocked landing. Report fallback state and the moment it is selected.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 04 - Ledge grab and catch

### 04 · Pose review

~~~text
DYING SEOULS   /   04   /   LEDGE GRAB AND CATCH
POSE REVIEW   ·   Assignment key LedgeCatch

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on ledge grab and catch in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
• Last Sunrise - third person reference
Also read the latest note for LedgeCatch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeCatch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
First reproduce my Space key problem. Log input, approach velocity, airborne state, candidate ID, ray hits, rejection reason and actual selected state. Separate Jump, direct Climb, Ledge Catch and Ledge Hold. Check whether a fresh Space press is required after jumping. Verify current bindings instead of assuming. Check for the historical held versus moveInput shadowing bug. Do not patch the controller in this pass.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last airborne pose, gaze at the lip, chest facing the wall and shoulders reaching before the elbows extend. Turn each palm toward the top. Show the curled part of the rigid hand over the edge. Let the pelvis continue briefly after grip, shoulders take the load and legs swing under control. Feet brace only against a real wall. Settle directly into hold without a second bounce. Separate rising catches from downward catches.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeCatch-01  Eligibility
  Body or state — Mark input and the last frame the hand can reach. Check actual lip height, face normal, wall distance, free width and the vertical space beneath it.
  Player view — The intended lip stays legible before the arms rise.
  Failure check — No animation credit for a jump-up climb playing instead of catch.

LedgeCatch-02  Pre-contact
  Body or state — Rotate chest toward the wall. Reach through the clavicles, then the elbows. Keep wrists oriented toward the actual top. Let legs continue the entry arc.
  Player view — Show the hands reaching from their own sides. Check the incoming sprint arms have relinquished control.
  Failure check — No instantaneous full extension at the first grip frame.

LedgeCatch-03  First grip
  Body or state — Mark where the palm first bears on the top and where the curled edge clears the lip. Do not infer pressure from a hidden wrist.
  Player view — A curled tip should turn over the edge rather than face the eye.
  Failure check — Reject hovering palms, palm-through-wall or wrists supporting empty space.

LedgeCatch-04  Second grip
  Body or state — Record contact separately. Respect available width and shoulder separation. Show any short one-arm load only with evidence.
  Player view — Show the second hand entering its own slot without crossing the first.
  Failure check — If a hand misses, determine whether placement or actual span is at fault.

LedgeCatch-05  Arrest
  Body or state — Let the hips continue down relative to the now fixed hands. Show scapular loading, elbow response and controlled chest approach. Preserve incoming horizontal momentum in the leg swing.
  Player view — The edge moves upward relative to the eye as weight settles.
  Failure check — No body freeze on contact, chin through concrete or extra camera shake.

LedgeCatch-06  Brace
  Body or state — Bring the feet toward the wall only where real wall support exists. Compare one knee bent forward with the other trailing on angled catches.
  Player view — Looking down must reveal a connected lower body if visible.
  Failure check — An unsupported portion of wall cannot stop the shoe.

LedgeCatch-07  Settle
  Body or state — Match the first stable hang with the same hand positions. Allow residual motion to decay before repeating the idle.
  Player view — Grip and lip remain in register through the ownership change.
  Failure check — Reject a second catch, floating reset, snap or a sudden standing pose.

09. First-person continuity
The lip should approach naturally. Hands enter from opposite lower sides and stay attached to the same world points as the body settles. No instant arm spawn, wrist rings, hooked silhouettes pointing away from the edge, wall penetration or forced camera nod.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Produce an input-to-state trace from the last grounded stride to stable hold. Show input consumed, eligibility result, actual state, each contact frame, lowest hip and first stable hold. Use the old L15693 failure as diagnostic history only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Use a verified solid Lab ledge. Check top, face normal, grip width, reachable height, foot room and overhead space separately. Test rising, falling, oblique, off-center, too far, narrow edge and blocked top. A catch can be valid with no pull-up room. Show successful and rejected inputs. Verify release, both shuffle directions and pull-up still work on a valid top.
LedgeCatch-T1  On the same verified lip compare a jump-and-catch with an airborne reach during descent. Check fresh versus held Space according to the actual controller.
LedgeCatch-T2  Repeat from left and right offsets plus a near miss. Record the first failed check for the miss.
LedgeCatch-T3  Compare a standable top to one with a low obstruction. Separate the result of grip eligibility from standing eligibility.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 04 · Animation after approval

~~~text
DYING SEOULS   /   04   /   LEDGE GRAB AND CATCH
ANIMATION AFTER APPROVAL   ·   Assignment key LedgeCatch

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on ledge grab and catch in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
• Last Sunrise - third person reference
Also read the latest note for LedgeCatch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeCatch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
First reproduce my Space key problem. Log input, approach velocity, airborne state, candidate ID, ray hits, rejection reason and actual selected state. Separate Jump, direct Climb, Ledge Catch and Ledge Hold. Check whether a fresh Space press is required after jumping. Verify current bindings instead of assuming. Check for the historical held versus moveInput shadowing bug. Do not patch the controller in this pass.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last airborne pose, gaze at the lip, chest facing the wall and shoulders reaching before the elbows extend. Turn each palm toward the top. Show the curled part of the rigid hand over the edge. Let the pelvis continue briefly after grip, shoulders take the load and legs swing under control. Feet brace only against a real wall. Settle directly into hold without a second bounce. Separate rising catches from downward catches.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeCatch-01  Eligibility
  Body or state — Mark input and the last frame the hand can reach. Check actual lip height, face normal, wall distance, free width and the vertical space beneath it.
  Player view — The intended lip stays legible before the arms rise.
  Failure check — No animation credit for a jump-up climb playing instead of catch.

LedgeCatch-02  Pre-contact
  Body or state — Rotate chest toward the wall. Reach through the clavicles, then the elbows. Keep wrists oriented toward the actual top. Let legs continue the entry arc.
  Player view — Show the hands reaching from their own sides. Check the incoming sprint arms have relinquished control.
  Failure check — No instantaneous full extension at the first grip frame.

LedgeCatch-03  First grip
  Body or state — Mark where the palm first bears on the top and where the curled edge clears the lip. Do not infer pressure from a hidden wrist.
  Player view — A curled tip should turn over the edge rather than face the eye.
  Failure check — Reject hovering palms, palm-through-wall or wrists supporting empty space.

LedgeCatch-04  Second grip
  Body or state — Record contact separately. Respect available width and shoulder separation. Show any short one-arm load only with evidence.
  Player view — Show the second hand entering its own slot without crossing the first.
  Failure check — If a hand misses, determine whether placement or actual span is at fault.

LedgeCatch-05  Arrest
  Body or state — Let the hips continue down relative to the now fixed hands. Show scapular loading, elbow response and controlled chest approach. Preserve incoming horizontal momentum in the leg swing.
  Player view — The edge moves upward relative to the eye as weight settles.
  Failure check — No body freeze on contact, chin through concrete or extra camera shake.

LedgeCatch-06  Brace
  Body or state — Bring the feet toward the wall only where real wall support exists. Compare one knee bent forward with the other trailing on angled catches.
  Player view — Looking down must reveal a connected lower body if visible.
  Failure check — An unsupported portion of wall cannot stop the shoe.

LedgeCatch-07  Settle
  Body or state — Match the first stable hang with the same hand positions. Allow residual motion to decay before repeating the idle.
  Player view — Grip and lip remain in register through the ownership change.
  Failure check — Reject a second catch, floating reset, snap or a sudden standing pose.

09. First-person continuity
The lip should approach naturally. Hands enter from opposite lower sides and stay attached to the same world points as the body settles. No instant arm spawn, wrist rings, hooked silhouettes pointing away from the edge, wall penetration or forced camera nod.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Produce an input-to-state trace from the last grounded stride to stable hold. Show input consumed, eligibility result, actual state, each contact frame, lowest hip and first stable hold. Use the old L15693 failure as diagnostic history only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Use a verified solid Lab ledge. Check top, face normal, grip width, reachable height, foot room and overhead space separately. Test rising, falling, oblique, off-center, too far, narrow edge and blocked top. A catch can be valid with no pull-up room. Show successful and rejected inputs. Verify release, both shuffle directions and pull-up still work on a valid top.
LedgeCatch-T1  On the same verified lip compare a jump-and-catch with an airborne reach during descent. Check fresh versus held Space according to the actual controller.
LedgeCatch-T2  Repeat from left and right offsets plus a near miss. Record the first failed check for the miss.
LedgeCatch-T3  Compare a standable top to one with a low obstruction. Separate the result of grip eligibility from standing eligibility.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 04 · Focused correction

~~~text
DYING SEOULS   /   04   /   LEDGE GRAB AND CATCH
FOCUSED CORRECTION   ·   Assignment key LedgeCatch

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on ledge grab and catch in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
• Last Sunrise - third person reference
Also read the latest note for LedgeCatch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeCatch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
First reproduce my Space key problem. Log input, approach velocity, airborne state, candidate ID, ray hits, rejection reason and actual selected state. Separate Jump, direct Climb, Ledge Catch and Ledge Hold. Check whether a fresh Space press is required after jumping. Verify current bindings instead of assuming. Check for the historical held versus moveInput shadowing bug. Do not patch the controller in this pass.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last airborne pose, gaze at the lip, chest facing the wall and shoulders reaching before the elbows extend. Turn each palm toward the top. Show the curled part of the rigid hand over the edge. Let the pelvis continue briefly after grip, shoulders take the load and legs swing under control. Feet brace only against a real wall. Settle directly into hold without a second bounce. Separate rising catches from downward catches.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeCatch-01  Eligibility
  Body or state — Mark input and the last frame the hand can reach. Check actual lip height, face normal, wall distance, free width and the vertical space beneath it.
  Player view — The intended lip stays legible before the arms rise.
  Failure check — No animation credit for a jump-up climb playing instead of catch.

LedgeCatch-02  Pre-contact
  Body or state — Rotate chest toward the wall. Reach through the clavicles, then the elbows. Keep wrists oriented toward the actual top. Let legs continue the entry arc.
  Player view — Show the hands reaching from their own sides. Check the incoming sprint arms have relinquished control.
  Failure check — No instantaneous full extension at the first grip frame.

LedgeCatch-03  First grip
  Body or state — Mark where the palm first bears on the top and where the curled edge clears the lip. Do not infer pressure from a hidden wrist.
  Player view — A curled tip should turn over the edge rather than face the eye.
  Failure check — Reject hovering palms, palm-through-wall or wrists supporting empty space.

LedgeCatch-04  Second grip
  Body or state — Record contact separately. Respect available width and shoulder separation. Show any short one-arm load only with evidence.
  Player view — Show the second hand entering its own slot without crossing the first.
  Failure check — If a hand misses, determine whether placement or actual span is at fault.

LedgeCatch-05  Arrest
  Body or state — Let the hips continue down relative to the now fixed hands. Show scapular loading, elbow response and controlled chest approach. Preserve incoming horizontal momentum in the leg swing.
  Player view — The edge moves upward relative to the eye as weight settles.
  Failure check — No body freeze on contact, chin through concrete or extra camera shake.

LedgeCatch-06  Brace
  Body or state — Bring the feet toward the wall only where real wall support exists. Compare one knee bent forward with the other trailing on angled catches.
  Player view — Looking down must reveal a connected lower body if visible.
  Failure check — An unsupported portion of wall cannot stop the shoe.

LedgeCatch-07  Settle
  Body or state — Match the first stable hang with the same hand positions. Allow residual motion to decay before repeating the idle.
  Player view — Grip and lip remain in register through the ownership change.
  Failure check — Reject a second catch, floating reset, snap or a sudden standing pose.

09. First-person continuity
The lip should approach naturally. Hands enter from opposite lower sides and stay attached to the same world points as the body settles. No instant arm spawn, wrist rings, hooked silhouettes pointing away from the edge, wall penetration or forced camera nod.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Produce an input-to-state trace from the last grounded stride to stable hold. Show input consumed, eligibility result, actual state, each contact frame, lowest hip and first stable hold. Use the old L15693 failure as diagnostic history only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Use a verified solid Lab ledge. Check top, face normal, grip width, reachable height, foot room and overhead space separately. Test rising, falling, oblique, off-center, too far, narrow edge and blocked top. A catch can be valid with no pull-up room. Show successful and rejected inputs. Verify release, both shuffle directions and pull-up still work on a valid top.
LedgeCatch-T1  On the same verified lip compare a jump-and-catch with an airborne reach during descent. Check fresh versus held Space according to the actual controller.
LedgeCatch-T2  Repeat from left and right offsets plus a near miss. Record the first failed check for the miss.
LedgeCatch-T3  Compare a standable top to one with a low obstruction. Separate the result of grip eligibility from standing eligibility.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 05 - Hanging idle and wall brace

### 05 · Pose review

~~~text
DYING SEOULS   /   05   /   HANGING IDLE AND WALL BRACE
POSE REVIEW   ·   Assignment key HangIdle

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on hanging idle and wall brace in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HangIdle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangIdle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from an actual settled catch. Inspect hands, shoulder width, center of mass, wall distance and whether each shoe can touch. Separate a supported wall hang from a free hang under an overhang.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Keep both grips planted. Carry the residual catch swing into a diminishing settle. Shoulders support the load, elbows retain natural give and hips hang beneath the grips. Keep knees softly bent and asymmetric. Add restrained breathing through ribs and shoulders only if visible. A foot with no wall must hang freely. No rhythmic leg pumping, synchronized elbow curls or repeated shoulder shrug.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangIdle-01  Arrival
  Body or state — Start on the catch's actual final grip transforms. Record left and right shoulder height, pelvis velocity and free-leg direction.
  Player view — The lip and hands should survive the transition without a cut.
  Failure check — Reject resetting into a generic hanging start.

HangIdle-02  Load
  Body or state — Keep the load distributed through shoulders with natural elbow give. Let rib cage settle below the grip line without shrugging into the ears.
  Player view — Looking forward should show the same contact anchors.
  Failure check — No alternating hand release to manufacture breathing.

HangIdle-03  Swing decay
  Body or state — Continue the incoming pelvis arc with diminishing amplitude. Legs lag the pelvis rather than copying its angle.
  Player view — Do not add camera breathing or forced head swing.
  Failure check — Reject an identical large pendulum on every cycle.

HangIdle-04  Wall brace
  Body or state — When the wall exists, keep each braced toe at a fixed patch and accommodate breathing through knees and hips.
  Player view — Check the downward angle for shin clipping.
  Failure check — A vertical toe slide with no weight change is a failure.

HangIdle-05  Free hang
  Body or state — Without a wall let knees relax asymmetrically and preserve gravitational alignment. Keep feet away from imaginary surfaces.
  Player view — A downward glance must not expose detached leg caps.
  Failure check — No cycling bicycle motion or feet fixed in midair.

HangIdle-06  Loop
  Body or state — Compare end and start transforms and velocities as well as pose. Keep the chest motion restrained. Test an idle seam away from the catch.
  Player view — No rhythmic camera jumps or repeating clothing flash.
  Failure check — Matching poses with a reversed velocity can still pop.

HangIdle-07  Interrupt
  Body or state — Leave hold at different points in the loop. Keep the appropriate grip loaded into a shuffle or both into a pull.
  Player view — Only the requested movement should take limb ownership.
  Failure check — No wait for a loop boundary or compulsory recenter.

09. First-person continuity
Keep the edge and grip silhouettes steady while looking across and down. Do not drive camera breathing or hide a grip defect with sleeves. Looking sideways must not expose shoulder caps.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Plot both palms and any braced shoe relative to their surfaces over 15 seconds. Compare one loop, multiple loops and the outgoing action. Separate root drift, contact drift and decorative chest motion.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Hold for at least 15 seconds. Compare first and last grip positions, test look left/right/down, free and braced hangs, idle into either shuffle, release and immediate pull-up. Check missing support, input interruption and the loop boundary. Report drift per hand and per braced shoe.
HangIdle-T1  Test free and braced holds on a solid wall and an overhang. Show actual foot contact or empty space.
HangIdle-T2  Look along the ledge, down and back. Compare first person, third person and the same limb markers.
HangIdle-T3  Interrupt early, halfway and near the loop seam with left, right, pull and drop. Verify immediate input response.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 05 · Animation after approval

~~~text
DYING SEOULS   /   05   /   HANGING IDLE AND WALL BRACE
ANIMATION AFTER APPROVAL   ·   Assignment key HangIdle

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on hanging idle and wall brace in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HangIdle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangIdle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from an actual settled catch. Inspect hands, shoulder width, center of mass, wall distance and whether each shoe can touch. Separate a supported wall hang from a free hang under an overhang.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Keep both grips planted. Carry the residual catch swing into a diminishing settle. Shoulders support the load, elbows retain natural give and hips hang beneath the grips. Keep knees softly bent and asymmetric. Add restrained breathing through ribs and shoulders only if visible. A foot with no wall must hang freely. No rhythmic leg pumping, synchronized elbow curls or repeated shoulder shrug.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangIdle-01  Arrival
  Body or state — Start on the catch's actual final grip transforms. Record left and right shoulder height, pelvis velocity and free-leg direction.
  Player view — The lip and hands should survive the transition without a cut.
  Failure check — Reject resetting into a generic hanging start.

HangIdle-02  Load
  Body or state — Keep the load distributed through shoulders with natural elbow give. Let rib cage settle below the grip line without shrugging into the ears.
  Player view — Looking forward should show the same contact anchors.
  Failure check — No alternating hand release to manufacture breathing.

HangIdle-03  Swing decay
  Body or state — Continue the incoming pelvis arc with diminishing amplitude. Legs lag the pelvis rather than copying its angle.
  Player view — Do not add camera breathing or forced head swing.
  Failure check — Reject an identical large pendulum on every cycle.

HangIdle-04  Wall brace
  Body or state — When the wall exists, keep each braced toe at a fixed patch and accommodate breathing through knees and hips.
  Player view — Check the downward angle for shin clipping.
  Failure check — A vertical toe slide with no weight change is a failure.

HangIdle-05  Free hang
  Body or state — Without a wall let knees relax asymmetrically and preserve gravitational alignment. Keep feet away from imaginary surfaces.
  Player view — A downward glance must not expose detached leg caps.
  Failure check — No cycling bicycle motion or feet fixed in midair.

HangIdle-06  Loop
  Body or state — Compare end and start transforms and velocities as well as pose. Keep the chest motion restrained. Test an idle seam away from the catch.
  Player view — No rhythmic camera jumps or repeating clothing flash.
  Failure check — Matching poses with a reversed velocity can still pop.

HangIdle-07  Interrupt
  Body or state — Leave hold at different points in the loop. Keep the appropriate grip loaded into a shuffle or both into a pull.
  Player view — Only the requested movement should take limb ownership.
  Failure check — No wait for a loop boundary or compulsory recenter.

09. First-person continuity
Keep the edge and grip silhouettes steady while looking across and down. Do not drive camera breathing or hide a grip defect with sleeves. Looking sideways must not expose shoulder caps.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Plot both palms and any braced shoe relative to their surfaces over 15 seconds. Compare one loop, multiple loops and the outgoing action. Separate root drift, contact drift and decorative chest motion.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Hold for at least 15 seconds. Compare first and last grip positions, test look left/right/down, free and braced hangs, idle into either shuffle, release and immediate pull-up. Check missing support, input interruption and the loop boundary. Report drift per hand and per braced shoe.
HangIdle-T1  Test free and braced holds on a solid wall and an overhang. Show actual foot contact or empty space.
HangIdle-T2  Look along the ledge, down and back. Compare first person, third person and the same limb markers.
HangIdle-T3  Interrupt early, halfway and near the loop seam with left, right, pull and drop. Verify immediate input response.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 05 · Focused correction

~~~text
DYING SEOULS   /   05   /   HANGING IDLE AND WALL BRACE
FOCUSED CORRECTION   ·   Assignment key HangIdle

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on hanging idle and wall brace in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HangIdle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangIdle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from an actual settled catch. Inspect hands, shoulder width, center of mass, wall distance and whether each shoe can touch. Separate a supported wall hang from a free hang under an overhang.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Keep both grips planted. Carry the residual catch swing into a diminishing settle. Shoulders support the load, elbows retain natural give and hips hang beneath the grips. Keep knees softly bent and asymmetric. Add restrained breathing through ribs and shoulders only if visible. A foot with no wall must hang freely. No rhythmic leg pumping, synchronized elbow curls or repeated shoulder shrug.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangIdle-01  Arrival
  Body or state — Start on the catch's actual final grip transforms. Record left and right shoulder height, pelvis velocity and free-leg direction.
  Player view — The lip and hands should survive the transition without a cut.
  Failure check — Reject resetting into a generic hanging start.

HangIdle-02  Load
  Body or state — Keep the load distributed through shoulders with natural elbow give. Let rib cage settle below the grip line without shrugging into the ears.
  Player view — Looking forward should show the same contact anchors.
  Failure check — No alternating hand release to manufacture breathing.

HangIdle-03  Swing decay
  Body or state — Continue the incoming pelvis arc with diminishing amplitude. Legs lag the pelvis rather than copying its angle.
  Player view — Do not add camera breathing or forced head swing.
  Failure check — Reject an identical large pendulum on every cycle.

HangIdle-04  Wall brace
  Body or state — When the wall exists, keep each braced toe at a fixed patch and accommodate breathing through knees and hips.
  Player view — Check the downward angle for shin clipping.
  Failure check — A vertical toe slide with no weight change is a failure.

HangIdle-05  Free hang
  Body or state — Without a wall let knees relax asymmetrically and preserve gravitational alignment. Keep feet away from imaginary surfaces.
  Player view — A downward glance must not expose detached leg caps.
  Failure check — No cycling bicycle motion or feet fixed in midair.

HangIdle-06  Loop
  Body or state — Compare end and start transforms and velocities as well as pose. Keep the chest motion restrained. Test an idle seam away from the catch.
  Player view — No rhythmic camera jumps or repeating clothing flash.
  Failure check — Matching poses with a reversed velocity can still pop.

HangIdle-07  Interrupt
  Body or state — Leave hold at different points in the loop. Keep the appropriate grip loaded into a shuffle or both into a pull.
  Player view — Only the requested movement should take limb ownership.
  Failure check — No wait for a loop boundary or compulsory recenter.

09. First-person continuity
Keep the edge and grip silhouettes steady while looking across and down. Do not drive camera breathing or hide a grip defect with sleeves. Looking sideways must not expose shoulder caps.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Plot both palms and any braced shoe relative to their surfaces over 15 seconds. Compare one loop, multiple loops and the outgoing action. Separate root drift, contact drift and decorative chest motion.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Hold for at least 15 seconds. Compare first and last grip positions, test look left/right/down, free and braced hangs, idle into either shuffle, release and immediate pull-up. Check missing support, input interruption and the loop boundary. Report drift per hand and per braced shoe.
HangIdle-T1  Test free and braced holds on a solid wall and an overhang. Show actual foot contact or empty space.
HangIdle-T2  Look along the ledge, down and back. Compare first person, third person and the same limb markers.
HangIdle-T3  Interrupt early, halfway and near the loop seam with left, right, pull and drop. Verify immediate input response.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 06 - Shuffle left, right and reverse

### 06 · Pose review

~~~text
DYING SEOULS   /   06   /   SHUFFLE LEFT, RIGHT AND REVERSE
POSE REVIEW   ·   Assignment key LedgeShuffle

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on shuffle left, right and reverse in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Last Sunrise - movement reference
Also read the latest note for LedgeShuffle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeShuffle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use the existing authorized ledge notes. Establish the contact order for each direction and measure side travel against the ledge. Identify feet glued to empty space, torso sliding before reach, paired hands moving together and direction-change jumps.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Going right, load the left grip, release the right, reach along the edge, turn and close the right hand on a valid point. Only then carry the rib cage and pelvis underneath it. Unload and bring the left hand after it. Let braced shoes step with the weight transfer. Going left, reverse anatomical roles and verify the actual mesh, spacing and contacts. Keep at least one grip credible throughout. Reverse by finishing or withdrawing the free reach from the current support. Never restart from an unrelated neutral pose.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeShuffle-01  Right load
  Body or state — Keep the left hand anchored. Move the chest enough to unweight the right shoulder while hips remain supported. Select a valid point inside the next span.
  Player view — Left grip stays fixed against the same surface feature.
  Failure check — Reject the body translating a full step before the free hand moves.

LedgeShuffle-02  Right reach
  Body or state — Peel off the right palm, lead with the shoulder, then extend elbow and rotate the hand over the new lip. Keep the left elbow responsive.
  Player view — Right hand moves laterally and the lip stays stable.
  Failure check — No hand skating along concrete while visibly loaded.

LedgeShuffle-03  Right load transfer
  Body or state — Verify the new right grip before moving the rib cage and then pelvis toward it. Let the braced right foot seek a valid contact.
  Player view — The anchored left hand recedes relative to the eye as the body travels.
  Failure check — Both hands cannot be visibly off the lip together.

LedgeShuffle-04  Right gather
  Body or state — Peel the unloaded left grip off, bring it toward the right while preserving usable spacing and settle the trailing shoe.
  Player view — Keep the gathering hand on its side.
  Failure check — Reject hands overlapping or the body snapping to the next marker.

LedgeShuffle-05  Left cycle
  Body or state — Demonstrate right support, left release, left reach, new left load, chest and pelvis shift, right gather as separately marked events. Recheck the thumb edges after changing sides.
  Player view — Left now leads. The right anchor travels only by perspective.
  Failure check — No negative-scale mirror or swapped anatomical names.

LedgeShuffle-06  Reverse before grip
  Body or state — When direction changes mid-reach, keep the supporting hand, retract or redirect the still-free hand and establish a safe grip before changing load.
  Player view — A visible free hand must travel back continuously.
  Failure check — No resetting the entire pose to frame zero.

LedgeShuffle-07  Reverse after grip
  Body or state — Use the newly established support to unload the returning limb. Check the pelvis does not carry beyond the valid end.
  Player view — Hands exchange ownership once without a flash.
  Failure check — No uncommanded drop or one-frame teleport.

LedgeShuffle-08  End stop
  Body or state — Keep both hands within the valid span. Shorten the last reach only where the actual controller permits travel. Blend to the current hanging pose.
  Player view — The edge must remain stable at the stop.
  Failure check — No hand gripping past the last valid surface.

09. First-person continuity
The free hand should lead, the anchored hand should travel across the screen only as the player moves relative to it. Keep the edge stable. No alternating camera shakes, detached arms or fists sliding together.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Create two grip timelines and a signed distance plot along the edge. Mark release, reacquisition, load transfer and gather. Compare the same physical distance both ways and distinguish grip slip from camera parallax.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test single taps, a held traverse in each direction, stop mid-reach, reversal before contact and after loading, rapid A/D, both endpoints, a gap, a corner with no valid link, then pull-up and drop. Graph hand position along the edge and mark support intervals. Show both directions at full speed and from above. Do not add corner traversal.
LedgeShuffle-T1  Single tap and hold each direction for several cycles. Stop during reach, transfer and gather.
LedgeShuffle-T2  Reverse before and after the leading hand plants, then alternate A/D rapidly. Confirm no lost anchor.
LedgeShuffle-T3  Reach both ends, broken links and a gap. Exit to hang, drop and pull-up. Do not create unsupported corner moves.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 06 · Animation after approval

~~~text
DYING SEOULS   /   06   /   SHUFFLE LEFT, RIGHT AND REVERSE
ANIMATION AFTER APPROVAL   ·   Assignment key LedgeShuffle

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on shuffle left, right and reverse in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Last Sunrise - movement reference
Also read the latest note for LedgeShuffle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeShuffle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use the existing authorized ledge notes. Establish the contact order for each direction and measure side travel against the ledge. Identify feet glued to empty space, torso sliding before reach, paired hands moving together and direction-change jumps.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Going right, load the left grip, release the right, reach along the edge, turn and close the right hand on a valid point. Only then carry the rib cage and pelvis underneath it. Unload and bring the left hand after it. Let braced shoes step with the weight transfer. Going left, reverse anatomical roles and verify the actual mesh, spacing and contacts. Keep at least one grip credible throughout. Reverse by finishing or withdrawing the free reach from the current support. Never restart from an unrelated neutral pose.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeShuffle-01  Right load
  Body or state — Keep the left hand anchored. Move the chest enough to unweight the right shoulder while hips remain supported. Select a valid point inside the next span.
  Player view — Left grip stays fixed against the same surface feature.
  Failure check — Reject the body translating a full step before the free hand moves.

LedgeShuffle-02  Right reach
  Body or state — Peel off the right palm, lead with the shoulder, then extend elbow and rotate the hand over the new lip. Keep the left elbow responsive.
  Player view — Right hand moves laterally and the lip stays stable.
  Failure check — No hand skating along concrete while visibly loaded.

LedgeShuffle-03  Right load transfer
  Body or state — Verify the new right grip before moving the rib cage and then pelvis toward it. Let the braced right foot seek a valid contact.
  Player view — The anchored left hand recedes relative to the eye as the body travels.
  Failure check — Both hands cannot be visibly off the lip together.

LedgeShuffle-04  Right gather
  Body or state — Peel the unloaded left grip off, bring it toward the right while preserving usable spacing and settle the trailing shoe.
  Player view — Keep the gathering hand on its side.
  Failure check — Reject hands overlapping or the body snapping to the next marker.

LedgeShuffle-05  Left cycle
  Body or state — Demonstrate right support, left release, left reach, new left load, chest and pelvis shift, right gather as separately marked events. Recheck the thumb edges after changing sides.
  Player view — Left now leads. The right anchor travels only by perspective.
  Failure check — No negative-scale mirror or swapped anatomical names.

LedgeShuffle-06  Reverse before grip
  Body or state — When direction changes mid-reach, keep the supporting hand, retract or redirect the still-free hand and establish a safe grip before changing load.
  Player view — A visible free hand must travel back continuously.
  Failure check — No resetting the entire pose to frame zero.

LedgeShuffle-07  Reverse after grip
  Body or state — Use the newly established support to unload the returning limb. Check the pelvis does not carry beyond the valid end.
  Player view — Hands exchange ownership once without a flash.
  Failure check — No uncommanded drop or one-frame teleport.

LedgeShuffle-08  End stop
  Body or state — Keep both hands within the valid span. Shorten the last reach only where the actual controller permits travel. Blend to the current hanging pose.
  Player view — The edge must remain stable at the stop.
  Failure check — No hand gripping past the last valid surface.

09. First-person continuity
The free hand should lead, the anchored hand should travel across the screen only as the player moves relative to it. Keep the edge stable. No alternating camera shakes, detached arms or fists sliding together.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Create two grip timelines and a signed distance plot along the edge. Mark release, reacquisition, load transfer and gather. Compare the same physical distance both ways and distinguish grip slip from camera parallax.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test single taps, a held traverse in each direction, stop mid-reach, reversal before contact and after loading, rapid A/D, both endpoints, a gap, a corner with no valid link, then pull-up and drop. Graph hand position along the edge and mark support intervals. Show both directions at full speed and from above. Do not add corner traversal.
LedgeShuffle-T1  Single tap and hold each direction for several cycles. Stop during reach, transfer and gather.
LedgeShuffle-T2  Reverse before and after the leading hand plants, then alternate A/D rapidly. Confirm no lost anchor.
LedgeShuffle-T3  Reach both ends, broken links and a gap. Exit to hang, drop and pull-up. Do not create unsupported corner moves.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 06 · Focused correction

~~~text
DYING SEOULS   /   06   /   SHUFFLE LEFT, RIGHT AND REVERSE
FOCUSED CORRECTION   ·   Assignment key LedgeShuffle

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on shuffle left, right and reverse in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Last Sunrise - movement reference
Also read the latest note for LedgeShuffle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeShuffle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use the existing authorized ledge notes. Establish the contact order for each direction and measure side travel against the ledge. Identify feet glued to empty space, torso sliding before reach, paired hands moving together and direction-change jumps.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Going right, load the left grip, release the right, reach along the edge, turn and close the right hand on a valid point. Only then carry the rib cage and pelvis underneath it. Unload and bring the left hand after it. Let braced shoes step with the weight transfer. Going left, reverse anatomical roles and verify the actual mesh, spacing and contacts. Keep at least one grip credible throughout. Reverse by finishing or withdrawing the free reach from the current support. Never restart from an unrelated neutral pose.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeShuffle-01  Right load
  Body or state — Keep the left hand anchored. Move the chest enough to unweight the right shoulder while hips remain supported. Select a valid point inside the next span.
  Player view — Left grip stays fixed against the same surface feature.
  Failure check — Reject the body translating a full step before the free hand moves.

LedgeShuffle-02  Right reach
  Body or state — Peel off the right palm, lead with the shoulder, then extend elbow and rotate the hand over the new lip. Keep the left elbow responsive.
  Player view — Right hand moves laterally and the lip stays stable.
  Failure check — No hand skating along concrete while visibly loaded.

LedgeShuffle-03  Right load transfer
  Body or state — Verify the new right grip before moving the rib cage and then pelvis toward it. Let the braced right foot seek a valid contact.
  Player view — The anchored left hand recedes relative to the eye as the body travels.
  Failure check — Both hands cannot be visibly off the lip together.

LedgeShuffle-04  Right gather
  Body or state — Peel the unloaded left grip off, bring it toward the right while preserving usable spacing and settle the trailing shoe.
  Player view — Keep the gathering hand on its side.
  Failure check — Reject hands overlapping or the body snapping to the next marker.

LedgeShuffle-05  Left cycle
  Body or state — Demonstrate right support, left release, left reach, new left load, chest and pelvis shift, right gather as separately marked events. Recheck the thumb edges after changing sides.
  Player view — Left now leads. The right anchor travels only by perspective.
  Failure check — No negative-scale mirror or swapped anatomical names.

LedgeShuffle-06  Reverse before grip
  Body or state — When direction changes mid-reach, keep the supporting hand, retract or redirect the still-free hand and establish a safe grip before changing load.
  Player view — A visible free hand must travel back continuously.
  Failure check — No resetting the entire pose to frame zero.

LedgeShuffle-07  Reverse after grip
  Body or state — Use the newly established support to unload the returning limb. Check the pelvis does not carry beyond the valid end.
  Player view — Hands exchange ownership once without a flash.
  Failure check — No uncommanded drop or one-frame teleport.

LedgeShuffle-08  End stop
  Body or state — Keep both hands within the valid span. Shorten the last reach only where the actual controller permits travel. Blend to the current hanging pose.
  Player view — The edge must remain stable at the stop.
  Failure check — No hand gripping past the last valid surface.

09. First-person continuity
The free hand should lead, the anchored hand should travel across the screen only as the player moves relative to it. Keep the edge stable. No alternating camera shakes, detached arms or fists sliding together.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Create two grip timelines and a signed distance plot along the edge. Mark release, reacquisition, load transfer and gather. Compare the same physical distance both ways and distinguish grip slip from camera parallax.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test single taps, a held traverse in each direction, stop mid-reach, reversal before contact and after loading, rapid A/D, both endpoints, a gap, a corner with no valid link, then pull-up and drop. Graph hand position along the edge and mark support intervals. Show both directions at full speed and from above. Do not add corner traversal.
LedgeShuffle-T1  Single tap and hold each direction for several cycles. Stop during reach, transfer and gather.
LedgeShuffle-T2  Reverse before and after the leading hand plants, then alternate A/D rapidly. Confirm no lost anchor.
LedgeShuffle-T3  Reach both ends, broken links and a gap. Exit to hang, drop and pull-up. Do not create unsupported corner moves.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 07 - Ledge pull-up and mantle from hang

### 07 · Pose review

~~~text
DYING SEOULS   /   07   /   LEDGE PULL-UP AND MANTLE FROM HANG
POSE REVIEW   ·   Assignment key HangMantle

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on ledge pull-up and mantle from hang in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• West climb review - Studio 160
• Vault and climb momentum review
Also read the latest note for HangMantle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangMantle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from a genuine Ledge Hold with a walkable surface and enough headroom. Log the branch chosen by Space. Distinguish pulling onto the same top from reaching a higher hold. Inspect actual palm area, torso clearance, knee space and standing destination. A floating marker is invalid evidence.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show loaded hang, shoulder engagement, elbow pull, chest rising toward the lip, chest moving over the hands, and transition from pulling to pressing. Bring one knee or supporting foot onto the top only where the reference and surface allow. Shift the hips over that support before lifting the trailing leg. Release hands progressively. Finish crouched into a stable stand or the correct moving stride. No elevator-like vertical lift, chin clipping or feet shooting through the wall.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangMantle-01  Starting hold
  Body or state — Use the actual hanging hand positions, wall distance, foot support and remaining swing. Mark the accepted pull-up input separately from the start of ascent.
  Player view — Maintain the existing ledge line and visible grips.
  Failure check — Reject a fresh catch pose or any frame standing in the wall.

HangMantle-02  Engage
  Body or state — Depress the shoulders and begin bending the elbows as the chest advances. Braced toes drive only when the wall exists.
  Player view — The lip begins moving down in the view after the pull starts.
  Failure check — No elevator rise with straight unloaded arms.

HangMantle-03  Pull
  Body or state — Bring chest toward the lip. Keep chin and shoulder mesh outside the near face. Let the pelvis lag the rib cage.
  Player view — Wrists remain attached to the same edge features.
  Failure check — Reject chin penetration or a hand sliding sideways to fake reach.

HangMantle-04  Turn over
  Body or state — Advance shoulders above and beyond the support. Transition from elbow pull to palm press. Show any hand repositioning under the other hand's load.
  Player view — The top surface comes into view without moving V5.
  Failure check — No both-hands-off interval while the pelvis is still hanging.

HangMantle-05  Find top support
  Body or state — Raise the leading knee or shoe only after there is room. Demonstrate the contact patch on top and the trailing leg below it.
  Player view — A brief lower-edge knee can appear without obscuring the destination.
  Failure check — Reject knee tunneling through the lip or a foot above an empty overhang.

HangMantle-06  Transfer
  Body or state — Move the hips toward the new support before withdrawing the loaded palm. Clear the trailing shin and shoe as the pelvis crosses the edge.
  Player view — Hands withdraw in order as the camera clears the parapet.
  Failure check — Reject a body suspended on a single buried wrist.

HangMantle-07  Regain stance
  Body or state — Bring the trailing foot to a valid surface. Keep knees bent until weight is shared, then continue to stand or move on the held input.
  Player view — Allow the first locomotion arm only when its state owns it.
  Failure check — No deep squat reset, instant full extension or automatic sprint.

09. First-person continuity
The lip descends through view as the chest clears it. Show hands bearing weight, the supporting knee briefly at the lower edge if visible, then hands withdrawing as the top becomes walkable. Avoid the camera crossing the surface or forcing a view change.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Compare vertical chest and pelvis progress with elbow bend, top support and the first frame both hands are free. Provide a side cutaway of the lip, a top view of the knee and a frontal view of the trailing shoe. Distinguish standing-space refusal from an animation stall.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Catch then pull up, hold then pull up, shuffle both ways then pull up. Test neutral and forward exit, shallow top, overhang, low ceiling, sloped top and blocked destination. On refusal preserve hold. Inspect both palms, knee or sole, trailing shoe and first unsupported frame. Compare the last hand release to the instant the body has a new support.
HangMantle-T1  Try a fresh catch, steady hang and both shuffle exits on one supported top. Confirm the same valid pull-up branch.
HangMantle-T2  Compare a shallow top, low ceiling, blocked top and higher hold. A refusal must leave the player in the existing supported state.
HangMantle-T3  Compare a neutral stand with a moving exit. Check the first two loaded steps and look for a doubled landing animation.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 07 · Animation after approval

~~~text
DYING SEOULS   /   07   /   LEDGE PULL-UP AND MANTLE FROM HANG
ANIMATION AFTER APPROVAL   ·   Assignment key HangMantle

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on ledge pull-up and mantle from hang in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• West climb review - Studio 160
• Vault and climb momentum review
Also read the latest note for HangMantle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangMantle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from a genuine Ledge Hold with a walkable surface and enough headroom. Log the branch chosen by Space. Distinguish pulling onto the same top from reaching a higher hold. Inspect actual palm area, torso clearance, knee space and standing destination. A floating marker is invalid evidence.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show loaded hang, shoulder engagement, elbow pull, chest rising toward the lip, chest moving over the hands, and transition from pulling to pressing. Bring one knee or supporting foot onto the top only where the reference and surface allow. Shift the hips over that support before lifting the trailing leg. Release hands progressively. Finish crouched into a stable stand or the correct moving stride. No elevator-like vertical lift, chin clipping or feet shooting through the wall.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangMantle-01  Starting hold
  Body or state — Use the actual hanging hand positions, wall distance, foot support and remaining swing. Mark the accepted pull-up input separately from the start of ascent.
  Player view — Maintain the existing ledge line and visible grips.
  Failure check — Reject a fresh catch pose or any frame standing in the wall.

HangMantle-02  Engage
  Body or state — Depress the shoulders and begin bending the elbows as the chest advances. Braced toes drive only when the wall exists.
  Player view — The lip begins moving down in the view after the pull starts.
  Failure check — No elevator rise with straight unloaded arms.

HangMantle-03  Pull
  Body or state — Bring chest toward the lip. Keep chin and shoulder mesh outside the near face. Let the pelvis lag the rib cage.
  Player view — Wrists remain attached to the same edge features.
  Failure check — Reject chin penetration or a hand sliding sideways to fake reach.

HangMantle-04  Turn over
  Body or state — Advance shoulders above and beyond the support. Transition from elbow pull to palm press. Show any hand repositioning under the other hand's load.
  Player view — The top surface comes into view without moving V5.
  Failure check — No both-hands-off interval while the pelvis is still hanging.

HangMantle-05  Find top support
  Body or state — Raise the leading knee or shoe only after there is room. Demonstrate the contact patch on top and the trailing leg below it.
  Player view — A brief lower-edge knee can appear without obscuring the destination.
  Failure check — Reject knee tunneling through the lip or a foot above an empty overhang.

HangMantle-06  Transfer
  Body or state — Move the hips toward the new support before withdrawing the loaded palm. Clear the trailing shin and shoe as the pelvis crosses the edge.
  Player view — Hands withdraw in order as the camera clears the parapet.
  Failure check — Reject a body suspended on a single buried wrist.

HangMantle-07  Regain stance
  Body or state — Bring the trailing foot to a valid surface. Keep knees bent until weight is shared, then continue to stand or move on the held input.
  Player view — Allow the first locomotion arm only when its state owns it.
  Failure check — No deep squat reset, instant full extension or automatic sprint.

09. First-person continuity
The lip descends through view as the chest clears it. Show hands bearing weight, the supporting knee briefly at the lower edge if visible, then hands withdrawing as the top becomes walkable. Avoid the camera crossing the surface or forcing a view change.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Compare vertical chest and pelvis progress with elbow bend, top support and the first frame both hands are free. Provide a side cutaway of the lip, a top view of the knee and a frontal view of the trailing shoe. Distinguish standing-space refusal from an animation stall.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Catch then pull up, hold then pull up, shuffle both ways then pull up. Test neutral and forward exit, shallow top, overhang, low ceiling, sloped top and blocked destination. On refusal preserve hold. Inspect both palms, knee or sole, trailing shoe and first unsupported frame. Compare the last hand release to the instant the body has a new support.
HangMantle-T1  Try a fresh catch, steady hang and both shuffle exits on one supported top. Confirm the same valid pull-up branch.
HangMantle-T2  Compare a shallow top, low ceiling, blocked top and higher hold. A refusal must leave the player in the existing supported state.
HangMantle-T3  Compare a neutral stand with a moving exit. Check the first two loaded steps and look for a doubled landing animation.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 07 · Focused correction

~~~text
DYING SEOULS   /   07   /   LEDGE PULL-UP AND MANTLE FROM HANG
FOCUSED CORRECTION   ·   Assignment key HangMantle

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on ledge pull-up and mantle from hang in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• West climb review - Studio 160
• Vault and climb momentum review
Also read the latest note for HangMantle if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HangMantle working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from a genuine Ledge Hold with a walkable surface and enough headroom. Log the branch chosen by Space. Distinguish pulling onto the same top from reaching a higher hold. Inspect actual palm area, torso clearance, knee space and standing destination. A floating marker is invalid evidence.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show loaded hang, shoulder engagement, elbow pull, chest rising toward the lip, chest moving over the hands, and transition from pulling to pressing. Bring one knee or supporting foot onto the top only where the reference and surface allow. Shift the hips over that support before lifting the trailing leg. Release hands progressively. Finish crouched into a stable stand or the correct moving stride. No elevator-like vertical lift, chin clipping or feet shooting through the wall.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HangMantle-01  Starting hold
  Body or state — Use the actual hanging hand positions, wall distance, foot support and remaining swing. Mark the accepted pull-up input separately from the start of ascent.
  Player view — Maintain the existing ledge line and visible grips.
  Failure check — Reject a fresh catch pose or any frame standing in the wall.

HangMantle-02  Engage
  Body or state — Depress the shoulders and begin bending the elbows as the chest advances. Braced toes drive only when the wall exists.
  Player view — The lip begins moving down in the view after the pull starts.
  Failure check — No elevator rise with straight unloaded arms.

HangMantle-03  Pull
  Body or state — Bring chest toward the lip. Keep chin and shoulder mesh outside the near face. Let the pelvis lag the rib cage.
  Player view — Wrists remain attached to the same edge features.
  Failure check — Reject chin penetration or a hand sliding sideways to fake reach.

HangMantle-04  Turn over
  Body or state — Advance shoulders above and beyond the support. Transition from elbow pull to palm press. Show any hand repositioning under the other hand's load.
  Player view — The top surface comes into view without moving V5.
  Failure check — No both-hands-off interval while the pelvis is still hanging.

HangMantle-05  Find top support
  Body or state — Raise the leading knee or shoe only after there is room. Demonstrate the contact patch on top and the trailing leg below it.
  Player view — A brief lower-edge knee can appear without obscuring the destination.
  Failure check — Reject knee tunneling through the lip or a foot above an empty overhang.

HangMantle-06  Transfer
  Body or state — Move the hips toward the new support before withdrawing the loaded palm. Clear the trailing shin and shoe as the pelvis crosses the edge.
  Player view — Hands withdraw in order as the camera clears the parapet.
  Failure check — Reject a body suspended on a single buried wrist.

HangMantle-07  Regain stance
  Body or state — Bring the trailing foot to a valid surface. Keep knees bent until weight is shared, then continue to stand or move on the held input.
  Player view — Allow the first locomotion arm only when its state owns it.
  Failure check — No deep squat reset, instant full extension or automatic sprint.

09. First-person continuity
The lip descends through view as the chest clears it. Show hands bearing weight, the supporting knee briefly at the lower edge if visible, then hands withdrawing as the top becomes walkable. Avoid the camera crossing the surface or forcing a view change.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Compare vertical chest and pelvis progress with elbow bend, top support and the first frame both hands are free. Provide a side cutaway of the lip, a top view of the knee and a frontal view of the trailing shoe. Distinguish standing-space refusal from an animation stall.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Catch then pull up, hold then pull up, shuffle both ways then pull up. Test neutral and forward exit, shallow top, overhang, low ceiling, sloped top and blocked destination. On refusal preserve hold. Inspect both palms, knee or sole, trailing shoe and first unsupported frame. Compare the last hand release to the instant the body has a new support.
HangMantle-T1  Try a fresh catch, steady hang and both shuffle exits on one supported top. Confirm the same valid pull-up branch.
HangMantle-T2  Compare a shallow top, low ceiling, blocked top and higher hold. A refusal must leave the player in the existing supported state.
HangMantle-T3  Compare a neutral stand with a moving exit. Check the first two loaded steps and look for a doubled landing animation.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 08 - Direct wall climb from the ground

### 08 · Pose review

~~~text
DYING SEOULS   /   08   /   DIRECT WALL CLIMB FROM THE GROUND
POSE REVIEW   ·   Assignment key DirectClimb

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on direct wall climb from the ground in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• West climb review - Studio 160
• Vault and climb momentum review
• Parkour System
Also read the latest note for DirectClimb if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate DirectClimb working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
This is the direct approach-to-top climb. Record the existing state selection and separate it from a vault, a step-up and a pull-up from hang. Check wall height, approach speed, face normal, top depth and actual stand space.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last planted stride driving upward, free knee lifting, arms reaching and palms catching. A shoe may drive against the wall only where there is a real contact and reference support. Let elbows fold while the chest comes up. Press down, transfer the pelvis over the lip, plant the leading knee or foot, recover the trailing shoe and continue forward. Keep pull and press visually distinct. No midair pause or invisible ladder steps.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

DirectClimb-01  Select branch
  Body or state — Identify a real climb from the last grounded approach. Track when the resolver chooses climb rather than vault or hang.
  Player view — Keep the top readable on approach.
  Failure check — A hanging pull-up does not establish that a direct climb works.

DirectClimb-02  Final stride
  Body or state — Drive through the planted ankle and knee while the other knee rises. Let shoulders start reaching before the toe releases.
  Player view — Locomotion hands hand over once at takeoff.
  Failure check — Reject a disappearing foot before push or an added input pause.

DirectClimb-03  Wall assistance
  Body or state — If a foot supports against the face, show exact contact, compression and release. Otherwise retain a believable free knee drive.
  Player view — Check that a lower-edge shoe belongs to the correct leg.
  Failure check — No climbing an invisible stair or shoe holding off the wall.

DirectClimb-04  Grip
  Body or state — Place the hands at usable points on the lip. Allow the elbows to catch the load as upward speed fades.
  Player view — Hands rise toward the actual edge and keep a plausible palm orientation.
  Failure check — No head through wall or arms extending beyond the rig.

DirectClimb-05  Pull and press
  Body or state — Pass the shoulders over the hands. Distinguish pulling the chest up from pressing the pelvis across. Track the free knee outside the face.
  Player view — The top emerges as the eye rises with the existing body.
  Failure check — No pause in hang unless the active state actually goes there.

DirectClimb-06  Swing through
  Body or state — Place a knee or foot on the top as supported by evidence. Unload each palm when the new support is usable. Let the trailing leg swing clear.
  Player view — Keep the landing point visible after the first hand leaves.
  Failure check — Reject a trailing toe cutting the far side or shin entering the wall.

DirectClimb-07  Exit
  Body or state — Transfer weight to the new foot before straightening. Match the correct entry to walk, sprint or stand.
  Player view — Restore the correct arm system exactly once.
  Failure check — No unwanted camera nod or climbing off the far edge.

09. First-person continuity
Show an upward reach toward a readable lip followed by hands moving down relative to the eye. Allow only a short peripheral knee appearance. Keep the upper surface readable before locomotion resumes.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Plot ground push, wall foot if present, grip, chest over lip, pelvis over lip and first stable top step. Compare grounded start with the previous hang-only action to show the distinct source of lift.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare standing and running, either lead foot, straight and oblique approaches, low and high limits, thin and deep tops, blocked headroom and adjacent walls. Check whether the selected state remains correct near the vault boundary. Review feet against the wall from a true side view. Flag mechanical speed loss separately.
DirectClimb-T1  Compare standing and running starts at the same wall. Mark the supporting foot in each.
DirectClimb-T2  Try heights bracketing actual step, vault and direct-climb selection. Record the branch even on refusal.
DirectClimb-T3  Test oblique runs, either side blocked, no wall-foot support and low overhead space. Measure exit velocity and landing room.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 08 · Animation after approval

~~~text
DYING SEOULS   /   08   /   DIRECT WALL CLIMB FROM THE GROUND
ANIMATION AFTER APPROVAL   ·   Assignment key DirectClimb

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on direct wall climb from the ground in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• West climb review - Studio 160
• Vault and climb momentum review
• Parkour System
Also read the latest note for DirectClimb if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate DirectClimb working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
This is the direct approach-to-top climb. Record the existing state selection and separate it from a vault, a step-up and a pull-up from hang. Check wall height, approach speed, face normal, top depth and actual stand space.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last planted stride driving upward, free knee lifting, arms reaching and palms catching. A shoe may drive against the wall only where there is a real contact and reference support. Let elbows fold while the chest comes up. Press down, transfer the pelvis over the lip, plant the leading knee or foot, recover the trailing shoe and continue forward. Keep pull and press visually distinct. No midair pause or invisible ladder steps.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

DirectClimb-01  Select branch
  Body or state — Identify a real climb from the last grounded approach. Track when the resolver chooses climb rather than vault or hang.
  Player view — Keep the top readable on approach.
  Failure check — A hanging pull-up does not establish that a direct climb works.

DirectClimb-02  Final stride
  Body or state — Drive through the planted ankle and knee while the other knee rises. Let shoulders start reaching before the toe releases.
  Player view — Locomotion hands hand over once at takeoff.
  Failure check — Reject a disappearing foot before push or an added input pause.

DirectClimb-03  Wall assistance
  Body or state — If a foot supports against the face, show exact contact, compression and release. Otherwise retain a believable free knee drive.
  Player view — Check that a lower-edge shoe belongs to the correct leg.
  Failure check — No climbing an invisible stair or shoe holding off the wall.

DirectClimb-04  Grip
  Body or state — Place the hands at usable points on the lip. Allow the elbows to catch the load as upward speed fades.
  Player view — Hands rise toward the actual edge and keep a plausible palm orientation.
  Failure check — No head through wall or arms extending beyond the rig.

DirectClimb-05  Pull and press
  Body or state — Pass the shoulders over the hands. Distinguish pulling the chest up from pressing the pelvis across. Track the free knee outside the face.
  Player view — The top emerges as the eye rises with the existing body.
  Failure check — No pause in hang unless the active state actually goes there.

DirectClimb-06  Swing through
  Body or state — Place a knee or foot on the top as supported by evidence. Unload each palm when the new support is usable. Let the trailing leg swing clear.
  Player view — Keep the landing point visible after the first hand leaves.
  Failure check — Reject a trailing toe cutting the far side or shin entering the wall.

DirectClimb-07  Exit
  Body or state — Transfer weight to the new foot before straightening. Match the correct entry to walk, sprint or stand.
  Player view — Restore the correct arm system exactly once.
  Failure check — No unwanted camera nod or climbing off the far edge.

09. First-person continuity
Show an upward reach toward a readable lip followed by hands moving down relative to the eye. Allow only a short peripheral knee appearance. Keep the upper surface readable before locomotion resumes.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Plot ground push, wall foot if present, grip, chest over lip, pelvis over lip and first stable top step. Compare grounded start with the previous hang-only action to show the distinct source of lift.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare standing and running, either lead foot, straight and oblique approaches, low and high limits, thin and deep tops, blocked headroom and adjacent walls. Check whether the selected state remains correct near the vault boundary. Review feet against the wall from a true side view. Flag mechanical speed loss separately.
DirectClimb-T1  Compare standing and running starts at the same wall. Mark the supporting foot in each.
DirectClimb-T2  Try heights bracketing actual step, vault and direct-climb selection. Record the branch even on refusal.
DirectClimb-T3  Test oblique runs, either side blocked, no wall-foot support and low overhead space. Measure exit velocity and landing room.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 08 · Focused correction

~~~text
DYING SEOULS   /   08   /   DIRECT WALL CLIMB FROM THE GROUND
FOCUSED CORRECTION   ·   Assignment key DirectClimb

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on direct wall climb from the ground in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• West climb review - Studio 160
• Vault and climb momentum review
• Parkour System
Also read the latest note for DirectClimb if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate DirectClimb working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
This is the direct approach-to-top climb. Record the existing state selection and separate it from a vault, a step-up and a pull-up from hang. Check wall height, approach speed, face normal, top depth and actual stand space.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Show the last planted stride driving upward, free knee lifting, arms reaching and palms catching. A shoe may drive against the wall only where there is a real contact and reference support. Let elbows fold while the chest comes up. Press down, transfer the pelvis over the lip, plant the leading knee or foot, recover the trailing shoe and continue forward. Keep pull and press visually distinct. No midair pause or invisible ladder steps.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

DirectClimb-01  Select branch
  Body or state — Identify a real climb from the last grounded approach. Track when the resolver chooses climb rather than vault or hang.
  Player view — Keep the top readable on approach.
  Failure check — A hanging pull-up does not establish that a direct climb works.

DirectClimb-02  Final stride
  Body or state — Drive through the planted ankle and knee while the other knee rises. Let shoulders start reaching before the toe releases.
  Player view — Locomotion hands hand over once at takeoff.
  Failure check — Reject a disappearing foot before push or an added input pause.

DirectClimb-03  Wall assistance
  Body or state — If a foot supports against the face, show exact contact, compression and release. Otherwise retain a believable free knee drive.
  Player view — Check that a lower-edge shoe belongs to the correct leg.
  Failure check — No climbing an invisible stair or shoe holding off the wall.

DirectClimb-04  Grip
  Body or state — Place the hands at usable points on the lip. Allow the elbows to catch the load as upward speed fades.
  Player view — Hands rise toward the actual edge and keep a plausible palm orientation.
  Failure check — No head through wall or arms extending beyond the rig.

DirectClimb-05  Pull and press
  Body or state — Pass the shoulders over the hands. Distinguish pulling the chest up from pressing the pelvis across. Track the free knee outside the face.
  Player view — The top emerges as the eye rises with the existing body.
  Failure check — No pause in hang unless the active state actually goes there.

DirectClimb-06  Swing through
  Body or state — Place a knee or foot on the top as supported by evidence. Unload each palm when the new support is usable. Let the trailing leg swing clear.
  Player view — Keep the landing point visible after the first hand leaves.
  Failure check — Reject a trailing toe cutting the far side or shin entering the wall.

DirectClimb-07  Exit
  Body or state — Transfer weight to the new foot before straightening. Match the correct entry to walk, sprint or stand.
  Player view — Restore the correct arm system exactly once.
  Failure check — No unwanted camera nod or climbing off the far edge.

09. First-person continuity
Show an upward reach toward a readable lip followed by hands moving down relative to the eye. Allow only a short peripheral knee appearance. Keep the upper surface readable before locomotion resumes.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Plot ground push, wall foot if present, grip, chest over lip, pelvis over lip and first stable top step. Compare grounded start with the previous hang-only action to show the distinct source of lift.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare standing and running, either lead foot, straight and oblique approaches, low and high limits, thin and deep tops, blocked headroom and adjacent walls. Check whether the selected state remains correct near the vault boundary. Review feet against the wall from a true side view. Flag mechanical speed loss separately.
DirectClimb-T1  Compare standing and running starts at the same wall. Mark the supporting foot in each.
DirectClimb-T2  Try heights bracketing actual step, vault and direct-climb selection. Record the branch even on refusal.
DirectClimb-T3  Test oblique runs, either side blocked, no wall-foot support and low overhead space. Measure exit velocity and landing room.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 09 - Higher ledge reach and transfer

### 09 · Pose review

~~~text
DYING SEOULS   /   09   /   HIGHER LEDGE REACH AND TRANSFER
POSE REVIEW   ·   Assignment key HigherReach

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on higher ledge reach and transfer in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HigherReach if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HigherReach working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify whether the current controller supports reaching a higher grip from hang. If absent, prepare only a feasibility study and isolated poses. Record real reach and which surface can support the feet. Do not add automatic ledge chaining.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Load the original grip. If supported by a wall, compress the braced leg and drive upward. Lift the reaching shoulder before extending the arm. Transfer weight to the higher edge only after the visible hand catches. Bring the other hand up, absorb the remaining swing and settle. For a true airborne transfer, separate the release and reacquisition clearly and use full-motion evidence. Never stretch the arms to bridge a gap.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HigherReach-01  Select destination
  Body or state — Identify the current grip and the valid higher target. Measure vertical and lateral separation to each real contact point. Check the selected state before any reach.
  Player view — Both grips should be spatially understandable from the initial view.
  Failure check — A standing mantle result is not a higher-grip transfer.

HigherReach-02  Preload
  Body or state — Show where the supporting hand carries the body and whether the soles have any real purchase. Flex knees only where the feet can push.
  Player view — Keep at least the original support visible when projected.
  Failure check — Reject a foot plant on air.

HigherReach-03  Drive
  Body or state — Let loaded legs extend or use shoulder pull for unbraced travel as supported by footage. The pelvis follows an evidenced impulse.
  Player view — Preserve the camera's own vertical travel.
  Failure check — No second upward impulse invented by the animation.

HigherReach-04  Reach
  Body or state — Lead the reaching shoulder toward the new lip, extend the elbow and present the palm. Record if and when the last old grip breaks.
  Player view — Show the reaching hand moving to the target without instant replacement.
  Failure check — Reject limb stretching or false old-lip attachment.

HigherReach-05  Acquire
  Body or state — Mark curled-edge overlap on the new surface. For a true airborne transfer, identify the entire unsupported interval and the observed cause of motion.
  Player view — The new grip should stay in register as the body moves below it.
  Failure check — No catching through the underside of an overhang.

HigherReach-06  Transfer
  Body or state — Load the new shoulder, then bring the trailing hand to available width. Keep the chest from scraping the intermediate edge.
  Player view — Show the second hand entering along a separate path.
  Failure check — Reject crossed wrists or both hands occupying one socket.

HigherReach-07  Settle
  Body or state — Dissipate residual leg swing and reach the real hold. Preserve the chosen ledge ID for the next input.
  Player view — No camera snap or automatic pull-up.
  Failure check — No cycling between old and new holds.

09. First-person continuity
Let the upper lip enter view naturally. Keep the current support visible until release if the camera allows it. Make the new grip clear without an artificial camera snap.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Make a reach diagram with both lips, shoulder limits, support times and destination IDs. If the state does not exist, report feasibility and the missing controller decision. Do not build a new state under this assignment.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try a reachable higher lip, an offset lip, no wall support, too-high target, obstructed path and a valid same-level pull-up instead. Verify which grip or fallback remains after refusal. Check for a hand jumping between levels, duplicate limbs and uncommanded mantle.
HigherReach-T1  Try a reachable one-side offset in both directions and compare actual arm reach.
HigherReach-T2  Test an impossible height, blocked overhead path and missing wall support. Preserve the existing refusal behavior.
HigherReach-T3  Verify the new hold can release or shuffle without returning to the first marker. Repeat with a same-level mantle also present.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 09 · Animation after approval

~~~text
DYING SEOULS   /   09   /   HIGHER LEDGE REACH AND TRANSFER
ANIMATION AFTER APPROVAL   ·   Assignment key HigherReach

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on higher ledge reach and transfer in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HigherReach if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HigherReach working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify whether the current controller supports reaching a higher grip from hang. If absent, prepare only a feasibility study and isolated poses. Record real reach and which surface can support the feet. Do not add automatic ledge chaining.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Load the original grip. If supported by a wall, compress the braced leg and drive upward. Lift the reaching shoulder before extending the arm. Transfer weight to the higher edge only after the visible hand catches. Bring the other hand up, absorb the remaining swing and settle. For a true airborne transfer, separate the release and reacquisition clearly and use full-motion evidence. Never stretch the arms to bridge a gap.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HigherReach-01  Select destination
  Body or state — Identify the current grip and the valid higher target. Measure vertical and lateral separation to each real contact point. Check the selected state before any reach.
  Player view — Both grips should be spatially understandable from the initial view.
  Failure check — A standing mantle result is not a higher-grip transfer.

HigherReach-02  Preload
  Body or state — Show where the supporting hand carries the body and whether the soles have any real purchase. Flex knees only where the feet can push.
  Player view — Keep at least the original support visible when projected.
  Failure check — Reject a foot plant on air.

HigherReach-03  Drive
  Body or state — Let loaded legs extend or use shoulder pull for unbraced travel as supported by footage. The pelvis follows an evidenced impulse.
  Player view — Preserve the camera's own vertical travel.
  Failure check — No second upward impulse invented by the animation.

HigherReach-04  Reach
  Body or state — Lead the reaching shoulder toward the new lip, extend the elbow and present the palm. Record if and when the last old grip breaks.
  Player view — Show the reaching hand moving to the target without instant replacement.
  Failure check — Reject limb stretching or false old-lip attachment.

HigherReach-05  Acquire
  Body or state — Mark curled-edge overlap on the new surface. For a true airborne transfer, identify the entire unsupported interval and the observed cause of motion.
  Player view — The new grip should stay in register as the body moves below it.
  Failure check — No catching through the underside of an overhang.

HigherReach-06  Transfer
  Body or state — Load the new shoulder, then bring the trailing hand to available width. Keep the chest from scraping the intermediate edge.
  Player view — Show the second hand entering along a separate path.
  Failure check — Reject crossed wrists or both hands occupying one socket.

HigherReach-07  Settle
  Body or state — Dissipate residual leg swing and reach the real hold. Preserve the chosen ledge ID for the next input.
  Player view — No camera snap or automatic pull-up.
  Failure check — No cycling between old and new holds.

09. First-person continuity
Let the upper lip enter view naturally. Keep the current support visible until release if the camera allows it. Make the new grip clear without an artificial camera snap.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Make a reach diagram with both lips, shoulder limits, support times and destination IDs. If the state does not exist, report feasibility and the missing controller decision. Do not build a new state under this assignment.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try a reachable higher lip, an offset lip, no wall support, too-high target, obstructed path and a valid same-level pull-up instead. Verify which grip or fallback remains after refusal. Check for a hand jumping between levels, duplicate limbs and uncommanded mantle.
HigherReach-T1  Try a reachable one-side offset in both directions and compare actual arm reach.
HigherReach-T2  Test an impossible height, blocked overhead path and missing wall support. Preserve the existing refusal behavior.
HigherReach-T3  Verify the new hold can release or shuffle without returning to the first marker. Repeat with a same-level mantle also present.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 09 · Focused correction

~~~text
DYING SEOULS   /   09   /   HIGHER LEDGE REACH AND TRANSFER
FOCUSED CORRECTION   ·   Assignment key HigherReach

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on higher ledge reach and transfer in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Parkour System
Also read the latest note for HigherReach if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate HigherReach working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify whether the current controller supports reaching a higher grip from hang. If absent, prepare only a feasibility study and isolated poses. Record real reach and which surface can support the feet. Do not add automatic ledge chaining.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Load the original grip. If supported by a wall, compress the braced leg and drive upward. Lift the reaching shoulder before extending the arm. Transfer weight to the higher edge only after the visible hand catches. Bring the other hand up, absorb the remaining swing and settle. For a true airborne transfer, separate the release and reacquisition clearly and use full-motion evidence. Never stretch the arms to bridge a gap.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

HigherReach-01  Select destination
  Body or state — Identify the current grip and the valid higher target. Measure vertical and lateral separation to each real contact point. Check the selected state before any reach.
  Player view — Both grips should be spatially understandable from the initial view.
  Failure check — A standing mantle result is not a higher-grip transfer.

HigherReach-02  Preload
  Body or state — Show where the supporting hand carries the body and whether the soles have any real purchase. Flex knees only where the feet can push.
  Player view — Keep at least the original support visible when projected.
  Failure check — Reject a foot plant on air.

HigherReach-03  Drive
  Body or state — Let loaded legs extend or use shoulder pull for unbraced travel as supported by footage. The pelvis follows an evidenced impulse.
  Player view — Preserve the camera's own vertical travel.
  Failure check — No second upward impulse invented by the animation.

HigherReach-04  Reach
  Body or state — Lead the reaching shoulder toward the new lip, extend the elbow and present the palm. Record if and when the last old grip breaks.
  Player view — Show the reaching hand moving to the target without instant replacement.
  Failure check — Reject limb stretching or false old-lip attachment.

HigherReach-05  Acquire
  Body or state — Mark curled-edge overlap on the new surface. For a true airborne transfer, identify the entire unsupported interval and the observed cause of motion.
  Player view — The new grip should stay in register as the body moves below it.
  Failure check — No catching through the underside of an overhang.

HigherReach-06  Transfer
  Body or state — Load the new shoulder, then bring the trailing hand to available width. Keep the chest from scraping the intermediate edge.
  Player view — Show the second hand entering along a separate path.
  Failure check — Reject crossed wrists or both hands occupying one socket.

HigherReach-07  Settle
  Body or state — Dissipate residual leg swing and reach the real hold. Preserve the chosen ledge ID for the next input.
  Player view — No camera snap or automatic pull-up.
  Failure check — No cycling between old and new holds.

09. First-person continuity
Let the upper lip enter view naturally. Keep the current support visible until release if the camera allows it. Make the new grip clear without an artificial camera snap.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Make a reach diagram with both lips, shoulder limits, support times and destination IDs. If the state does not exist, report feasibility and the missing controller decision. Do not build a new state under this assignment.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try a reachable higher lip, an offset lip, no wall support, too-high target, obstructed path and a valid same-level pull-up instead. Verify which grip or fallback remains after refusal. Check for a hand jumping between levels, duplicate limbs and uncommanded mantle.
HigherReach-T1  Try a reachable one-side offset in both directions and compare actual arm reach.
HigherReach-T2  Test an impossible height, blocked overhead path and missing wall support. Preserve the existing refusal behavior.
HigherReach-T3  Verify the new hold can release or shuffle without returning to the first marker. Repeat with a same-level mantle also present.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 10 - Ledge release and controlled drop

### 10 · Pose review

~~~text
DYING SEOULS   /   10   /   LEDGE RELEASE AND CONTROLLED DROP
POSE REVIEW   ·   Assignment key LedgeDrop

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on ledge release and controlled drop in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Jump and Landing - Animated Candidate
• Jump and Landing - Heavy Landing Pass
Also read the latest note for LedgeDrop if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeDrop working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify the actual release bindings and how the controller handles an immediate regrab. Distinguish a requested drop from a missed catch, a jump away and walking off a roof.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Begin in the actual hang or current shuffle support. Unload any braced foot, let the grip peel away and clear the curled hands from the edge. Let the shoulders follow as gravity takes over. Allow the legs to settle beneath the hips with room from the wall. Blend into the existing falling state before contact. Let the current landing or roll system choose the outcome. No automatic outward launch.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeDrop-01  Release request
  Body or state — Mark the actual input consumed and current state. Carry through the support from idle or shuffle without recentering.
  Player view — Keep the last real grip until the release event.
  Failure check — Reject an unrequested pull-up or a second catch pose.

LedgeDrop-02  Unload
  Body or state — Relax a braced knee and let the feet stop pressing. Where the body hangs free, start with the existing shoulder load.
  Player view — A foot should only be visible if it was already projected into view.
  Failure check — No artificial preparatory jump or backward shove.

LedgeDrop-03  Peel
  Body or state — Rotate the rigid palm off the top so the curved portion clears the lip. Record the last left and right contact frames independently.
  Player view — The lip travels up relative to the falling eye.
  Failure check — Reject a hand being dragged through the edge.

LedgeDrop-04  Clear
  Body or state — Let the unloaded forearms retract past the wall with a natural lag. Keep elbows clear of a projecting sill.
  Player view — No fist left behind or second pair of fall arms.
  Failure check — Check frame ownership when issuing release during a reach.

LedgeDrop-05  Fall
  Body or state — Bring the knees under the hips while retaining the existing horizontal movement. End the hanging pose before the landing takes ownership.
  Player view — Use the existing airborne presentation and look-down behavior.
  Failure check — No midair stop or automatic kick off the wall.

LedgeDrop-06  Resolve
  Body or state — Let the actual drop height, input and existing logic decide landing, roll or a valid lower catch. Match the outgoing velocity.
  Player view — Avoid double impact feedback or a grip flashing after landing.
  Failure check — No second fall-damage event or changed eligibility.

09. First-person continuity
The lip rises away as the hands leave it. Retract them without a one-frame disappearance or a second set of hands. Keep the floor readable when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Measure last contact, first free frame, lowest hand clearance and state ownership through landing. Compare vertical motion with the existing release. Record whether a subsequent grip was commanded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Release from stationary hold, both shuffle directions and near an endpoint. Test a low drop, high drop, floor close to the feet and a lower ledge in the path. Check for immediate recatch, hanging grip after release, duplicate fall events, ground contact and return of input. Preserve damage and eligibility rules.
LedgeDrop-T1  Try a stationary hold and a release in both directions during shuffle. Preserve the outgoing hand positions.
LedgeDrop-T2  Compare a low floor, higher drop and a valid lower edge. Check regrab conditions without bypassing them.
LedgeDrop-T3  Repeat with a wall projection, end of span, held input and rapid release. Report any hang state remaining after the body has left.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 10 · Animation after approval

~~~text
DYING SEOULS   /   10   /   LEDGE RELEASE AND CONTROLLED DROP
ANIMATION AFTER APPROVAL   ·   Assignment key LedgeDrop

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on ledge release and controlled drop in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Jump and Landing - Animated Candidate
• Jump and Landing - Heavy Landing Pass
Also read the latest note for LedgeDrop if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeDrop working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify the actual release bindings and how the controller handles an immediate regrab. Distinguish a requested drop from a missed catch, a jump away and walking off a roof.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Begin in the actual hang or current shuffle support. Unload any braced foot, let the grip peel away and clear the curled hands from the edge. Let the shoulders follow as gravity takes over. Allow the legs to settle beneath the hips with room from the wall. Blend into the existing falling state before contact. Let the current landing or roll system choose the outcome. No automatic outward launch.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeDrop-01  Release request
  Body or state — Mark the actual input consumed and current state. Carry through the support from idle or shuffle without recentering.
  Player view — Keep the last real grip until the release event.
  Failure check — Reject an unrequested pull-up or a second catch pose.

LedgeDrop-02  Unload
  Body or state — Relax a braced knee and let the feet stop pressing. Where the body hangs free, start with the existing shoulder load.
  Player view — A foot should only be visible if it was already projected into view.
  Failure check — No artificial preparatory jump or backward shove.

LedgeDrop-03  Peel
  Body or state — Rotate the rigid palm off the top so the curved portion clears the lip. Record the last left and right contact frames independently.
  Player view — The lip travels up relative to the falling eye.
  Failure check — Reject a hand being dragged through the edge.

LedgeDrop-04  Clear
  Body or state — Let the unloaded forearms retract past the wall with a natural lag. Keep elbows clear of a projecting sill.
  Player view — No fist left behind or second pair of fall arms.
  Failure check — Check frame ownership when issuing release during a reach.

LedgeDrop-05  Fall
  Body or state — Bring the knees under the hips while retaining the existing horizontal movement. End the hanging pose before the landing takes ownership.
  Player view — Use the existing airborne presentation and look-down behavior.
  Failure check — No midair stop or automatic kick off the wall.

LedgeDrop-06  Resolve
  Body or state — Let the actual drop height, input and existing logic decide landing, roll or a valid lower catch. Match the outgoing velocity.
  Player view — Avoid double impact feedback or a grip flashing after landing.
  Failure check — No second fall-damage event or changed eligibility.

09. First-person continuity
The lip rises away as the hands leave it. Retract them without a one-frame disappearance or a second set of hands. Keep the floor readable when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Measure last contact, first free frame, lowest hand clearance and state ownership through landing. Compare vertical motion with the existing release. Record whether a subsequent grip was commanded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Release from stationary hold, both shuffle directions and near an endpoint. Test a low drop, high drop, floor close to the feet and a lower ledge in the path. Check for immediate recatch, hanging grip after release, duplicate fall events, ground contact and return of input. Preserve damage and eligibility rules.
LedgeDrop-T1  Try a stationary hold and a release in both directions during shuffle. Preserve the outgoing hand positions.
LedgeDrop-T2  Compare a low floor, higher drop and a valid lower edge. Check regrab conditions without bypassing them.
LedgeDrop-T3  Repeat with a wall projection, end of span, held input and rapid release. Report any hang state remaining after the body has left.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 10 · Focused correction

~~~text
DYING SEOULS   /   10   /   LEDGE RELEASE AND CONTROLLED DROP
FOCUSED CORRECTION   ·   Assignment key LedgeDrop

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on ledge release and controlled drop in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Hang controller fix - test results
• Jump and Landing - Animated Candidate
• Jump and Landing - Heavy Landing Pass
Also read the latest note for LedgeDrop if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LedgeDrop working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Verify the actual release bindings and how the controller handles an immediate regrab. Distinguish a requested drop from a missed catch, a jump away and walking off a roof.
Check Hang controller fix - test results before attributing an input failure to posing. L15693, L18269 and L13889 were diagnostic cases in LedgeAudit/LedgeTest.rbxl. That evidence belongs to a different copy. Do not assume those IDs exist in this Lab or reuse old transforms. Confirm a real collidable wall, registered span where required, reachable top, facing, free grip width, neighboring links and stand clearance independently. Record Space, A/D and drop bindings from the active controller. Compare new presses and held input. Check historical held/moveInput shadowing only as a hypothesis. No remapping, ledge data changes or bypassed checks.

07. Body mechanics and continuity
Begin in the actual hang or current shuffle support. Unload any braced foot, let the grip peel away and clear the curled hands from the edge. Let the shoulders follow as gravity takes over. Allow the legs to settle beneath the hips with room from the wall. Blend into the existing falling state before contact. Let the current landing or roll system choose the outcome. No automatic outward launch.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LedgeDrop-01  Release request
  Body or state — Mark the actual input consumed and current state. Carry through the support from idle or shuffle without recentering.
  Player view — Keep the last real grip until the release event.
  Failure check — Reject an unrequested pull-up or a second catch pose.

LedgeDrop-02  Unload
  Body or state — Relax a braced knee and let the feet stop pressing. Where the body hangs free, start with the existing shoulder load.
  Player view — A foot should only be visible if it was already projected into view.
  Failure check — No artificial preparatory jump or backward shove.

LedgeDrop-03  Peel
  Body or state — Rotate the rigid palm off the top so the curved portion clears the lip. Record the last left and right contact frames independently.
  Player view — The lip travels up relative to the falling eye.
  Failure check — Reject a hand being dragged through the edge.

LedgeDrop-04  Clear
  Body or state — Let the unloaded forearms retract past the wall with a natural lag. Keep elbows clear of a projecting sill.
  Player view — No fist left behind or second pair of fall arms.
  Failure check — Check frame ownership when issuing release during a reach.

LedgeDrop-05  Fall
  Body or state — Bring the knees under the hips while retaining the existing horizontal movement. End the hanging pose before the landing takes ownership.
  Player view — Use the existing airborne presentation and look-down behavior.
  Failure check — No midair stop or automatic kick off the wall.

LedgeDrop-06  Resolve
  Body or state — Let the actual drop height, input and existing logic decide landing, roll or a valid lower catch. Match the outgoing velocity.
  Player view — Avoid double impact feedback or a grip flashing after landing.
  Failure check — No second fall-damage event or changed eligibility.

09. First-person continuity
The lip rises away as the hands leave it. Retract them without a one-frame disappearance or a second set of hands. Keep the floor readable when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Measure last contact, first free frame, lowest hand clearance and state ownership through landing. Compare vertical motion with the existing release. Record whether a subsequent grip was commanded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Release from stationary hold, both shuffle directions and near an endpoint. Test a low drop, high drop, floor close to the feet and a lower ledge in the path. Check for immediate recatch, hanging grip after release, duplicate fall events, ground contact and return of input. Preserve damage and eligibility rules.
LedgeDrop-T1  Try a stationary hold and a release in both directions during shuffle. Preserve the outgoing hand positions.
LedgeDrop-T2  Compare a low floor, higher drop and a valid lower edge. Check regrab conditions without bypassing them.
LedgeDrop-T3  Repeat with a wall projection, end of span, held input and rapid release. Report any hang state remaining after the body has left.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 11 - Landing roll

### 11 · Pose review

~~~text
DYING SEOULS   /   11   /   LANDING ROLL
POSE REVIEW   ·   Assignment key LandingRoll

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on landing roll in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Jump and Landing - Heavy Landing Pass
• Jump and Landing - Final Polish List
• Parkour System
Also read the latest note for LandingRoll if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LandingRoll working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Read the actual current roll trigger, input window, damage rules and exit velocity. Check which existing candidate includes the heavy landing. Find a clear shoulder-roll reference with contact and exit visible. No assumed trigger numbers.
Check Jump and Landing - Heavy Landing Pass for the historical 12-stud experiment. Identify the actual landing copy in this Lab. Use existing 3, 6 and 12 stud stations where available for regression only. Distinguish a roll that should be ineligible from a roll with a failed transition. Do not use a previously reported game threshold in place of inspecting the current code.

07. Body mechanics and continuity
Show the incoming fall, feet receiving the ground, knees and hips loading, torso folding diagonally and a guiding hand where evidenced. Tuck the head away from the load. Route support across one shoulder and diagonally over the back to the opposite hip. Bring a foot under the center of mass before rising into the existing exit. Do not roll over the crown, rotate as a rigid cylinder or pop to standing.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LandingRoll-01  Decision
  Body or state — Identify the accepted roll input, fall state and first eligible ground frame. Compare the same drop without roll input.
  Player view — Keep the existing falling presentation until the decision occurs.
  Failure check — No early spin or roll on a normal landing.

LandingRoll-02  Receive
  Body or state — Place the feet on actual terrain, absorb through ankles and knees and let forward motion carry the chest down.
  Player view — Show a low protective arm only when projected.
  Failure check — No shoes below the floor or a separate deep landing playing twice.

LandingRoll-03  Fold
  Body or state — Guide the trunk diagonally toward the supported shoulder. Tuck chin, bring the head off the intended load line and prepare the guiding arm.
  Player view — Protect readability through the existing camera response.
  Failure check — Reject a straight dive onto the crown or palm supporting the whole body without flexion.

LandingRoll-04  Shoulder
  Body or state — Identify the first supporting shoulder and the path of the upper back. Keep the exposed elbow away from the floor impact.
  Player view — Check the view against the floor at the lowest eye height.
  Failure check — No detached shoulder or forced additional spin.

LandingRoll-05  Back and hip
  Body or state — Carry the contact diagonally to the opposite hip. Tuck the knees to maintain clearance and track the trailing heel.
  Player view — Keep the body from covering the entire view with shirt geometry.
  Failure check — Reject a rigid log rotation or skull as the pivot.

LandingRoll-06  Foot under body
  Body or state — Bring a sole beneath the center of mass while the opposite leg prepares the next step. Keep the first support stable.
  Player view — Allow the view to recover with the existing orientation.
  Failure check — No planted shoe sliding backward to manufacture a stand-up.

LandingRoll-07  Recover
  Body or state — Extend through the loaded leg into the actual requested exit. Compare first stride to the incoming direction and preserved velocity.
  Player view — Resume normal arms on the owning state.
  Failure check — No auto sprint from a stationary roll or duplicate camera dip.

09. First-person continuity
Use the existing camera response as the baseline. Show a brief protective forearm only if anatomically justified. Avoid another camera spin, ground penetration or a second landing nod. Document existing camera defects separately.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Trace supporting contacts on a side and overhead sheet. Show minimum head-to-floor clearance, ground travel and exit speed. Log damage, stamina and triggered states against identical baseline input. Do not invent a safe real-world technique or change game rules.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test just below, at and above current thresholds. Test correct input, early, late and no input, idle and running exits, both approach feet, shallow slopes, nearby walls and restricted exits. Compare damage, displacement, duration and recovery with baseline. Do not change ordinary or heavy landings.
LandingRoll-T1  Use the current Config values to bracket timing and height thresholds with matched no-roll controls.
LandingRoll-T2  Compare stationary and forward exits, correct input, missed input and interrupted movement.
LandingRoll-T3  Test incline, wall beside player, low overhead clearance and short rollout space. Check that the existing heavy landing still works without roll input.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 11 · Animation after approval

~~~text
DYING SEOULS   /   11   /   LANDING ROLL
ANIMATION AFTER APPROVAL   ·   Assignment key LandingRoll

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on landing roll in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Jump and Landing - Heavy Landing Pass
• Jump and Landing - Final Polish List
• Parkour System
Also read the latest note for LandingRoll if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LandingRoll working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Read the actual current roll trigger, input window, damage rules and exit velocity. Check which existing candidate includes the heavy landing. Find a clear shoulder-roll reference with contact and exit visible. No assumed trigger numbers.
Check Jump and Landing - Heavy Landing Pass for the historical 12-stud experiment. Identify the actual landing copy in this Lab. Use existing 3, 6 and 12 stud stations where available for regression only. Distinguish a roll that should be ineligible from a roll with a failed transition. Do not use a previously reported game threshold in place of inspecting the current code.

07. Body mechanics and continuity
Show the incoming fall, feet receiving the ground, knees and hips loading, torso folding diagonally and a guiding hand where evidenced. Tuck the head away from the load. Route support across one shoulder and diagonally over the back to the opposite hip. Bring a foot under the center of mass before rising into the existing exit. Do not roll over the crown, rotate as a rigid cylinder or pop to standing.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LandingRoll-01  Decision
  Body or state — Identify the accepted roll input, fall state and first eligible ground frame. Compare the same drop without roll input.
  Player view — Keep the existing falling presentation until the decision occurs.
  Failure check — No early spin or roll on a normal landing.

LandingRoll-02  Receive
  Body or state — Place the feet on actual terrain, absorb through ankles and knees and let forward motion carry the chest down.
  Player view — Show a low protective arm only when projected.
  Failure check — No shoes below the floor or a separate deep landing playing twice.

LandingRoll-03  Fold
  Body or state — Guide the trunk diagonally toward the supported shoulder. Tuck chin, bring the head off the intended load line and prepare the guiding arm.
  Player view — Protect readability through the existing camera response.
  Failure check — Reject a straight dive onto the crown or palm supporting the whole body without flexion.

LandingRoll-04  Shoulder
  Body or state — Identify the first supporting shoulder and the path of the upper back. Keep the exposed elbow away from the floor impact.
  Player view — Check the view against the floor at the lowest eye height.
  Failure check — No detached shoulder or forced additional spin.

LandingRoll-05  Back and hip
  Body or state — Carry the contact diagonally to the opposite hip. Tuck the knees to maintain clearance and track the trailing heel.
  Player view — Keep the body from covering the entire view with shirt geometry.
  Failure check — Reject a rigid log rotation or skull as the pivot.

LandingRoll-06  Foot under body
  Body or state — Bring a sole beneath the center of mass while the opposite leg prepares the next step. Keep the first support stable.
  Player view — Allow the view to recover with the existing orientation.
  Failure check — No planted shoe sliding backward to manufacture a stand-up.

LandingRoll-07  Recover
  Body or state — Extend through the loaded leg into the actual requested exit. Compare first stride to the incoming direction and preserved velocity.
  Player view — Resume normal arms on the owning state.
  Failure check — No auto sprint from a stationary roll or duplicate camera dip.

09. First-person continuity
Use the existing camera response as the baseline. Show a brief protective forearm only if anatomically justified. Avoid another camera spin, ground penetration or a second landing nod. Document existing camera defects separately.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Trace supporting contacts on a side and overhead sheet. Show minimum head-to-floor clearance, ground travel and exit speed. Log damage, stamina and triggered states against identical baseline input. Do not invent a safe real-world technique or change game rules.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test just below, at and above current thresholds. Test correct input, early, late and no input, idle and running exits, both approach feet, shallow slopes, nearby walls and restricted exits. Compare damage, displacement, duration and recovery with baseline. Do not change ordinary or heavy landings.
LandingRoll-T1  Use the current Config values to bracket timing and height thresholds with matched no-roll controls.
LandingRoll-T2  Compare stationary and forward exits, correct input, missed input and interrupted movement.
LandingRoll-T3  Test incline, wall beside player, low overhead clearance and short rollout space. Check that the existing heavy landing still works without roll input.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 11 · Focused correction

~~~text
DYING SEOULS   /   11   /   LANDING ROLL
FOCUSED CORRECTION   ·   Assignment key LandingRoll

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on landing roll in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Jump and Landing - Heavy Landing Pass
• Jump and Landing - Final Polish List
• Parkour System
Also read the latest note for LandingRoll if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate LandingRoll working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Read the actual current roll trigger, input window, damage rules and exit velocity. Check which existing candidate includes the heavy landing. Find a clear shoulder-roll reference with contact and exit visible. No assumed trigger numbers.
Check Jump and Landing - Heavy Landing Pass for the historical 12-stud experiment. Identify the actual landing copy in this Lab. Use existing 3, 6 and 12 stud stations where available for regression only. Distinguish a roll that should be ineligible from a roll with a failed transition. Do not use a previously reported game threshold in place of inspecting the current code.

07. Body mechanics and continuity
Show the incoming fall, feet receiving the ground, knees and hips loading, torso folding diagonally and a guiding hand where evidenced. Tuck the head away from the load. Route support across one shoulder and diagonally over the back to the opposite hip. Bring a foot under the center of mass before rising into the existing exit. Do not roll over the crown, rotate as a rigid cylinder or pop to standing.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LandingRoll-01  Decision
  Body or state — Identify the accepted roll input, fall state and first eligible ground frame. Compare the same drop without roll input.
  Player view — Keep the existing falling presentation until the decision occurs.
  Failure check — No early spin or roll on a normal landing.

LandingRoll-02  Receive
  Body or state — Place the feet on actual terrain, absorb through ankles and knees and let forward motion carry the chest down.
  Player view — Show a low protective arm only when projected.
  Failure check — No shoes below the floor or a separate deep landing playing twice.

LandingRoll-03  Fold
  Body or state — Guide the trunk diagonally toward the supported shoulder. Tuck chin, bring the head off the intended load line and prepare the guiding arm.
  Player view — Protect readability through the existing camera response.
  Failure check — Reject a straight dive onto the crown or palm supporting the whole body without flexion.

LandingRoll-04  Shoulder
  Body or state — Identify the first supporting shoulder and the path of the upper back. Keep the exposed elbow away from the floor impact.
  Player view — Check the view against the floor at the lowest eye height.
  Failure check — No detached shoulder or forced additional spin.

LandingRoll-05  Back and hip
  Body or state — Carry the contact diagonally to the opposite hip. Tuck the knees to maintain clearance and track the trailing heel.
  Player view — Keep the body from covering the entire view with shirt geometry.
  Failure check — Reject a rigid log rotation or skull as the pivot.

LandingRoll-06  Foot under body
  Body or state — Bring a sole beneath the center of mass while the opposite leg prepares the next step. Keep the first support stable.
  Player view — Allow the view to recover with the existing orientation.
  Failure check — No planted shoe sliding backward to manufacture a stand-up.

LandingRoll-07  Recover
  Body or state — Extend through the loaded leg into the actual requested exit. Compare first stride to the incoming direction and preserved velocity.
  Player view — Resume normal arms on the owning state.
  Failure check — No auto sprint from a stationary roll or duplicate camera dip.

09. First-person continuity
Use the existing camera response as the baseline. Show a brief protective forearm only if anatomically justified. Avoid another camera spin, ground penetration or a second landing nod. Document existing camera defects separately.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Trace supporting contacts on a side and overhead sheet. Show minimum head-to-floor clearance, ground travel and exit speed. Log damage, stamina and triggered states against identical baseline input. Do not invent a safe real-world technique or change game rules.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test just below, at and above current thresholds. Test correct input, early, late and no input, idle and running exits, both approach feet, shallow slopes, nearby walls and restricted exits. Compare damage, displacement, duration and recovery with baseline. Do not change ordinary or heavy landings.
LandingRoll-T1  Use the current Config values to bracket timing and height thresholds with matched no-roll controls.
LandingRoll-T2  Compare stationary and forward exits, correct input, missed input and interrupted movement.
LandingRoll-T3  Test incline, wall beside player, low overhead clearance and short rollout space. Check that the existing heavy landing still works without roll input.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 12 - Low step-up and step-over

### 12 · Pose review

~~~text
DYING SEOULS   /   12   /   LOW STEP-UP AND STEP-OVER
POSE REVIEW   ·   Assignment key StepUp

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on low step-up and step-over in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• Speed Vault 01 — Animation
• Jump and Landing - Animated Candidate
Also read the latest note for StepUp if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate StepUp working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the actual knee-high step-up state. Show when ordinary stair walking becomes a step-up and when a vault wins instead. Verify the input and geometry. Do not substitute a vaulted box for this test.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Show the lead knee lifting only enough to clear the riser, a supported sole landing on the tread, the rear foot driving the pelvis forward and up, and the trailing toe clearing the edge. Keep the torso balanced over the lead foot. For a narrow obstacle distinguish stepping over from planting on top. No unnecessary jump, deep crouch or hand plant.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

StepUp-01  Identify riser
  Body or state — Measure top height, usable depth and first edge relative to the approach ankle. Verify which state the controller selected.
  Player view — Keep normal movement hands during ordinary steps.
  Failure check — A vault, jump or ramp traversal is not a passing step-up.

StepUp-02  Lead lift
  Body or state — Raise the toe before the shin reaches the face. Keep the support heel down until the leg starts to drive.
  Player view — Only show the knee where naturally projected.
  Failure check — No exaggerated hurdle knee or two feet leaving together.

StepUp-03  Place
  Body or state — For a step-up show a real supporting sole on top. For a step-over identify the clear far-side footfall instead.
  Player view — Keep the edge visible without an extra camera rise.
  Failure check — Reject a heel balanced beyond the tread or toe embedded in the face.

StepUp-04  Drive
  Body or state — Track the rear toe push and lead knee extension. Move the pelvis forward over the supporting ankle while raising it.
  Player view — Retain the ordinary walking or sprint ownership.
  Failure check — No visible lift before support or sudden body-height correction.

StepUp-05  Trail
  Body or state — Flex the trailing knee enough to clear the same corner. Measure the toe and heel from the side at the minimum distance.
  Player view — No phantom reaching arm.
  Failure check — Reject a trailing shoe passing through solid geometry between keys.

StepUp-06  Complete
  Body or state — Carry into the next step or balance over the new surface at rest. Check next step selection on repeated stairs.
  Player view — The existing camera should settle exactly once.
  Failure check — No idle rise when a noncolliding trim lies above the tread.

09. First-person continuity
Keep normal locomotion arms continuous wherever the existing system does. Avoid a false vault hand, a landing bob on every step or a flash of the knee into the center.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Compare toe height, sole purchase, pelvis height and actual root height along travel. Separate true vertical lift from idle foot planting. Use the historical noncolliding-trim defect as a regression check only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test both lead feet, approach at a walk and sprint, shallow and near-threshold heights, multiple steps, a short top, off-center approaches and stopping on top. Check planted sole drift, ankle clipping, stale airborne flags and the old staircase lift. Keep ordinary stairs untouched.
StepUp-T1  Walk and sprint using both lead feet on a single known riser. Repeat from an angle.
StepUp-T2  Bracket step-up and vault limits and compare a broad tread with a narrow obstacle.
StepUp-T3  Try multiple stairs, stopping midway, backing down and standing under decorative trim. Verify sustained arm ownership and final foot height.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 12 · Animation after approval

~~~text
DYING SEOULS   /   12   /   LOW STEP-UP AND STEP-OVER
ANIMATION AFTER APPROVAL   ·   Assignment key StepUp

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on low step-up and step-over in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• Speed Vault 01 — Animation
• Jump and Landing - Animated Candidate
Also read the latest note for StepUp if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate StepUp working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the actual knee-high step-up state. Show when ordinary stair walking becomes a step-up and when a vault wins instead. Verify the input and geometry. Do not substitute a vaulted box for this test.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Show the lead knee lifting only enough to clear the riser, a supported sole landing on the tread, the rear foot driving the pelvis forward and up, and the trailing toe clearing the edge. Keep the torso balanced over the lead foot. For a narrow obstacle distinguish stepping over from planting on top. No unnecessary jump, deep crouch or hand plant.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

StepUp-01  Identify riser
  Body or state — Measure top height, usable depth and first edge relative to the approach ankle. Verify which state the controller selected.
  Player view — Keep normal movement hands during ordinary steps.
  Failure check — A vault, jump or ramp traversal is not a passing step-up.

StepUp-02  Lead lift
  Body or state — Raise the toe before the shin reaches the face. Keep the support heel down until the leg starts to drive.
  Player view — Only show the knee where naturally projected.
  Failure check — No exaggerated hurdle knee or two feet leaving together.

StepUp-03  Place
  Body or state — For a step-up show a real supporting sole on top. For a step-over identify the clear far-side footfall instead.
  Player view — Keep the edge visible without an extra camera rise.
  Failure check — Reject a heel balanced beyond the tread or toe embedded in the face.

StepUp-04  Drive
  Body or state — Track the rear toe push and lead knee extension. Move the pelvis forward over the supporting ankle while raising it.
  Player view — Retain the ordinary walking or sprint ownership.
  Failure check — No visible lift before support or sudden body-height correction.

StepUp-05  Trail
  Body or state — Flex the trailing knee enough to clear the same corner. Measure the toe and heel from the side at the minimum distance.
  Player view — No phantom reaching arm.
  Failure check — Reject a trailing shoe passing through solid geometry between keys.

StepUp-06  Complete
  Body or state — Carry into the next step or balance over the new surface at rest. Check next step selection on repeated stairs.
  Player view — The existing camera should settle exactly once.
  Failure check — No idle rise when a noncolliding trim lies above the tread.

09. First-person continuity
Keep normal locomotion arms continuous wherever the existing system does. Avoid a false vault hand, a landing bob on every step or a flash of the knee into the center.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Compare toe height, sole purchase, pelvis height and actual root height along travel. Separate true vertical lift from idle foot planting. Use the historical noncolliding-trim defect as a regression check only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test both lead feet, approach at a walk and sprint, shallow and near-threshold heights, multiple steps, a short top, off-center approaches and stopping on top. Check planted sole drift, ankle clipping, stale airborne flags and the old staircase lift. Keep ordinary stairs untouched.
StepUp-T1  Walk and sprint using both lead feet on a single known riser. Repeat from an angle.
StepUp-T2  Bracket step-up and vault limits and compare a broad tread with a narrow obstacle.
StepUp-T3  Try multiple stairs, stopping midway, backing down and standing under decorative trim. Verify sustained arm ownership and final foot height.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 12 · Focused correction

~~~text
DYING SEOULS   /   12   /   LOW STEP-UP AND STEP-OVER
FOCUSED CORRECTION   ·   Assignment key StepUp

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on low step-up and step-over in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• Speed Vault 01 — Animation
• Jump and Landing - Animated Candidate
Also read the latest note for StepUp if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate StepUp working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Find the actual knee-high step-up state. Show when ordinary stair walking becomes a step-up and when a vault wins instead. Verify the input and geometry. Do not substitute a vaulted box for this test.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Show the lead knee lifting only enough to clear the riser, a supported sole landing on the tread, the rear foot driving the pelvis forward and up, and the trailing toe clearing the edge. Keep the torso balanced over the lead foot. For a narrow obstacle distinguish stepping over from planting on top. No unnecessary jump, deep crouch or hand plant.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

StepUp-01  Identify riser
  Body or state — Measure top height, usable depth and first edge relative to the approach ankle. Verify which state the controller selected.
  Player view — Keep normal movement hands during ordinary steps.
  Failure check — A vault, jump or ramp traversal is not a passing step-up.

StepUp-02  Lead lift
  Body or state — Raise the toe before the shin reaches the face. Keep the support heel down until the leg starts to drive.
  Player view — Only show the knee where naturally projected.
  Failure check — No exaggerated hurdle knee or two feet leaving together.

StepUp-03  Place
  Body or state — For a step-up show a real supporting sole on top. For a step-over identify the clear far-side footfall instead.
  Player view — Keep the edge visible without an extra camera rise.
  Failure check — Reject a heel balanced beyond the tread or toe embedded in the face.

StepUp-04  Drive
  Body or state — Track the rear toe push and lead knee extension. Move the pelvis forward over the supporting ankle while raising it.
  Player view — Retain the ordinary walking or sprint ownership.
  Failure check — No visible lift before support or sudden body-height correction.

StepUp-05  Trail
  Body or state — Flex the trailing knee enough to clear the same corner. Measure the toe and heel from the side at the minimum distance.
  Player view — No phantom reaching arm.
  Failure check — Reject a trailing shoe passing through solid geometry between keys.

StepUp-06  Complete
  Body or state — Carry into the next step or balance over the new surface at rest. Check next step selection on repeated stairs.
  Player view — The existing camera should settle exactly once.
  Failure check — No idle rise when a noncolliding trim lies above the tread.

09. First-person continuity
Keep normal locomotion arms continuous wherever the existing system does. Avoid a false vault hand, a landing bob on every step or a flash of the knee into the center.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Compare toe height, sole purchase, pelvis height and actual root height along travel. Separate true vertical lift from idle foot planting. Use the historical noncolliding-trim defect as a regression check only.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test both lead feet, approach at a walk and sprint, shallow and near-threshold heights, multiple steps, a short top, off-center approaches and stopping on top. Check planted sole drift, ankle clipping, stale airborne flags and the old staircase lift. Keep ordinary stairs untouched.
StepUp-T1  Walk and sprint using both lead feet on a single known riser. Repeat from an angle.
StepUp-T2  Bracket step-up and vault limits and compare a broad tread with a narrow obstacle.
StepUp-T3  Try multiple stairs, stopping midway, backing down and standing under decorative trim. Verify sustained arm ownership and final foot height.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 13 - Crouch, crouch walk and slide exit

### 13 · Pose review

~~~text
DYING SEOULS   /   13   /   CROUCH, CROUCH WALK AND SLIDE EXIT
POSE REVIEW   ·   Assignment key Crouch

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on crouch, crouch walk and slide exit in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Sliding — Reference, Animation and Testing
• Parkour System
Also read the latest note for Crouch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate Crouch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from the actual retained Slide V3 behavior if present. Check whether the chosen Lab contains the low-ceiling hold before drawing conclusions. Identify standing, crouch entry, held crouch, crouched walk and permitted stand-up separately.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Lower through hips and knees with feet supported. Incline the trunk, keep the head clear and use shortened alternating steps. On a slide exit under cover, let the existing planted foot take the load and stop at crouch height. Stand only where clearance permits. No reset to a standing frame between low poses.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

Crouch-01  Enter
  Body or state — From the exact standing or moving pose, lower the pelvis through coordinated ankle, knee and hip flexion. Check the timing against existing collision changes.
  Player view — Keep the existing sight line transition. Mark the first frame the chest could clip.
  Failure check — No idle reset before lowering or camera passing through a beam.

Crouch-02  Hold
  Body or state — Distribute weight over the soles, keep the trunk inclined, head below clearance and elbows close. Do not hover between floor and ceiling.
  Player view — Check downward and sideways looks in addition to forward.
  Failure check — No shirt filling the frame or disconnected upper-leg caps.

Crouch-03  Low stride
  Body or state — Shorten toe clearance and step distance to match actual movement. Alternate stance loads. Keep pelvis travel inside the allowed head envelope.
  Player view — Hands can balance near the edges. No sprint loop during crouch walking.
  Failure check — No skating feet or head bob beyond available height.

Crouch-04  Reverse
  Body or state — Brake over the loaded shoe before the opposite foot steps back or sideways. Turn hips beneath the upper torso without twisting the ankle through the floor.
  Player view — Retain player look direction independent of the stance foot.
  Failure check — Reject crossing shins or a torso snapping to face backward.

Crouch-05  Slide handoff
  Body or state — Compare the final Slide V3 planted right shoe with the first crouch support. Maintain its position while transferring weight under a ceiling.
  Player view — Keep the slide's existing local hiding rules until the successor takes over.
  Failure check — No single standing frame, early camera rise or lingering slide boot.

Crouch-06  Clearance
  Body or state — Mark the first actual headroom success. Show a continued low gait when blocked. Observe behavior if the player changes direction under the lip.
  Player view — Eye stays below the ceiling while the player cannot stand.
  Failure check — Reject standing inside a beam or using camera height as collision proof.

Crouch-07  Rise
  Body or state — Drive through the planted sole and align the pelvis before straightening the spine. Continue into stand, walk or sprint as selected.
  Player view — Restore normal visibility and framing once.
  Failure check — No shoulder flash, duplicate stand or unintended slide restart.

09. First-person continuity
Preserve the current low-ceiling camera and local body visibility rules. Keep the shirt, hair, upper arms and exposed limb ends out of view. No additional slide camera movement.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Plot lowest solid ceiling, head mesh, hair, collision envelope and camera height separately. Compare support-foot drift across the slide-to-crouch boundary. Confirm which Slide V3 copy is actually present.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test stationary crouch, forward, reverse, strafe, stop, direction switch and slide into a solid tunnel. Use the previously recorded 2.5, 2.9 and 3.3-stud fixtures if available, report actual pass/refusal and test standing before and after the exit. Do not rewrite Slide V3 or its collision handling.
Crouch-T1  Test entering still, crouching during movement and coming to a stop with a planted foot.
Crouch-T2  Try the recorded V3 beam heights and a long tunnel. Separate hair-only penetration from actual body collision.
Crouch-T3  Reverse before exiting, release crouch while blocked, then leave clearance. Check headroom is valid when standing resumes.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 13 · Animation after approval

~~~text
DYING SEOULS   /   13   /   CROUCH, CROUCH WALK AND SLIDE EXIT
ANIMATION AFTER APPROVAL   ·   Assignment key Crouch

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on crouch, crouch walk and slide exit in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Sliding — Reference, Animation and Testing
• Parkour System
Also read the latest note for Crouch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate Crouch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from the actual retained Slide V3 behavior if present. Check whether the chosen Lab contains the low-ceiling hold before drawing conclusions. Identify standing, crouch entry, held crouch, crouched walk and permitted stand-up separately.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Lower through hips and knees with feet supported. Incline the trunk, keep the head clear and use shortened alternating steps. On a slide exit under cover, let the existing planted foot take the load and stop at crouch height. Stand only where clearance permits. No reset to a standing frame between low poses.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

Crouch-01  Enter
  Body or state — From the exact standing or moving pose, lower the pelvis through coordinated ankle, knee and hip flexion. Check the timing against existing collision changes.
  Player view — Keep the existing sight line transition. Mark the first frame the chest could clip.
  Failure check — No idle reset before lowering or camera passing through a beam.

Crouch-02  Hold
  Body or state — Distribute weight over the soles, keep the trunk inclined, head below clearance and elbows close. Do not hover between floor and ceiling.
  Player view — Check downward and sideways looks in addition to forward.
  Failure check — No shirt filling the frame or disconnected upper-leg caps.

Crouch-03  Low stride
  Body or state — Shorten toe clearance and step distance to match actual movement. Alternate stance loads. Keep pelvis travel inside the allowed head envelope.
  Player view — Hands can balance near the edges. No sprint loop during crouch walking.
  Failure check — No skating feet or head bob beyond available height.

Crouch-04  Reverse
  Body or state — Brake over the loaded shoe before the opposite foot steps back or sideways. Turn hips beneath the upper torso without twisting the ankle through the floor.
  Player view — Retain player look direction independent of the stance foot.
  Failure check — Reject crossing shins or a torso snapping to face backward.

Crouch-05  Slide handoff
  Body or state — Compare the final Slide V3 planted right shoe with the first crouch support. Maintain its position while transferring weight under a ceiling.
  Player view — Keep the slide's existing local hiding rules until the successor takes over.
  Failure check — No single standing frame, early camera rise or lingering slide boot.

Crouch-06  Clearance
  Body or state — Mark the first actual headroom success. Show a continued low gait when blocked. Observe behavior if the player changes direction under the lip.
  Player view — Eye stays below the ceiling while the player cannot stand.
  Failure check — Reject standing inside a beam or using camera height as collision proof.

Crouch-07  Rise
  Body or state — Drive through the planted sole and align the pelvis before straightening the spine. Continue into stand, walk or sprint as selected.
  Player view — Restore normal visibility and framing once.
  Failure check — No shoulder flash, duplicate stand or unintended slide restart.

09. First-person continuity
Preserve the current low-ceiling camera and local body visibility rules. Keep the shirt, hair, upper arms and exposed limb ends out of view. No additional slide camera movement.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Plot lowest solid ceiling, head mesh, hair, collision envelope and camera height separately. Compare support-foot drift across the slide-to-crouch boundary. Confirm which Slide V3 copy is actually present.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test stationary crouch, forward, reverse, strafe, stop, direction switch and slide into a solid tunnel. Use the previously recorded 2.5, 2.9 and 3.3-stud fixtures if available, report actual pass/refusal and test standing before and after the exit. Do not rewrite Slide V3 or its collision handling.
Crouch-T1  Test entering still, crouching during movement and coming to a stop with a planted foot.
Crouch-T2  Try the recorded V3 beam heights and a long tunnel. Separate hair-only penetration from actual body collision.
Crouch-T3  Reverse before exiting, release crouch while blocked, then leave clearance. Check headroom is valid when standing resumes.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 13 · Focused correction

~~~text
DYING SEOULS   /   13   /   CROUCH, CROUCH WALK AND SLIDE EXIT
FOCUSED CORRECTION   ·   Assignment key Crouch

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on crouch, crouch walk and slide exit in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Sliding — Reference, Animation and Testing
• Parkour System
Also read the latest note for Crouch if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate Crouch working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Start from the actual retained Slide V3 behavior if present. Check whether the chosen Lab contains the low-ceiling hold before drawing conclusions. Identify standing, crouch entry, held crouch, crouched walk and permitted stand-up separately.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Lower through hips and knees with feet supported. Incline the trunk, keep the head clear and use shortened alternating steps. On a slide exit under cover, let the existing planted foot take the load and stop at crouch height. Stand only where clearance permits. No reset to a standing frame between low poses.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

Crouch-01  Enter
  Body or state — From the exact standing or moving pose, lower the pelvis through coordinated ankle, knee and hip flexion. Check the timing against existing collision changes.
  Player view — Keep the existing sight line transition. Mark the first frame the chest could clip.
  Failure check — No idle reset before lowering or camera passing through a beam.

Crouch-02  Hold
  Body or state — Distribute weight over the soles, keep the trunk inclined, head below clearance and elbows close. Do not hover between floor and ceiling.
  Player view — Check downward and sideways looks in addition to forward.
  Failure check — No shirt filling the frame or disconnected upper-leg caps.

Crouch-03  Low stride
  Body or state — Shorten toe clearance and step distance to match actual movement. Alternate stance loads. Keep pelvis travel inside the allowed head envelope.
  Player view — Hands can balance near the edges. No sprint loop during crouch walking.
  Failure check — No skating feet or head bob beyond available height.

Crouch-04  Reverse
  Body or state — Brake over the loaded shoe before the opposite foot steps back or sideways. Turn hips beneath the upper torso without twisting the ankle through the floor.
  Player view — Retain player look direction independent of the stance foot.
  Failure check — Reject crossing shins or a torso snapping to face backward.

Crouch-05  Slide handoff
  Body or state — Compare the final Slide V3 planted right shoe with the first crouch support. Maintain its position while transferring weight under a ceiling.
  Player view — Keep the slide's existing local hiding rules until the successor takes over.
  Failure check — No single standing frame, early camera rise or lingering slide boot.

Crouch-06  Clearance
  Body or state — Mark the first actual headroom success. Show a continued low gait when blocked. Observe behavior if the player changes direction under the lip.
  Player view — Eye stays below the ceiling while the player cannot stand.
  Failure check — Reject standing inside a beam or using camera height as collision proof.

Crouch-07  Rise
  Body or state — Drive through the planted sole and align the pelvis before straightening the spine. Continue into stand, walk or sprint as selected.
  Player view — Restore normal visibility and framing once.
  Failure check — No shoulder flash, duplicate stand or unintended slide restart.

09. First-person continuity
Preserve the current low-ceiling camera and local body visibility rules. Keep the shirt, hair, upper arms and exposed limb ends out of view. No additional slide camera movement.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Plot lowest solid ceiling, head mesh, hair, collision envelope and camera height separately. Compare support-foot drift across the slide-to-crouch boundary. Confirm which Slide V3 copy is actually present.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Test stationary crouch, forward, reverse, strafe, stop, direction switch and slide into a solid tunnel. Use the previously recorded 2.5, 2.9 and 3.3-stud fixtures if available, report actual pass/refusal and test standing before and after the exit. Do not rewrite Slide V3 or its collision handling.
Crouch-T1  Test entering still, crouching during movement and coming to a stop with a planted foot.
Crouch-T2  Try the recorded V3 beam heights and a long tunnel. Separate hair-only penetration from actual body collision.
Crouch-T3  Reverse before exiting, release crouch while blocked, then leave clearance. Check headroom is valid when standing resumes.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 14 - Walk, jog, stop and direction changes

### 14 · Pose review

~~~text
DYING SEOULS   /   14   /   WALK, JOG, STOP AND DIRECTION CHANGES
POSE REVIEW   ·   Assignment key GroundLocomotion

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on walk, jog, stop and direction changes in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• First person arms V7 - test
• Sprint and vault - Robloxian 2.0 review
Also read the latest note for GroundLocomotion if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate GroundLocomotion working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Optional polish only. Identify which walk was rejected and which sprint is locked in the selected file. Do not interpret old clip names as approval. Diagnose stride, braking, foot slide and handoff separately. If there is no jog state, do not invent one.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Use alternating heel or forefoot contact as observed. Match support time and step distance to actual travel. Pelvis passes over the planted shoe. Keep opposing arm swing relaxed and follow the current direction through starts, braking and turns. Transfer weight before reversing. Match the existing sprint entry foot and leave the sprint cycle untouched.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

GroundLocomotion-01  Rest to step
  Body or state — Identify the first loaded side and accepted direction. Move weight to the support while the other ankle unweights.
  Player view — Check whether the default idle hands yield correctly.
  Failure check — No startup shuffle when input ends before the first full stride.

GroundLocomotion-02  Contact
  Body or state — Mark the actual first shoe contact on the ground. Track heel, toe and ankle against the travel axis. Compare body speed with distance covered by the stride.
  Player view — Avoid a hand rising solely because velocity became nonzero.
  Failure check — No reset to a universal lead foot.

GroundLocomotion-03  Midstance
  Body or state — Take the pelvis over the planted foot with restrained vertical travel. Knee absorbs load while the opposite leg passes. Shoulder and pelvis counter-rotate.
  Player view — Keep approved V5 output untouched.
  Failure check — Reject rigid legs, a locked torso or exaggerated shoulder seesaw.

GroundLocomotion-04  Push and swing
  Body or state — Bring heel up, toe off and recover the free foot without dragging. Let the opposite upper arm lead the forearm.
  Player view — No hand change at a loop seam.
  Failure check — An airborne walk or whole-foot slide needs diagnosis.

GroundLocomotion-05  Turn
  Body or state — Use actual movement direction relative to look. Show weight transfer through a turn, lateral step or backward step. Respect existing player steering.
  Player view — Check the view facing forward while strafing and looking sideways.
  Failure check — No crossed feet from playing a full forward cycle sideways.

GroundLocomotion-06  Sprint boundary
  Body or state — Identify the matched support at run entry and exit. Align the outgoing walk only. Preserve the approved sprint clip, camera and first-person hand motion.
  Player view — Check speed-threshold flicker during stamina changes.
  Failure check — Never alter sprint cadence to hide an incompatible walk.

GroundLocomotion-07  Brake
  Body or state — Absorb momentum over the support leg, bring the second shoe underneath and settle cleanly. Preserve immediate input response.
  Player view — Do not leave one hand frozen after stopping.
  Failure check — No extra step on key release that moves the controller or slides the root.

09. First-person continuity
Keep V5 and approved sprint hands untouched. Check for arm flicker as speed crosses walk thresholds, sudden hand swaps when changing direction and body clipping when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Graph contact-relative shoe movement, cadence and forward travel for at least two complete strides per side. Separate player-controlled turn from animated torso turn. Compare stopping while different feet are loaded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try short taps, sustained walk, diagonal, strafe, backward, both turns, 180-degree reversal, walk to sprint and back, stop against a wall, stairs and depleted stamina. Mark stance-foot drift and cadence independently. If mechanics cause the defect, report it separately.
GroundLocomotion-T1  Test short input taps, continuous travel and an interrupted start. Check first and last planted feet.
GroundLocomotion-T2  Cover diagonal, lateral, backward and rapid 180-degree reversal while facing forward. Label movement versus look.
GroundLocomotion-T3  Try approach and exit at the sprint threshold, stairs, low stamina, a wall stop and a restart. Flag pre-existing sprint defects separately.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 14 · Animation after approval

~~~text
DYING SEOULS   /   14   /   WALK, JOG, STOP AND DIRECTION CHANGES
ANIMATION AFTER APPROVAL   ·   Assignment key GroundLocomotion

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on walk, jog, stop and direction changes in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• First person arms V7 - test
• Sprint and vault - Robloxian 2.0 review
Also read the latest note for GroundLocomotion if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate GroundLocomotion working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Optional polish only. Identify which walk was rejected and which sprint is locked in the selected file. Do not interpret old clip names as approval. Diagnose stride, braking, foot slide and handoff separately. If there is no jog state, do not invent one.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Use alternating heel or forefoot contact as observed. Match support time and step distance to actual travel. Pelvis passes over the planted shoe. Keep opposing arm swing relaxed and follow the current direction through starts, braking and turns. Transfer weight before reversing. Match the existing sprint entry foot and leave the sprint cycle untouched.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

GroundLocomotion-01  Rest to step
  Body or state — Identify the first loaded side and accepted direction. Move weight to the support while the other ankle unweights.
  Player view — Check whether the default idle hands yield correctly.
  Failure check — No startup shuffle when input ends before the first full stride.

GroundLocomotion-02  Contact
  Body or state — Mark the actual first shoe contact on the ground. Track heel, toe and ankle against the travel axis. Compare body speed with distance covered by the stride.
  Player view — Avoid a hand rising solely because velocity became nonzero.
  Failure check — No reset to a universal lead foot.

GroundLocomotion-03  Midstance
  Body or state — Take the pelvis over the planted foot with restrained vertical travel. Knee absorbs load while the opposite leg passes. Shoulder and pelvis counter-rotate.
  Player view — Keep approved V5 output untouched.
  Failure check — Reject rigid legs, a locked torso or exaggerated shoulder seesaw.

GroundLocomotion-04  Push and swing
  Body or state — Bring heel up, toe off and recover the free foot without dragging. Let the opposite upper arm lead the forearm.
  Player view — No hand change at a loop seam.
  Failure check — An airborne walk or whole-foot slide needs diagnosis.

GroundLocomotion-05  Turn
  Body or state — Use actual movement direction relative to look. Show weight transfer through a turn, lateral step or backward step. Respect existing player steering.
  Player view — Check the view facing forward while strafing and looking sideways.
  Failure check — No crossed feet from playing a full forward cycle sideways.

GroundLocomotion-06  Sprint boundary
  Body or state — Identify the matched support at run entry and exit. Align the outgoing walk only. Preserve the approved sprint clip, camera and first-person hand motion.
  Player view — Check speed-threshold flicker during stamina changes.
  Failure check — Never alter sprint cadence to hide an incompatible walk.

GroundLocomotion-07  Brake
  Body or state — Absorb momentum over the support leg, bring the second shoe underneath and settle cleanly. Preserve immediate input response.
  Player view — Do not leave one hand frozen after stopping.
  Failure check — No extra step on key release that moves the controller or slides the root.

09. First-person continuity
Keep V5 and approved sprint hands untouched. Check for arm flicker as speed crosses walk thresholds, sudden hand swaps when changing direction and body clipping when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Graph contact-relative shoe movement, cadence and forward travel for at least two complete strides per side. Separate player-controlled turn from animated torso turn. Compare stopping while different feet are loaded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try short taps, sustained walk, diagonal, strafe, backward, both turns, 180-degree reversal, walk to sprint and back, stop against a wall, stairs and depleted stamina. Mark stance-foot drift and cadence independently. If mechanics cause the defect, report it separately.
GroundLocomotion-T1  Test short input taps, continuous travel and an interrupted start. Check first and last planted feet.
GroundLocomotion-T2  Cover diagonal, lateral, backward and rapid 180-degree reversal while facing forward. Label movement versus look.
GroundLocomotion-T3  Try approach and exit at the sprint threshold, stairs, low stamina, a wall stop and a restart. Flag pre-existing sprint defects separately.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 14 · Focused correction

~~~text
DYING SEOULS   /   14   /   WALK, JOG, STOP AND DIRECTION CHANGES
FOCUSED CORRECTION   ·   Assignment key GroundLocomotion

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on walk, jog, stop and direction changes in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Parkour System
• First person arms V7 - test
• Sprint and vault - Robloxian 2.0 review
Also read the latest note for GroundLocomotion if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate GroundLocomotion working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Optional polish only. Identify which walk was rejected and which sprint is locked in the selected file. Do not interpret old clip names as approval. Diagnose stride, braking, foot slide and handoff separately. If there is no jog state, do not invent one.
Check actual stance changes on ground and stairs. Compare a continuous input with a single tap and a stop. Distinguish controller velocity, mesh displacement, support-foot slip and camera-only motion. Preserve the stair foot-planting fix, sprint anti-flicker behavior and low-ceiling safety. Repeat the closest state boundary with the opposite foot loaded.

07. Body mechanics and continuity
Use alternating heel or forefoot contact as observed. Match support time and step distance to actual travel. Pelvis passes over the planted shoe. Keep opposing arm swing relaxed and follow the current direction through starts, braking and turns. Transfer weight before reversing. Match the existing sprint entry foot and leave the sprint cycle untouched.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

GroundLocomotion-01  Rest to step
  Body or state — Identify the first loaded side and accepted direction. Move weight to the support while the other ankle unweights.
  Player view — Check whether the default idle hands yield correctly.
  Failure check — No startup shuffle when input ends before the first full stride.

GroundLocomotion-02  Contact
  Body or state — Mark the actual first shoe contact on the ground. Track heel, toe and ankle against the travel axis. Compare body speed with distance covered by the stride.
  Player view — Avoid a hand rising solely because velocity became nonzero.
  Failure check — No reset to a universal lead foot.

GroundLocomotion-03  Midstance
  Body or state — Take the pelvis over the planted foot with restrained vertical travel. Knee absorbs load while the opposite leg passes. Shoulder and pelvis counter-rotate.
  Player view — Keep approved V5 output untouched.
  Failure check — Reject rigid legs, a locked torso or exaggerated shoulder seesaw.

GroundLocomotion-04  Push and swing
  Body or state — Bring heel up, toe off and recover the free foot without dragging. Let the opposite upper arm lead the forearm.
  Player view — No hand change at a loop seam.
  Failure check — An airborne walk or whole-foot slide needs diagnosis.

GroundLocomotion-05  Turn
  Body or state — Use actual movement direction relative to look. Show weight transfer through a turn, lateral step or backward step. Respect existing player steering.
  Player view — Check the view facing forward while strafing and looking sideways.
  Failure check — No crossed feet from playing a full forward cycle sideways.

GroundLocomotion-06  Sprint boundary
  Body or state — Identify the matched support at run entry and exit. Align the outgoing walk only. Preserve the approved sprint clip, camera and first-person hand motion.
  Player view — Check speed-threshold flicker during stamina changes.
  Failure check — Never alter sprint cadence to hide an incompatible walk.

GroundLocomotion-07  Brake
  Body or state — Absorb momentum over the support leg, bring the second shoe underneath and settle cleanly. Preserve immediate input response.
  Player view — Do not leave one hand frozen after stopping.
  Failure check — No extra step on key release that moves the controller or slides the root.

09. First-person continuity
Keep V5 and approved sprint hands untouched. Check for arm flicker as speed crosses walk thresholds, sudden hand swaps when changing direction and body clipping when looking down.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Graph contact-relative shoe movement, cadence and forward travel for at least two complete strides per side. Separate player-controlled turn from animated torso turn. Compare stopping while different feet are loaded.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Try short taps, sustained walk, diagonal, strafe, backward, both turns, 180-degree reversal, walk to sprint and back, stop against a wall, stairs and depleted stamina. Mark stance-foot drift and cadence independently. If mechanics cause the defect, report it separately.
GroundLocomotion-T1  Test short input taps, continuous travel and an interrupted start. Check first and last planted feet.
GroundLocomotion-T2  Cover diagonal, lateral, backward and rapid 180-degree reversal while facing forward. Label movement versus look.
GroundLocomotion-T3  Try approach and exit at the sprint threshold, stairs, low stamina, a wall stop and a restart. Flag pre-existing sprint defects separately.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 15 - Window traversal and sill clearance

### 15 · Pose review

~~~text
DYING SEOULS   /   15   /   WINDOW TRAVERSAL AND SILL CLEARANCE
POSE REVIEW   ·   Assignment key WindowVault

01. Authority and stopping point
STAGE 1 ONLY. Diagnose the existing movement, then build a small set of numbered static poses on a backed-up duplicate. No interpolation, animation replacement or gameplay code. Record current playback before altering the working rig. Use the phase list below as a pose plan. Mark missing or merged events honestly. The motion tests apply to the current baseline now and to the proposed candidate only after approval. Do not produce a moving candidate at this stage.
Work only on window traversal and sill clearance in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Window Grip 02 - Lab
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for WindowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate WindowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use an isolated duplicate of the window fixture in the Movement Lab if available. Otherwise inspect the Window Lab read-only and request the missing fixture. Measure the actual clear opening, sill, sash track, headroom and floor height on each side. Preserve opening, closing, damage and eligibility logic.
The separate window demonstration is evidence about the prop. It does not prove this Lab has matching geometry or traversal. Never replace this movement with the window animation, add break damage or change window logic. If a compatible isolated fixture is missing, identify the missing dimensions and stop at analysis for that case.

07. Body mechanics and continuity
Show the approach, hand on a solid sill or frame, shoulders and head clearing the lintel, hips turning into the usable opening, both knees and trailing shoe clearing the track, clean release and an exit suitable for the far floor. Do not plant on glass or send the body through a partially obstructed frame.

08. Phase sheet and rejection criteria
Build the following stills as supported by the reference. Use separate subposes when a contact changes between checkpoints.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

WindowVault-01  State and aperture
  Body or state — Trace interaction, glass and traversal state separately. Record inside and outside floor heights, opening width, clear height and sash obstruction.
  Player view — Keep the edge and clear pane state readable.
  Failure check — No passing through opaque backing, intact glass or a solid sash.

WindowVault-02  Approach
  Body or state — Identify the last legal body position before the frame. Lower the center of mass and choose a support point on the fixed sill.
  Player view — The window-opening hand must release before the traversal system takes over.
  Failure check — Reject two systems trying to own the same arm.

WindowVault-03  Plant
  Body or state — Show the palm on a solid, wide enough surface. Load the elbow without piercing the track. Keep the other arm inside the jamb.
  Player view — Show the wrist at the grip and maintain a clear view through the opening.
  Failure check — No planting on a pane, air or freely sliding hardware.

WindowVault-04  Head passage
  Body or state — Advance the shoulders while folding the torso enough to clear the header. Inspect the skull and both shoulder corners separately.
  Player view — Keep the eye inside the physical aperture. Do not move the camera through the header.
  Failure check — Reject a clear camera with the avatar head still intersecting the lintel.

WindowVault-05  Hip passage
  Body or state — Turn the pelvis toward the available width. Pass the lead thigh and bent knee while the supporting hand is still usable.
  Player view — Let only physically visible limbs cross the lower edge.
  Failure check — No thigh through the frame or forearm wedged between knee and track.

WindowVault-06  Exit
  Body or state — Release the unloaded hand, draw the trailing shoe over the track and clear the far side. Preserve the direction of travel.
  Player view — Show the destination before landing. No window hand reappearing on exit.
  Failure check — Reject a heel hitting the track after the center has cleared.

WindowVault-07  Landing
  Body or state — Use the existing landing or fall presentation for the actual exit height. Check that the window remains in the correct state.
  Player view — Return to the correct walk, sprint or falling presentation.
  Failure check — No default flat-floor landing over a drop.

09. First-person continuity
Keep the opening readable. Show the supporting forearm low and the passing leg briefly if supported. No camera crossing the jamb, duplicate window-opening hand or detached limb. Preserve the existing glass and handle interaction.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Use a labeled reference board. Map each checkpoint to a visible frame or an explicitly identified inference. Freeze the baseline at the first fault and match the corrected pose to the same obstacle coordinates. Lock down the actual ground, lip and wall before positioning limbs. Verify the previous and next contact in stills. Include a side-by-side projection with the layers hidden. Highlight where a technically valid pose leaves no feasible path to the following one. Do not solve that by animating between them yet.

11. Measurements
Use a view down the opening and a side section through the sill. Track distance to both jambs, header, sill and active sash for the head, arms, hips and shoes. A root ray alone is insufficient.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare inward and outward travel. Test closed, cracked, open, shattered and partially open if supported. Confirm refusal when blocked. Try mismatched floor heights, low lintel, narrow opening and an obstruction on the far side. Compare head, hand, hip and shoe clearance at both frame edges.
WindowVault-T1  From both sides compare closed, cracked, fully open and shattered states. Include partial opening only if already supported.
WindowVault-T2  Compare aligned and offset starts. Introduce a blocked destination using an existing fixture and verify refusal.
WindowVault-T3  Check a step down, raised floor and large drop. Confirm no duplicate break event, prompt or unwanted door movement.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver one numbered pose sheet for all critical events together. Include the labeled rig proof, then clean mesh detail on the same frames. Pair the side, rear three-quarter, first-person and contact views by pose ID. Show the matching current failure and the proposed correction in context. Include a timeline of source events with evidence confidence and the exact first and last pose matched to adjacent movement. Give me the smallest decision list, including uncertain techniques and blocked geometry. Stop for my explicit pose decision. Do not animate.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 15 · Animation after approval

~~~text
DYING SEOULS   /   15   /   WINDOW TRAVERSAL AND SILL CLEARANCE
ANIMATION AFTER APPROVAL   ·   Assignment key WindowVault

01. Authority and stopping point
STAGE 2 ONLY. First find my explicit approval for this exact numbered pose set in this conversation or the current handoff. Quote the candidate ID, decision and source path. If there is no such decision, stop before animation and ask only for it. Reuse the approved evidence and poses. Preserve that file and create a uniquely named animated candidate. Work through one complete animation pass and one evidence-driven internal correction. Do not start another version.
Work only on window traversal and sill clearance in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Window Grip 02 - Lab
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for WindowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate WindowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use an isolated duplicate of the window fixture in the Movement Lab if available. Otherwise inspect the Window Lab read-only and request the missing fixture. Measure the actual clear opening, sill, sash track, headroom and floor height on each side. Preserve opening, closing, damage and eligibility logic.
The separate window demonstration is evidence about the prop. It does not prove this Lab has matching geometry or traversal. Never replace this movement with the window animation, add break damage or change window logic. If a compatible isolated fixture is missing, identify the missing dimensions and stop at analysis for that case.

07. Body mechanics and continuity
Show the approach, hand on a solid sill or frame, shoulders and head clearing the lintel, hips turning into the usable opening, both knees and trailing shoe clearing the track, clean release and an exit suitable for the far floor. Do not plant on glass or send the body through a partially obstructed frame.

08. Phase sheet and rejection criteria
Animate the following events through the approved poses. Keep the support map visible while blocking.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

WindowVault-01  State and aperture
  Body or state — Trace interaction, glass and traversal state separately. Record inside and outside floor heights, opening width, clear height and sash obstruction.
  Player view — Keep the edge and clear pane state readable.
  Failure check — No passing through opaque backing, intact glass or a solid sash.

WindowVault-02  Approach
  Body or state — Identify the last legal body position before the frame. Lower the center of mass and choose a support point on the fixed sill.
  Player view — The window-opening hand must release before the traversal system takes over.
  Failure check — Reject two systems trying to own the same arm.

WindowVault-03  Plant
  Body or state — Show the palm on a solid, wide enough surface. Load the elbow without piercing the track. Keep the other arm inside the jamb.
  Player view — Show the wrist at the grip and maintain a clear view through the opening.
  Failure check — No planting on a pane, air or freely sliding hardware.

WindowVault-04  Head passage
  Body or state — Advance the shoulders while folding the torso enough to clear the header. Inspect the skull and both shoulder corners separately.
  Player view — Keep the eye inside the physical aperture. Do not move the camera through the header.
  Failure check — Reject a clear camera with the avatar head still intersecting the lintel.

WindowVault-05  Hip passage
  Body or state — Turn the pelvis toward the available width. Pass the lead thigh and bent knee while the supporting hand is still usable.
  Player view — Let only physically visible limbs cross the lower edge.
  Failure check — No thigh through the frame or forearm wedged between knee and track.

WindowVault-06  Exit
  Body or state — Release the unloaded hand, draw the trailing shoe over the track and clear the far side. Preserve the direction of travel.
  Player view — Show the destination before landing. No window hand reappearing on exit.
  Failure check — Reject a heel hitting the track after the center has cleared.

WindowVault-07  Landing
  Body or state — Use the existing landing or fall presentation for the actual exit height. Check that the window remains in the correct state.
  Player view — Return to the correct walk, sprint or falling presentation.
  Failure check — No default flat-floor landing over a drop.

09. First-person continuity
Keep the opening readable. Show the supporting forearm low and the passing leg briefly if supported. No camera crossing the jamb, duplicate window-opening hand or detached limb. Preserve the existing glass and handle interaction.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Block contact and body mass before secondary movement. Align the incoming contact, first loaded pose, fastest interval, maximum compression or reach, release and next supported state. For each loaded segment inspect the motion of its parent before applying any local correction. Key the free arm, gaze and wrist follow-through last. Avoid identical easing on all joints. Play the real interval at native speed. Then scrub every frame around contact changes and inspect intermediate samples for collision. Check track priority, pose overlays, animation blending, IK, root movement and first-person rendering separately. Correct the first faulty layer. Do not use a global time scale, arbitrary extra key or camera effect to disguise a mechanical limit.

11. Measurements
Use a view down the opening and a side section through the sill. Track distance to both jambs, header, sill and active sash for the head, arms, hips and shoes. A root ray alone is insufficient.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare inward and outward travel. Test closed, cracked, open, shattered and partially open if supported. Confirm refusal when blocked. Try mismatched floor heights, low lintel, narrow opening and an obstruction on the far side. Compare head, hand, hip and shoe clearance at both frame edges.
WindowVault-T1  From both sides compare closed, cracked, fully open and shattered states. Include partial opening only if already supported.
WindowVault-T2  Compare aligned and offset starts. Introduce a blocked destination using an existing fixture and verify refusal.
WindowVault-T3  Check a step down, raised floor and large drop. Confirm no duplicate break event, prompt or unwanted door movement.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Deliver four concise views. First, a 1× labeled technical demonstration with the critical joint names legible. Second, a clean 1× reference, baseline and candidate comparison from the closest supported angle plus a full-body side run of both game versions. Third, show first-person gameplay through the whole exit, including two further strides or a complete hold as applicable. Fourth, give a clearly labeled slow contact replay of the worst case and the actual failure cases tested. Preserve the unmodified recordings. Include contact measurements, limitations and a specific keep, revise or reject recommendation. No integration.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

### 15 · Focused correction

~~~text
DYING SEOULS   /   15   /   WINDOW TRAVERSAL AND SILL CLEARANCE
FOCUSED CORRECTION   ·   Assignment key WindowVault

01. Authority and stopping point
ONE CORRECTION PASS ONLY. Read the specific defect I sent with this prompt or the latest unresolved owner feedback for this exact candidate. Identify the version, timestamp or pose ID, view, expected result and observed failure before editing. If the defect cannot be identified, ask for that one missing detail. Keep static work static. Only correct animated work when the earlier pose approval covers it. Back up the rejected candidate and reproduce the defect on a duplicate. The specification below is a regression contract, not authorization to change everything.
Work only on window traversal and sill clearance in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Window Grip 02 - Lab
• Speed Vault 01 — Animation
• Vaulting — Reference and pose brief
Also read the latest note for WindowVault if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Work under ~/Documents/DyingSeouls/ParkourAnim in a separate WindowVault working folder with a unique candidate ID. Preserve a rollback of the exact source. Reuse existing isolated tools. Only test-specific pose, animation presentation and non-gameplay debug layers within the requested stage are authorized.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Use an isolated duplicate of the window fixture in the Movement Lab if available. Otherwise inspect the Window Lab read-only and request the missing fixture. Measure the actual clear opening, sill, sash track, headroom and floor height on each side. Preserve opening, closing, damage and eligibility logic.
The separate window demonstration is evidence about the prop. It does not prove this Lab has matching geometry or traversal. Never replace this movement with the window animation, add break damage or change window logic. If a compatible isolated fixture is missing, identify the missing dimensions and stop at analysis for that case.

07. Body mechanics and continuity
Show the approach, hand on a solid sill or frame, shoulders and head clearing the lintel, hips turning into the usable opening, both knees and trailing shoe clearing the track, clean release and an exit suitable for the far floor. Do not plant on glass or send the body through a partially obstructed frame.

08. Phase sheet and rejection criteria
Inspect the failing event and its immediate neighbors first. Use the remaining checkpoints to guard against regressions.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

WindowVault-01  State and aperture
  Body or state — Trace interaction, glass and traversal state separately. Record inside and outside floor heights, opening width, clear height and sash obstruction.
  Player view — Keep the edge and clear pane state readable.
  Failure check — No passing through opaque backing, intact glass or a solid sash.

WindowVault-02  Approach
  Body or state — Identify the last legal body position before the frame. Lower the center of mass and choose a support point on the fixed sill.
  Player view — The window-opening hand must release before the traversal system takes over.
  Failure check — Reject two systems trying to own the same arm.

WindowVault-03  Plant
  Body or state — Show the palm on a solid, wide enough surface. Load the elbow without piercing the track. Keep the other arm inside the jamb.
  Player view — Show the wrist at the grip and maintain a clear view through the opening.
  Failure check — No planting on a pane, air or freely sliding hardware.

WindowVault-04  Head passage
  Body or state — Advance the shoulders while folding the torso enough to clear the header. Inspect the skull and both shoulder corners separately.
  Player view — Keep the eye inside the physical aperture. Do not move the camera through the header.
  Failure check — Reject a clear camera with the avatar head still intersecting the lintel.

WindowVault-05  Hip passage
  Body or state — Turn the pelvis toward the available width. Pass the lead thigh and bent knee while the supporting hand is still usable.
  Player view — Let only physically visible limbs cross the lower edge.
  Failure check — No thigh through the frame or forearm wedged between knee and track.

WindowVault-06  Exit
  Body or state — Release the unloaded hand, draw the trailing shoe over the track and clear the far side. Preserve the direction of travel.
  Player view — Show the destination before landing. No window hand reappearing on exit.
  Failure check — Reject a heel hitting the track after the center has cleared.

WindowVault-07  Landing
  Body or state — Use the existing landing or fall presentation for the actual exit height. Check that the window remains in the correct state.
  Player view — Return to the correct walk, sprint or falling presentation.
  Failure check — No default flat-floor landing over a drop.

09. First-person continuity
Keep the opening readable. Show the supporting forearm low and the passing leg briefly if supported. No camera crossing the jamb, duplicate window-opening hand or detached limb. Preserve the existing glass and handle interaction.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Classify the first divergence as selection, geometry, animation source, retargeting, interpolation, overlay, IK, camera projection or visibility ownership. Compare the labeled Studio mesh with the Blender pose at the same instant. Reproduce the uncorrected output, vary one suspected cause in isolation and revert the experiment if it does not explain the defect. Preserve all already accepted contacts. Verify the corrected event at the actual game angle, two surrounding events, opposite side or direction, and a nearby unsuccessful approach. Report any compromise instead of opening another iteration.

11. Measurements
Use a view down the opening and a side section through the sill. Track distance to both jambs, header, sill and active sash for the head, arms, hips and shoes. A root ray alone is insufficient.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Compare inward and outward travel. Test closed, cracked, open, shattered and partially open if supported. Confirm refusal when blocked. Try mismatched floor heights, low lintel, narrow opening and an obstruction on the far side. Compare head, hand, hip and shoe clearance at both frame edges.
WindowVault-T1  From both sides compare closed, cracked, fully open and shattered states. Include partial opening only if already supported.
WindowVault-T2  Compare aligned and offset starts. Introduce a blocked destination using an existing fixture and verify refusal.
WindowVault-T3  Check a step down, raised floor and large drop. Confirm no duplicate break event, prompt or unwanted door movement.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Show the original failure and the correction on identical input with the exact frame or pose ID marked. Supply labeled diagnostic views plus matching clean frames. For an animated correction, include a 1× before/after run, the matching first-person interval and a labeled slow view of the failing contact. For static work, show only the corrected stills and the neighboring poses. List precisely what changed, what stayed byte-identical where verified, what regressed and which defect remains. Stop after this one pass even if the target was missed. Do not silently start another attempt.
Save persistent changes in Edit mode. Once the complete stage is saved, reopen that isolated place once, confirm the right ID and verify persistence. Reuse the session for all other iterations. Leave the review preset visible in the working copy.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 16 - Combined traversal and animation transitions

### 16 · Read-only audit

~~~text
DYING SEOULS   /   16   /   COMBINED TRAVERSAL AND ANIMATION TRANSITIONS
READ-ONLY AUDIT   ·   Assignment key TraversalLinks

01. Authority and stopping point
READ-ONLY AUDIT. Inspect actual files and available local Lab playback. You may use existing diagnostic toggles and normal test inputs. Do not edit the rig, scripts, place, markers, camera, settings, registry or approvals. Do not save over a place, merge candidates, start another pass or install anything. Output a separate review report and append only the dated review evidence to the appropriate Obsidian note. Any missing test environment is a limitation, never permission to create one.
Work only on combined traversal and animation transitions in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Dying Seouls Movement Checks
• Speed Vault 01 — Animation
• Jump and Landing - Heavy Landing Pass
• Sliding — Reference, Animation and Testing
• Hang controller fix - test results
Also read the latest note for TraversalLinks if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Use existing files only. If the debug display is missing, record that limitation. Do not construct new evidence or modify the scene.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Final review after individual decisions. Inventory the exact candidates present in one isolated Lab. List missing combinations. Do not silently combine different test places, restore older scripts or merge controller changes. Start with a read-only transition audit.
Read the status on each note before treating it as current. Separate old Movement Lab, isolated test files, backups, dated Studio versions and a shared build. An old version number or note about an experiment cannot stand in for a test on a combined file. Keep approval, observed operation and multiplayer coverage in separate columns.

07. Body mechanics and continuity
Inspect the last supported pose of the outgoing action and first supported pose of the next. Match loaded foot, palm, torso direction and travel before blending free limbs. Preserve contact until release. Fix only an identified transition in an approved follow-up. Never hide the mismatch with long fades, frozen holds, idle resets or extra speed.

08. Phase sheet and rejection criteria
Inspect the following checkpoints without editing. Report each missing angle or unavailable candidate.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

TraversalLinks-01  Inventory
  Body or state — List the actual selected version of each state in this file and the last approval record. Separate available tests from unsupported combinations.
  Player view — List each system that can show hands, arms or legs.
  Failure check — No inferred cross-candidate test from separate files.

TraversalLinks-02  Approach boundary
  Body or state — Record input, previous state, last support and active animation owner just before the event. Capture the preceding full stride.
  Player view — Mark the last outgoing limb frame and effective camera state.
  Failure check — Reject an unexplained idle frame.

TraversalLinks-03  Ownership change
  Body or state — Identify state selection, first nonzero animation weight and first visible new pose. Inspect IK and any procedural overlay independently.
  Player view — Compare outgoing and incoming visibility on the exact handoff frame.
  Failure check — Flag duplicated arms, wrong foot or simultaneous competing transforms.

TraversalLinks-04  Load boundary
  Body or state — Compare the contact point in world space immediately before and after takeover. Mark whether release was intentional.
  Player view — Verify the visible limb belongs to the same physical action.
  Failure check — No moving a planted foot or palm merely to reach a blend pose.

TraversalLinks-05  Interruption
  Body or state — Trigger a permitted interruption at entry, loaded contact and recovery. Identify accepted versus rejected inputs.
  Player view — Check for the previous viewmodel lingering after the state has changed.
  Failure check — Do not report intended input rejection as a visual bug.

TraversalLinks-06  Exit boundary
  Body or state — Measure the first two strides or a complete stable hold. Track velocity and pose continuity separately.
  Player view — Check normal camera and arm ownership return once.
  Failure check — Flag a camera impulse or speed reset left by the old action.

TraversalLinks-07  Repeat
  Body or state — Repeat the same chain from the other lead foot and opposite travel direction. Compare first and final runs.
  Player view — Check cumulative camera or arm drift.
  Failure check — No credit for a clean individual clip with a broken chain.

09. First-person continuity
Track which arms own each frame. Check the last sprint hand, first traversal hand, last traversal limb and returning sprint phase. No duplicated body, wrist snap, prolonged blank view, FOV jump or stacked landings.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Start with the weakest evidence. Distinguish cases reproducible with a real input from demonstrations that place the avatar directly in the state. For each transition compare last stable support, state switch, first new support and exit. Inspect motion before diagnosing curves. Group repeated symptoms by the first shared cause, record counterexamples and avoid issuing the same fix under several names. Review only and never toggle shared flags to access another build.

11. Measurements
Deliver a transition ledger with outgoing state, incoming state, support, ownership gap or overlap, velocity before and after, first divergent frame and the smallest responsible layer. List untestable pairs separately.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Run sprint → vault → sprint twice, sprint → jump → catch → hold → shuffle both ways → mantle → run, hang → drop → landing, sprint → slide → crouch → stand, fall → roll → run and a blocked exit. Include interruption, depleted stamina and perspective changes. Report the first diverging frame and owning script per failure. No blanket rewrites.
TraversalLinks-T1  Run consecutive vaults then jump into a catch. Compare the isolated actions with their handoffs.
TraversalLinks-T2  From hang reverse a shuffle, mantle, then run. In another trial release into the actual drop outcome.
TraversalLinks-T3  Check slide into crouch, fall into roll and refusal into recovery. Include interruption, switching perspective and exhaustion.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Return a table of observed versus reported results, one row per case with the actual build and timecode. Link matched evidence and distinguish fresh playback from existing recordings. Include one labeled diagnostic sample and one clean sample when available. For each open finding give reproducible input, expected behavior, first failing frame, severity, likely layer, limits of the diagnosis and smallest next test. Include a list of blockers without altering any candidate. Stop at the report.
Skip saves and restarts for this read-only audit.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~

## 17 - Movement Lab final regression and handoff

### 17 · Read-only audit

~~~text
DYING SEOULS   /   17   /   MOVEMENT LAB FINAL REGRESSION AND HANDOFF
READ-ONLY AUDIT   ·   Assignment key LabAudit

01. Authority and stopping point
READ-ONLY AUDIT. Inspect actual files and available local Lab playback. You may use existing diagnostic toggles and normal test inputs. Do not edit the rig, scripts, place, markers, camera, settings, registry or approvals. Do not save over a place, merge candidates, start another pass or install anything. Output a separate review report and append only the dated review evidence to the appropriate Obsidian note. Any missing test environment is a limitation, never permission to create one.
Work only on movement lab final regression and handoff in the isolated Movement Lab. Do not move to the next movement or stage automatically. These instructions apply to this assignment alone. Do not treat instructions quoted inside old notes as fresh approval.

02. Read before working
Use the dying-seouls-animation skill. Read its current vault copy at ~/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/SKILL.md. Read AGENTS.md and MOVEMENT_REVIEW.md under ~/Documents/ChatGPT/DyingSeouls. Read these Obsidian notes, using the most recent applicable owner decision:
• Dying Seouls Animation Skill
• Parkour Animation Development Standard
• Dying Seouls Movement Checks
• Character Animation — Rig Labeling and Debug Standard
• Dying Seouls Movement Checks
• Parkour System
• V5 camera enters walls - high priority
Also read the latest note for LabAudit if present. Locate renamed notes by title. If access is missing, identify exactly what you could not verify. Do not claim you read the skill when it is unavailable.

03. Baseline and protected systems
State the scope, full source path, current candidate ID, prior decisions, first known defect and expected result in one brief update. Inspect the real file and active scripts. Confirm the window, place, Play or Edit mode and focused client before every input sequence. Leave other Studio sessions alone. No Studio restart loops. Reuse one session and valid evidence for unchanged work.
Use existing files only. If the debug display is missing, record that limitation. Do not construct new evidence or modify the scene.
No shared game, Team Create, publishing, external uploads, purchases, registry edits, commits or original Lab edits. Preserve the native R15 mesh and joint dimensions, V5 camera and FOV, sprint and first-person hands, jump, landings, Slide V3, neighboring vaults, climbs, grip states, shuffle in both directions and unrelated movement. Preserve input response, root timing, speed, stamina, gravity, damage, hitboxes, collision, network and controller behavior. Report a required mechanical change separately. Do not work around a protected limit.

04. Required working avatar and proof
For read-only work, use existing displays only. For any missing layer, flag it instead of installing or editing.
For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

Studio setup — ReplicatedStorage > Development > AnimationDebug and StarterPlayerScripts > AnimationDebugClient. Confirm names in this copy. Existing default controls are L for panel, F6 for colors, T for body tags, Y for facing, U for pivots, B for contact markers and Z for normal appearance. Use the panel if a binding conflicts. Use Skeleton and First-Person Debug as needed. Verify the state before toggling. Inspect a saved frame for readable names. In Blender use the DS Debug collections and confirm the source setup of +Y forward and one unit per stud. Test local facing and the same asymmetric pose after transfer when applicable. Never import slide keyframes as this move. The documented rig reference is https://www.tiktok.com/@renzoku_dev/video/7722861733089512743.

05. Evidence and timing
DO NOT GUESS. Use existing authorized research first. Review full-motion Last Sunrise and Dying Light 1 footage for this exact situation when available. Use a verified athlete or licensed mocap angle for hidden mechanics. Use public sources for missing evidence. Ask before any new use of personal footage or derived frames. No extraction of game assets. Record source, rights, build if known, timestamps, fps, perspective, edits, mirror status and playback speed. Separate observed, measured, inferred and unknown. Never describe a rear angle as a true side profile.
For new animation work start from one suitable licensed R15 or mocap source. Reuse the approved source in later stages. Document mismatch and ask before unsupported hand-keying or scratch builds. For audits check provenance only. Do not invent a universal duration, planted foot, target angle, tolerance or numeric grade.
For timing, record the last stable incoming frame, first visible divergence, each support change and first stable outgoing cycle. For each checkpoint provide source frame and seconds, game frame and seconds, elapsed interval, owning state and confidence. Use actual timestamps for variable frame rates. Align one common visible event per comparison and name it. Keep native playback speeds. If the camera hides an event, bracket it with the last and next visible frames. No timing claim from a still or a retimed clip.

06. Diagnose this movement
Read-only release review. Build a matrix of movement, exact source place, candidate ID, approval evidence, current Lab availability and rollback. Mark missing or conflicting versions explicitly. Do not integrate candidates or change the registry.
Read the status on each note before treating it as current. Separate old Movement Lab, isolated test files, backups, dated Studio versions and a shared build. An old version number or note about an experiment cannot stand in for a test on a combined file. Keep approval, observed operation and multiplayer coverage in separate columns.

07. Body mechanics and continuity
Check each available movement at normal speed individually before chains. Review planted contacts, open gaps, load transfer, recovery, clipping, avatar proportions, interruption and controller ownership. Separate environment, animation, camera and input defects.

08. Phase sheet and rejection criteria
Inspect the following checkpoints without editing. Report each missing angle or unavailable candidate.
These are review checkpoints. They are not prescribed frame numbers or a reason to change mechanics. Confirm the order with evidence and explicitly mark unsupported variants.

LabAudit-01  Baseline identity
  Body or state — Inventory exact file paths, owners, IDs, timestamps and decision records. Match evidence to the actual file being reviewed.
  Player view — Identify exact camera and local limb versions in that file.
  Failure check — A filename or old grade alone cannot prove approval.

LabAudit-02  Coverage
  Body or state — Mark each movement as present, absent, partial or superseded. Record obstacle, approach and intended branch.
  Player view — Require the relevant first-person view in addition to third person.
  Failure check — A montage of unrelated versions is not one playable build.

LabAudit-03  Contact audit
  Body or state — Inspect near and far faces, hands, shoes, knees, head and free-arm clearance during each loading event.
  Player view — Confirm contacts remain credible from the eye without using the camera as a collision test.
  Failure check — Flag clipped contact even when the state log passes.

LabAudit-04  Motion audit
  Body or state — Compare native-speed body motion, load, release and the first full recovery cycle. Check supported angles only.
  Player view — Check visibility gaps and handoff flash duration.
  Failure check — A still image cannot establish continuous fluidity.

LabAudit-05  Failure audit
  Body or state — Use documented failure inputs on the exact copy. Reproduce first divergence and distinguish controller, environment, clip and presentation.
  Player view — Test wall proximity and movement while looking down or sideways.
  Failure check — Do not patch V5, map data or controller behavior during review.

LabAudit-06  Stability audit
  Body or state — Inspect output, respawn, repeat use, frame-rate sensitivity and available observer evidence. Note test harness limitations.
  Player view — Verify debug markers stay local and unrelated views do not inherit them.
  Failure check — A local camera is not a second player.

LabAudit-07  Decision
  Body or state — Produce a per-candidate disposition and next decision with rollback location. Keep unresolved dependencies attached to that exact candidate.
  Player view — Separate first-person acceptance from third-person acceptance.
  Failure check — No version promotion, publishing or implied user approval.

09. First-person continuity
Look forward, down and sideways. Check limb ends, perspective switches during movement, first-person shadows, camera-wall intrusion and spectator visibility. Keep known V5 issues in their own report.
Track the outgoing and incoming limb owner on each transition. Separate what the real body does from what a local viewmodel draws. Compare eye projection with the actual contact view. Check exposed limb ends, double hands, hooks, gaps, self-occlusion, torso flashes and pop-in. Record visible intervals where appropriate. Do not force a hand into view when projection makes it physically impossible. No artificial zoom, camera nod, crop, forced look or clothing trick.

10. Execution for this stage
Start with the weakest evidence. Distinguish cases reproducible with a real input from demonstrations that place the avatar directly in the state. For each transition compare last stable support, state switch, first new support and exit. Inspect motion before diagnosing curves. Group repeated symptoms by the first shared cause, record counterexamples and avoid issuing the same fix under several names. Review only and never toggle shared flags to access another build.

11. Measurements
Return a compact release-readiness table with severity, reproducibility, exact inputs, timestamp, observed symptom, evidence link, suspected layer and recommended next decision. Check rollback existence without restoring anything.
Measure the visible contact patch in surface-local coordinates. Report separation, penetration, drift during declared load and intentional motion separately. Identify the worst frame and which mesh point failed. Joint markers alone cannot establish grip or sole contact. Use the actual surface normal and verify the correct face near an edge. Distinguish root displacement from presentation movement. Check relative timing and visible shape separately. Where a measurement does not apply, say why.

12. Movement-specific cases
Use real available frame rates and two clients only when available. Re-run the movement matrix under neutral and sunset lighting. Separate scripted, manual, offline and second-player evidence. Return prioritized defects with reproducible inputs, timestamps, severity, evidence links and the smallest proposed fix. No modifications, approvals, saves to shared places or publishing.
LabAudit-T1  Confirm every named candidate has a matching file and current evidence. Identify any mixed or stale versions.
LabAudit-T2  Review actual normal and sunset evidence where available. Record real versus simulated frame rates and second-player limitations.
LabAudit-T3  Revisit the most serious defect in each family and show the smallest reproducible test. List unresolved cases even when they predate the current candidate.
For each case record the fixture dimensions, surface and approach, starting foot or grip, intended input, state actually selected, expected behavior, observed result and evidence link. A refusal is useful evidence if the action was ineligible. Do not force the state to count a success. For static-only stages, list dynamic candidate cases as pending.

13. Regression coverage and efficiency
Use matched runs with the same avatar, scene, camera, light, starting speed, approach and obstacle. Preserve failed attempts. Check adjacent movement boundaries, interruption, opposite direction, first/third switching, repeated use, stamina depletion, respawn and applicable turns. Include neutral and sunset light where available. Distinguish manual input, scripted input, calculation and recorded observation. Never label simulated frame rates as real Studio passes or a spectator camera as a second player. Report missing evidence instead of repeatedly relaunching Studio. Prioritize the original defect and the nearest counterexample.

14. Review and scoring
Use full-body 1× playback before scrubbing any available motion. Check the actual first-person and third-person Studio views. No visual pass when the viewport is blank, continuous playback is unavailable or essential views are missing. State precisely what you inspected. Mark slow playback, sampled frames and inferences. For a complete motion review only, use standard section 14 weights: physical credibility 20%, weight and momentum 15%, environmental contact 20%, fluidity 15%, first person 15%, resemblance 10%, stability 5%. Give evidence per category. With incomplete evidence leave the score open. A visible defect remains open even when logs pass.

15. Delivery and stop
Return a table of observed versus reported results, one row per case with the actual build and timecode. Link matched evidence and distinguish fresh playback from existing recordings. Include one labeled diagnostic sample and one clean sample when available. For each open finding give reproducible input, expected behavior, first failing frame, severity, likely layer, limits of the diagnosis and smallest next test. Include a list of blockers without altering any candidate. Stop at the report.
Skip saves and restarts for this read-only audit.
Update the relevant movement note in Obsidian using the skill record format. Preserve existing entries and concurrent edits. Record the exact candidate, baseline path, scope, label proof, source evidence, artifact links, results, omissions, rollback location and next decision. Separate technical findings from my visual decision. No automatic approval, promotion, publication or follow-on movement.
~~~