---
title: Vaulting — Reference and pose brief
tags: [dying-seouls, parkour, vaulting, research]
---
# Vaulting — Reference and pose brief

> [!important] Claude and Astra · research only
> Sliding remains the active assignment. No vault implementation, new controller, pose creation, animation, asset import, game change or approval is authorized by this note. When Mohamed explicitly starts vaulting, tackle **one running speed vault** on a low, solid barrier. First deliver the measured baseline and six critical poses for review. Leave the other techniques for separate decisions.

[[Dying Seouls Animation Skill]] · [[Dying Seouls Movement Checks]] · [[Parkour Animation Development Standard]] §5 · [[Character Animation — Rig Labeling and Debug Standard]] · [[Parkour System]]

> [!note] 2026-12-28 · stage 1 done
> Reference, diagnosis of the current vault and six still poses: [[Speed Vault 01 — Reference, Poses and Testing]]. Paused and not accepted. ChatGPT reviews it next.
> 2026-12-29: correction pass done and approved for animation development. [[Speed Vault 01 — Correction Pass]]
> 2026-12-29: animated in the test copy, waiting for Mohamed's review. [[Speed Vault 01 — Animation]]
> 2026-12-29: final correction pass, both versions compared, waiting for the decision. [[Speed Vault 02 — Final Correction Pass]] · [[Parkour Animation — Master Development Tracker]]
> 2026-12-29: walking and low-speed vault, nine still poses, waiting for Mohamed's pose decision. [[Low Vault 01 — Reference, Poses and Testing]]
> 2026-12-30: safety vault, ten still poses, waiting for Mohamed's pose decision. [[Safety Vault 02 — Reference, Poses and Testing]]

## What makes the first vault convincing

The runner takes a last real step, banks over the support side, sends both knees past the other side, releases and unfolds straight into the next stride. From behind, watch the shoulder line go from level to tilted to level. From the player's eyes, the near edge moves down and away while the route beyond opens up. A hand that appears after the wall has passed cannot explain how the player got over it.

**The first diagnostic question** is whether the player can read the instant the body takes weight on the obstacle. Check that before changing speed. An earlier Dying Seouls experiment improved exit velocity while leaving the underlying animation in place. That alone never answered the visual complaint.

## Evidence and its limits

Fresh review used timestamped samples from the original time bases, including a brighter diagnostic view of the dark developer clip. No continuous 1× visual pass was performed. Times below locate visible events, not input latency, exact contact durations or prescribed animation keys. No matching first- and third-person recording of a single attempt was established. Treat each view independently. Build IDs and original mirroring are unverified. Left and right below refer to the visible runner as recorded. Use these sources as visual references only. No extraction of game animation assets or permission to redistribute footage is implied.

### Last Sunrise · prioritize this silhouette

