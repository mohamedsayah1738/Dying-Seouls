# Reference footage to playable R15 animation
[[Animation Research - 25 TikToks|25 sources and timestamps]] · [[Parkour Animation Development Standard]] · [[Sliding — Reference, Animation and Testing]]

## What to reuse

The most informative [motion example](https://www.tiktok.com/@liltan_k/video/7722378509280201997) shows an MP4 and “now try replicating this”. The reply already refers to previous corrections. A fresh chat will need those decisions supplied explicitly. The creator's full setup remains unknown.

[Claude workflow](https://www.tiktok.com/@demonic_moons_01/video/7720307112835812630) shows an ordered series of tasks being packaged for reuse. [Claude revision example](https://www.tiktok.com/@p.phon_/video/7723280250230164744) identifies a concrete visible failure and requests a specific replacement. Neither supplies a full motion transfer prompt. [Astra showcase](https://www.tiktok.com/@klumann0/video/7722920529077816597) credits a custom skill. [Paired model demo](https://www.tiktok.com/@zykuhere/video/7722193135694089479) claims no skill. The footage gives no reproducible basis for choosing a model or promising a one-shot match.

**Use the following original prompts with either Astra or Claude.** Give one agent ownership of the editable copy. If both participate, give the second a read-only review. These prompts are proposed project instructions. They have not been tested on a new candidate.

## 1 · Paste into a fresh chat with one authorized reference

> Work on [movement] in [isolated Movement Lab copy]. Use [reference file or public URL] from [in] to [out] and compare against [current build]. Read AGENTS.md, MOVEMENT_REVIEW.md, the parkour standard and this movement’s note. Summarize only the approved decisions, rejected defects and protected settings relevant to this move. List any missing files, unavailable tools or required skills. Ask before using my personal recordings for a new search.
>
> Start with analysis only. Identify the reference angle, playback speed, source frame rate if known, cuts, camera moves and any mirrored footage. Identify the build if possible. Mark every observation as visible, inferred or unknown. Never invent a joint angle, contact, timing or hidden limb position. A first-person crop alone cannot establish the whole body's pose. If a key contact is hidden, name the specific view needed.
>
> Find the first frame where the current movement differs meaningfully. Describe what the viewer sees and explain which body part carries weight before, during and after that event. Give me a short event table using the template below. Separate body movement, camera movement and effects. Stop for review if a missing view would change the pose choice.

| Event | Source time / frame | Current time / frame | View | Visible support / release | Hips and chest | First-person silhouette | Unknowns |
| --- | --- | --- | --- | --- | --- | --- | --- |
| First load | | | | | | | |
| Maximum load | | | | | | | |
| Release and recovery | | | | | | | |

## 2 · After the scope and pose work are authorized

> Use the existing Robloxian 2.0 R15 rig. Begin with one licensed R15 clip or mocap sample and record its source and permitted use. If unsuitable, explain the mismatch before proposing hand-keying. No purchases, new controllers, scratch builds or batch replacements without permission.
>
> In Blender and Studio use the project's anatomical left/right labels, local FRONT and UP markers and a separate travel arrow. Keep actual joint names unchanged. Verify a single asymmetric pose in both tools. Compare the thumb direction, knee bend, shoulder height and planted sole. Resolve any axis or scale mismatch before animating. Remove debug labels for clean gameplay.
>
> Keep V5, FOV, sprint, jump, landings, hang, both shuffles, stamina, input response, collision, travel speed and duration unchanged except the explicitly assigned animation. Show the entry, load, release and recovery in Studio on the actual mesh. Show a full-body side view, rear three-quarter view and first person. Wait for pose approval before interpolation.
>
> After approval, place keys at the observed events. Show where the pelvis changes direction and when shoulders and free limbs follow. Preserve support while the body moves. Verify mesh contact through the intervening frames. Do not introduce a preparation delay or change playback speed to conceal a pose error. Save editable keys, a rollback copy and a short change log.

## 3 · Current slide example

> Review the twelve proposed poses in the isolated Movement Lab. Check the proposed right hip and right hand support, extended left leg and folded right leg against the authorized reference. Mark any hidden contact as unverified. Inspect the first touch, deepest travel and release from floor level. Report actual palm and heel clearance, penetration and whether each contact should slide or stay planted. A moving slide may have intentional floor travel. Look for the old sustained sitting freeze and any overlay overriding the pose. Report the cause before changing shared code.
>
> In first person check whether the left hand and both legs remain readable with the center clear. Confirm the last sprint frame and the first recovered stride. If Studio renders white, mark the visual review blocked. Blender previews alone cannot settle that question.

## 4 · Short repair prompt

> At [timestamp] in [view], [visible body part] does [specific defect]. The reference shows [observable difference]. Preserve [approved features]. Check the frame before, during and after. Diagnose whether the cause is mesh orientation, interpolation, a competing track or camera projection. Change only the proven cause in the isolated copy. Return the same three frames and an unretimed 1× comparison. Stop after this pass if the defect remains and state what is unresolved.

## 5 · Independent review and handoff

> Compare source, baseline and candidate at normal speed with audio-independent visual sync at the first load. Align by start offset only. Keep source timing intact and report later drift. Use identical avatar, camera, obstacle and speed for the two game runs. Watch the whole body first, then scrub contact and direction changes, then check first person. For a ledge catch, verify visible palms meet the edge and fingers close over it before the hang settles. For a shuffle, verify one hand supports the body while the other reaches. Record any rig limitation honestly.
>
> Report what was actually watched, what was sampled, what passed technically and what still looks wrong. If continuous review is unavailable, say so. Include a clean gameplay take and a labeled diagnostic view. Keep tests separate from owner approval. No main-game integration without an explicit decision for this exact candidate and a passing Check-Movement.ps1 for its movement and candidate ID. No publishing.

**Save after each reviewed pass** — Source and time range · rig and skill versions · approved pose · failed event · change and reason · protected settings · evidence paths · unresolved checks · owner decision. Carry this short entry into the next chat.