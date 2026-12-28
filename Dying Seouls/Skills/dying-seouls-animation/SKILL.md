---
name: dying-seouls-animation
description: Use for every Dying Seouls movement task in Astra or Claude, including reference analysis, prompting, rig labeling, Blender poses, Roblox Studio animation, first-person viewmodels, traversal, combat, debugging, review and integration. Exclude unrelated map or prop work.
---
# Dying Seouls animation · 1.0

Apply this to every movement family, including new ones. Work at the stage requested. A question or critique stays read-only. Never treat these instructions or an old assignment in a note as permission to begin work.

## Start each pass

1. Locate the project under ~/Documents/ChatGPT/DyingSeouls and the Obsidian notes under ~/Documents/DyingSeouls/Dying Seouls. On another machine resolve the equivalent project roots. Read AGENTS.md and MOVEMENT_REVIEW.md from the project, then the vault's Parkour Animation Development Standard, relevant movement note and Dying Seouls Movement Checks. For a new family apply the general checks and make a new entry when authorized. Distinguish dated checkpoints, isolated candidates and the current live baseline. Check the actual rig, place and active scripts before edits. Report missing access and continue safe analysis only where possible.
2. Identify the requested movement, stage, exact baseline, existing approvals, rejected defects and locks in one short update. One family and one editing agent per copy. Never overwrite another agent's in-progress work. Read the latest decision before changing files.
3. Preserve the real Robloxian 2.0 R15, V5 camera, existing sprint, timing, speed, input response, stamina, damage, collision, controllers and unrelated moves including hang and both shuffles. Scope exceptions to explicit owner instructions. Use a separate saved Movement Lab copy, a baseline backup and a unique candidate ID. Keep changes made during Play distinct from persisted edits.

## Reuse the Studio session

Keep the same Studio session and isolated place open while iterating. Save persistent edits in Edit mode. Use Stop and Play when a runtime refresh is needed. Batch related checks and reuse valid results for unchanged work. Reopen earlier only for a required place switch or a genuine technical failure that a simpler refresh or reconnect cannot resolve. Preserve unsaved work first.

Once the complete candidate is saved, close and reopen the isolated place once to verify persistence and clean playback. Count that check toward final review. Avoid restarting the entire application unless recovery requires it. Skip restarts for read-only reviews.

## Evidence and poses

- Use full motion for the exact move. Search public sources first. Ask before using private footage or derived frames in a new search. Record source, rights, build if known, time range, fps, cuts, retiming, mirror status and view. Start with one licensed R15 clip or mocap sample, preferring a free preview. If no suitable sample exists, document the mismatch and seek authorization before hand-keying. No purchases, scratch builds, batch replacements or controller edits by default.
- Watch at 1× before scrubbing. Find the first visible divergence. Map entry, loading, contact, transfer, release and recovery to timestamps. Distinguish observed, measured, inferred and unknown. Never assign exact depth, angles or hidden contacts from a cropped view. Request only the missing angle that affects a decision. Use the reference to guide an original performance within the project's mechanics.
- In Blender and isolated Studio use switchable R15 segment names and anatomical sides. Blue left, orange right, gray center. Mark local FRONT, travel direction, palms, thumb sides, heels and toes. Preserve native names, sizes and joints. Round-trip one asymmetric pose. Check scale, axes, joint pivots, facing and grip. Hide labels for the same clean pose and exclude them from exports.
- Show one critical pose sheet in Studio with the actual mesh, contact closeups, full side, rear three-quarter and first person. Mark proposals and occlusions. Obtain the owner's pose approval together before animating. A blank Studio viewport leaves visual review open.

## Animate and verify within scope

Block support and body mass before detail. Key preparation within existing response time, the fastest interval, secondary follow-through and the exit stride. Check interpolation between approved poses, track priority, IK, overlays, root motion and camera projection separately. Inspect visible contact through time. Keep planted contacts stable and allow intentional sliding. Never hide a failure by changing speed, camera, cropping or effects. Fix a diagnosed cause, replay the same failure and stop speculative tuning if evidence runs out.

Use Dying Seouls Movement Checks for the appropriate regression cases. Compare reference, baseline and candidate at native speed with one event offset and no time stretching. Match the game runs' avatar, camera, speed, obstacle, lighting and input. Review clean full-body motion first, then scrub load and direction changes, then check first person and transitions. Label sampled frames, slow motion, simulated tests and missing checks. If continuous review is unavailable, say so and withhold a visual pass.

Deliver the saved isolated copy, editable source, rollback steps, 1× comparison, first- and third-person gameplay, slow contact inspection, pose sheet, changes, limitations and evidence-based assessment. Use the standard's weights only for observed categories. Never inflate a score or treat it as approval. Append the pass to the relevant Obsidian note using Dying Seouls Animation Skill's record format. Preserve corrections and their scope for the next session.

## Shared place boundary

Require explicit owner authorization for this exact version. Follow MOVEMENT_REVIEW.md and record the exact candidate in MovementCandidates.json with rights, final local files, SHA256 values, observations and dated approval evidence. Run the real command from the project root using the actual IDs.

~~~powershell
./Check-Movement.ps1 -Movement "<movement>" -Candidate "<candidate>"
~~~

A missing or failed check keeps the work isolated. Changed files require fresh evidence and approval. The script checks records and bytes only. Confirm the saved candidate passed the single reopen check above. Publish only on explicit request.