[WHATAGAMES game page](https://www.roblox.com/games/14716415427/Last-Sunrise) describes a developing game inspired by Dying Light. [Developer video](https://www.youtube.com/watch?v=vPgkjejWBzQ) and [parkour preview](https://www.youtube.com/watch?v=MrgFMGcgKwM) are public leads. Their builds and correspondence to the local footage are unconfirmed. The times below belong to the named local files.

**Third person.** [17-34-56 original](file:///C:/Users/digit/Videos/2026-12-17%2017-34-56.mp4) · 1080p60 · rear chase · sampled every 0.10 s. Compare both repetitions before picking a pose. [[Last Sunrise - third person reference]] also links the existing reel, whose final segment is a rear angle.

| Read this event | First pass | Repeat | What to carry into our original performance |
|---|---|---|---|
| Approach | 2.90–3.20 | 41.00–41.30 | Arms and legs still running toward the barrier. Keep the last stride alive. |
| Gather | 3.30–3.40 | 41.30–41.40 | Shoulder line starts tipping. Legs gather and leave the running split. |
| Side clearance | 3.50–3.60 | 41.50–41.60 | Left arm low at the barrier, knees to the runner's right, right arm reaching diagonally high. Backpack banks with torso. |
| Release and unwind | 3.70–3.90 | 41.70–41.90 | Free arm comes down, body moves beyond the barrier and starts to square up. |
| Run out | 4.00–4.20 | 42.00–42.20 | Opposite arm and leg exchange resume. Keep going beyond the first footfall. |

**Inference.** Both passes are consistent with a left-supported speed-style vault. The rail, avatar and grass hide parts of the palm and feet. No reliable exact palm pressure, support duration, takeoff foot or first landing foot. No basis for claiming two separate techniques from these repetitions. The repeat is valuable because it follows a slide. Verify the approach is running again before using it to judge a slide-to-vault chain.

**First person.** [[Last Sunrise parkour reference]] → Dev Blog 2, local 30 fps. Inspect 3–7 s and especially 4.23–5.13 s, sampled at about 12 Hz. The wall fills the lower view, the horizon banks, a dark pair of lower-body shapes rises into the lower center around 4.57–4.73, then clears as the next obstacle comes into view. Check the changing edge angle and forward reveal. Dark clothing, lighting and different geometry make exact finger position, limb depth and camera roll unreliable. Do not copy the bank into V5.

![[Last Sunrise - Dev Blog 2 - parkour.mp4]]

**Boundary example.** [17-30-13 original](file:///C:/Users/digit/Videos/2026-12-17%2017-30-13.mp4) · 60 fps, oblique, 26–28 s. Arms up against the high block, chest over the edge, leg onto the roof, then running on top. This is the climb/crest comparison. Exclude it from low-vault timing.

### Dying Light 1 · prioritize contact and the exit reveal

**First person.** [Existing low broken wall excerpt](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/DyingLight1_Movement_References/Vaulting/low-broken-wall.mp4) · 30 fps. [Public Techland pre-alpha demo archive](https://archive.org/details/tweakers008086), source 4:15.50–4:18.90 per [local source index](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/DyingLight1_Movement_References/SOURCES.md). Pre-alpha, no retail timing claim. Local 1.80–1.94 s the broken edge is close. Around 2.00 s the street opens up. At 2.07–2.27 s a watch and left hand sweep into the foreground, then drop out around 2.33–2.40 s. The right side carries a weapon. This demonstrates brief asymmetric limb visibility and forward reveal. It cannot establish exactly when the palm took weight or prove the legs used a speed vault. Keep our unarmed silhouette.

**External view.** [[Reference Videos]] → DL1-External-Parkour.mp4, 30 fps compilation, 17.27–18.37 s, rear silhouette labeled **trailer / 0.5×**. Arms reach the lip, upper body folds forward, hips rise over the top, then the body disappears down the far side. Cut at about 18.5 s. No clean landing foot or palm closeup. Use for the order of body shapes only. Exclude from timing comparisons and label separately from live third-person gameplay.

![[DL1-External-Parkour.mp4]]

[Techland designer interview](https://mcvuk.com/development-news/the-vaulting-dead-implementing-first-person-parkour-in-dying-light/) explains why foreground arms and occasional feet convey weight when the player cannot see the body. [Prima's DL1 guide](https://primagames.com/eguides/dying-light-eguide/controls-and-gameplay/character-development) uses “Vault” for crossing enemies. Enemy vaults, stun and combat are out of scope. The 1.17 s listed in [[DL1 Movement Numbers]] is not a verified gameplay target for this obstacle.

## Technique selection for Dying Seouls

These are proposed techniques, not a claim that both games contain every variant. First check the existing controller outcome, approach speed and direction, usable top depth and width, side clearance, headroom and safe landing. Height alone cannot select a vault. A blocked exit or occupied sweep path must never be solved by passing through geometry.

| Technique and when to consider it | Third person · visible support and motion | First person · what the player should see |
|---|---|---|
| **No-hand step-over** · shallow curb or low debris already handled by the step state | Shorten one step, lift lead toe and knee enough to cross, follow with trailing toe, keep torso aligned. No planted palm or exaggerated tuck. | Running arms continue naturally. Small rise as edge goes beneath view. No scripted hand slap or forced boot display. |
| **Running speed vault** · clear far side, narrow low barrier and enough lateral space | One palm carries a short load. Opposite hip opens, legs clear to that side without a top step, free arm balances, legs split back into running. | Sprint swing yields to a low reach on the support side. A brief knee or boot may cross the lower opposite edge. The exit stays readable while the hand trails away. |
| **Safety / step vault** · controlled approach with usable hand and opposite shoe support | Example left palm, right sole on top. Left leg threads between them. Right foot pushes off, hand releases and left foot takes the far-side step. Distinct load on the top shoe. | Supporting forearm stays near the lip while opposite knee rises. Let the edge pass under the threaded leg, then clear the hands. Avoid compulsory downward camera tilt. |
| **Two-hand side vault** · rail with room for two palms and a clear lateral route | Both hands take load. Knees fold to one side. The hand on the leg side lets go first to open the path. Other arm finishes the push. Feet separate for exit. | Two reaches can frame the edge briefly. Leg-side hand clears first. Knees travel toward that side, then down. Avoid a bilateral frozen grab. |
| **Two-hand forward tuck / cat pass** · later research for a deeper but genuinely crossable top | Reach forward with both palms, chest advances, hips rise, push away before tucked knees pass between the arm lines. Extend for far-side landing. Require exact full-motion reference first. | Near edge framed briefly by hands, then falls away. Knees may appear low in the middle after release. Do not blind the landing or leave palms locked between knees. |
| **Mantle / climb onto** · destination is on top, or no safe through-path | Shoulders rise to the lip, chest moves over, knee or foot establishes top support, weight shifts onto the surface. Preserve separate hang and pull-up paths. | Lip stays close during pull, then top surface becomes the destination. No instant forward skip across it. |

Technique cross-checks from [Swift Movement](https://swift-movement.com/post/parkour-encyclopedia-swiftanica/), [Jesse La Flair's safety vault](https://www.youtube.com/watch?v=6Fl28CLxC-w), [Team JIYO's two-hand side vault](https://teamjiyo.com/en/parkour-exercise-two-handed-vault/) and [London Parkour's landing progression](https://londonparkour.com/tutorials/vault-landing/). A two-hand side pass and a forward tuck have different hand releases and knee paths. A slower speed vault does not create a safety vault.

## Claude's first assignment when authorized · low running vault only

1. Invoke /dying-seouls-animation in Claude or $dying-seouls-animation in Codex. Read AGENTS.md, MOVEMENT_REVIEW.md, the linked standard and checks, and the latest owner decision. Confirm the current saved Movement Lab candidate after the slide handoff. Do not use a stale Lab copy or edit another agent's active place. Use one isolated duplicate, unique ID and backup. Keep Studio open between iterations.
2. Read actual active scripts, state, clip, track priority, pose overrides, IK, first-person visibility and root path. Verify which system actually writes each joint and when sprint hands yield. List available licensed R15 or mocap sources. Start from one suitable sample for the exact technique. Document any mismatch and obtain permission before hand-keying. Do not import a batch or convert footage directly into game assets.
3. Capture the untouched baseline in normal gameplay. Use the historical **3-stud-high, 1.4-stud-deep** solid barrier as a repeatable test fixture if the current controller recognizes it. Verify the state really says vault. Log current speed, actual travel time, obstacle size, approach distance, support side and exit input. [[Sprint and vault - Robloxian 2.0 review]] and [[Vault and climb momentum review]] used different isolated trials. Their 13.5 studs/s entry and differing times are historical data, never new constants. Recheck the older classifications in [[Parkour System]] against the current Lab.
4. Watch full-body 1× first, then scrub the changes of support, then inspect first person. Record the first visible divergence with time, angle, affected body part and likely cause. If continuous playback is unavailable, disclose it and leave visual judgment open. Never describe a technical test as visual approval.
5. On pose authorization, round-trip one asymmetric test pose on the actual Robloxian 2.0 R15. Blue anatomical left, orange right, gray center. Mark front, travel, palms, thumbs, heels and toes. Check native sizes, joint pivots, axes and handedness. Return clean and labeled views of the same pose. No new gloves, sleeves, hands or rig proportions.

### Six poses to review together before animation

Use left support and right clearance as a working example from the rear passes. Establish actual takeoff and landing feet from the source and current stride. Do not force an instantaneous foot switch. A separate mirrored case needs its own contact checks.

| Pose | Third-person profile and rear three-quarter | V5 first person | Reject if |
|---|---|---|---|
| V01 · last ground step | One visible sole loads, hip and knee compress, chest continues forward. Left arm breaks from sprint toward the lip. | Keep approach readable. Existing sprint hands yield only at the current transfer. | Both feet float, runner brakes in place or arms rise like a ledge grab. |
| V02 · first touch | Show palm meeting the actual top, fingers oriented along or over a usable edge. Takeoff leg extends as the opposite knee leads. | Near edge and supporting forearm converge low on the same side. | Hand intersects wall face, touches empty space or jumps into place. |
| V03 · weight on hand | Shoulder travels toward and beyond support, elbow yields without collapsing. Pelvis banks, free arm counters to the right. | Obstacle flows down through view as the player advances. | Straight locked elbow, sliding wrist, torso being towed upright or two sets of arms. |
| V04 · peak clearance | Knees pass to the right with a readable lead and trailing heel. Inspect far corner as well as near edge. | Low opposite-side leg cue only if naturally visible. Preserve the central exit. | Sole or shin strikes barrier, knees kick above torso, or top foot plants in the speed variant. |
| V05 · release | Palm unloads as hips pass, free arm comes down, shoulders begin facing forward, landing leg opens. | Hand follows the trailing lip out of view. Route already visible. | Sticky arm stretches behind, elbow pops, or hard cut back to sprint arms. |
| V06 · first far-side step | Sole takes weight, ankle and knee yield, hips continue forward and next recovery leg comes through. Show two additional strides. | Return to the matching sprint half-cycle with no double bob. | Two-foot squat, planted shoe skates, sprint snaps to default frame or uncommanded speed boost. |

V03 and V04 can overlap. Use the actual release event even if it occurs before maximum foot clearance. Never prolong contact to satisfy the sheet. Include palm and shoe closeups and mark occlusions. **Stop for Mohamed's visual decision on this sheet.** Approval of the sheet is separate from animation, integration and publication.

## Later validation once animation is authorized

- Keep V5, FOV, sprint, slide, jumps, all landings, vault duration, velocity, input timing, root movement, collision, stamina, damage, controller, ledge catch, hang, both shuffles and pull-up unchanged. Report any limitation separately. No hidden speed increase, added pause, camera kick or altered hitbox to sell weight.
- Compare wrist position with **visible palm contact**. Record palm-to-top gap and surface drift during loaded frames, minimum toe/heel/shin clearance at both edges, first foot plant slip, and whether the next stride matches. Bounding boxes alone cannot pass contact. Review the mesh between keys, including one frame before touch and after release.
- Log approach, mid-crossing, exit and +150 ms horizontal speed alongside position over time and held input. Preserve baseline response on release and walking entry. A faster exit cannot by itself improve the score. Record state, not just key presses.
- Repeat from both stride phases. Try straight and both oblique approaches, thin rail, deeper block, adjacent wall on either side, low overhead obstruction, blocked landing, edge with a drop, low stamina and repeated vaults. Check walk versus sprint, letting go mid-move, slide → run → vault and vault → run → jump. Verify a knee-high step and a high climb still choose the correct states. Do not create new transitions.
- Check both perspectives and perspective switch near support and release. Verify sprint arms, actual body, shadows and remote observer if available. Recheck unaffected moves per [[Dying Seouls Movement Checks]]. Report unavailable tests. Save in Edit mode and reopen the final isolated candidate once for persistence.
- Provide clean native-speed reference | baseline | candidate footage with identical Lab obstacle, speed, avatar, camera and lighting between game runs. Align once on first visible contact or mark a shared leading-edge crossing if contact is hidden. Keep unaligned raw clips. Label rear reference as rear, show a separate true Lab profile, then first person. Include two strides before and after. No time stretching or fake side views. Add clearly labeled contact slow motion separately.
- Use §14 weights only for observed categories. Separate technical outcomes from owner judgment. Preserve source, rollback, exact candidate ID and pending status. No shared-place changes without specific approval and the real Check-Movement.ps1 gate.

## Research record

- Editor and stage — Codex, vault research and planning. No candidate, Lab changes, new poses or implementation.
- Sources — named reference windows above, public sources and existing vault notes. Personal footage reviewed only for authorized vault sections. Source builds not verified.
- First open question — does the active Lab's visible hand actually load before the knees pass, or is the body already across? No new Lab test this pass. Answered 2026-12-28: the hand never carries him. It sinks into the top and the body rises by itself, see [[Speed Vault 01 — Reference, Poses and Testing]].
- Owner decision — research requested. Next action awaits a separate assignment after slide review.
