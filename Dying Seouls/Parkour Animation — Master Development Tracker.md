---
title: Parkour Animation — Master Development Tracker
tags: [dying-seouls, parkour, animation, tracker]
---
# Parkour Animation — Master Development Tracker

> [!important] Read this first in every new session
> Rules: [[Parkour Animation — Master Execution Directive]] · Prompts: [[Dying Seouls — Claude movement prompts]] · Skill: [[Dying Seouls Animation Skill]] · Checks: [[Dying Seouls Movement Checks]] · [[Parkour Animation Development Standard]] · Labeled avatar: [[Character Animation — Rig Labeling and Debug Standard]]

> [!note] Now · 2026-12-30
> **02 Safety vault**, ten still poses, safetyvault02-poses1, wait for Mohamed's pose decision: [[Safety Vault 02 — Reference, Poses and Testing]]. Nothing is animated.
> **01 Walking and low-speed vault** has its final corrections, lowvault01-final1, and waits for the final visual review by ChatGPT and Mohamed: [[Low Vault 01 — Reference, Poses and Testing]]. Only in the isolated copy.
> **Speed Vault 02** also still waits. ChatGPT reviews it first. Mohamed, 2026-12-29: "we're not going to confirm this yet because I need to have ChatGPT review the work". Not approved, not rejected.

Statuses: Not started · Researching · Static poses in progress · Awaiting pose approval · Animating · Testing · Awaiting animation approval · Correction required · Approved candidate · Deferred · Blocked · Ready for integration review

## Done or selected before this list

| Movement | Stage | Candidate | Status | Visual approval | Remaining defects | Next action |
|---|---|---|---|---|---|---|
| First-person camera | Finished | fpcam-v5-roll025 | Approved candidate | Approved by Mohamed, 2026-12-21. Saved in Team Create | Camera can enter walls, see [[V5 camera enters walls - high priority]] | Protected |
| Sprint and first-person arms | Finished for now | V7 arms | Awaiting animation approval | No approval of the exact version in the notes. The directive calls the sprint arms approved | See [[First person arms V7 - test]] | Mohamed confirms which version is approved. Protected |
| Jumps and lighter landings | Finished for now | Jump03 | Approved candidate | "Satisfied for this stage", 2026-12-24. Not an integration OK | [[Jump and Landing - Final Polish List]] | Protected |
| 12 stud heavy landing | Finished for now | heavyLanding | Approved candidate | Preferred candidate, Mohamed, 2026-12-24 | [[Jump and Landing - Final Polish List]] | Protected |
| Slide | Animated, final correction done | Slide03 V3 | Awaiting animation approval | Poses approved 2026-12-28. No approval of the animation in the notes | In [[Sliding — Reference, Animation and Testing]] | Mohamed decides. Protected |
| Speed vault, first version | Animated | speedvault01 | Awaiting animation approval | Poses 8.5 of 10, animation about 8.1 of 10, not accepted as final | [[Speed Vault 01 — Animation]] | Kept as version A and rollback |
| **Speed vault, final correction** | Final correction pass done | **speedvault02** | **Awaiting animation approval** | None yet | Less lean than Last Sunrise, left hand into a close wall, needs floor behind. [[Speed Vault 02 — Final Correction Pass]] | **ChatGPT reviews the videos, then Mohamed decides** |

## Development order

| Movement | Stage | Candidate | Status | Visual approval | Remaining defects | Next action |
|---|---|---|---|---|---|---|
| **01 Walking and low-speed vault** | Final correction pass done, both feet | **lowvault01-final1** | **Awaiting animation approval** (final visual review) | None yet. The base animation was accepted for this pass, 2026-12-30 | Pressed closer than 1.4 studs he still goes up to 0.09 into the front for a few frames, a wall right beside the lane gets a hand. [[Low Vault 01 — Reference, Poses and Testing]] | **ChatGPT and Mohamed review the videos, then Mohamed decides** |
| **02 Safety vault** | Stage 1, ten still poses, both hands | **safetyvault02-poses1** | **Awaiting pose approval** | None yet | Barrier is chest high for this move, chest and thighs overlap up to 0.36, almost nothing of him on screen in first person. [[Safety Vault 02 — Reference, Poses and Testing]] | **Mohamed decides: poses, animating by hand, first person.** Should cover late presses, little floor behind and close walls |
| 03 Higher and two-handed vault | — | — | Not started | — | — | Should cover 4 studs high |
| 04 Ledge grabbing and catching | — | — | Not started | — | — | — |
| 05 Hanging idle and wall bracing | — | — | Not started | Existing hang: "preserve", 2026-12-13 | — | — |
| 06 Shuffling left, right and reversing | — | — | Not started | Existing shuffles: "preserve", 2026-12-13 | — | — |
| 07 Ledge pull-up and mantling | — | — | Not started | — | — | — |
| 08 Direct wall climbing | — | — | Not started | — | — | — |
| 09 Higher ledge reach and transfer | — | — | Not started | — | — | — |
| 10 Ledge release and controlled drops | — | — | Not started | — | — | — |
| 11 Landing roll | — | — | Not started | — | — | — |
| 12 Low step-ups and step-overs | — | — | Not started | — | — | Mohamed decides if it is needed |
| 13 Crouching, crouch walking, slide recovery | — | — | Not started | — | — | Mohamed decides if it is needed |
| 14 Walking, jogging, direction changes | — | — | Not started | — | — | Mohamed decides if it is needed |
| 15 Window traversal and sill clearance | — | — | Not started | — | — | Mohamed decides if it is needed |
| 16 Combined traversal | Read-only audit | — | Not started | — | — | After the moves above |
| 17 Movement Lab final regression | Read-only audit | — | Not started | — | — | Last |

## What Mohamed's words mean

| He says | Do |
|---|---|
| Approve these poses, animate it. | Stage 2 prompt of the current movement |
| Fix this. | Stage 3 prompt with his feedback |
| Keep this version. | Write down the decision for that exact candidate |
| Next movement. / Approved, move on. | Stage 1 prompt of the next movement |
| Continue. | Resume the last allowed stage |
| Pause. | Save, update Obsidian, stop |
| Where are we? | Report only |

Unclear answers never mean integrate or publish.

## Candidate records

| Candidate | Full record |
|---|---|
| safetyvault02-poses1 | [[Safety Vault 02 — Reference, Poses and Testing]] |
| lowvault01-final1 | [[Low Vault 01 — Reference, Poses and Testing]] |
| lowvault01-anim1 | Same note, stage 2. Version A and rollback |
| lowvault01, still poses | Same note, stage 1 |
| speedvault02 | [[Speed Vault 02 — Final Correction Pass]] |
| speedvault01 | [[Speed Vault 01 — Animation]], poses in [[Speed Vault 01 — Correction Pass]] |
| Slide03 V3 | [[Sliding — Reference, Animation and Testing]] |
| heavyLanding | [[Jump and Landing - Heavy Landing Pass]] |
| Jump03 | [[Jump and Landing - Animated Candidate]] |
| V7 arms | [[First person arms V7 - test]] |
| fpcam-v5-roll025 | [[First person camera V5 - integration]] |

For a new candidate write down: ID, date, stage, test copy path, Blender source, scripts, footage, references, changes, measurements, remaining defects, untested cases, rollback, and Mohamed's exact words when he decides.

## Checked on 2026-12-29

- Prompt library opens: 17 sections, 47 prompts. Sections 1 to 15 have three each, 16 and 17 have one read-only audit each.
- Labeled avatar is there: ParkourAnim\00_AnimationDebug\DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. It ran in the Speed Vault 02 copy, left blue, right orange, and was off again for the clean footage.

## Log

- 2026-12-29 — Tracker made. Speed Vault 02 delivered for review. (Claude)
- 2026-12-29 — Mohamed leaves Speed Vault 02 open for ChatGPT's review and says to go on. Low Vault 01 stage 1 delivered, nine still poses, nothing animated. (Claude)
- 2026-12-29 — Mohamed says yes to technique, posing by hand, own pace and the mirrored version. Poses not approved, he can't see them yet. Version 2: LV-04 fixed, right foot in front and three other barriers added. (Claude)
- 2026-12-30 — Mohamed allows the animation of the nine version 2 poses, isolated copy only. Low Vault 01 stage 2 delivered as lowvault01-anim1, awaiting animation review. Next movement not started. (Claude)
- 2026-12-30 — Mohamed sends the final correction pass for Low Vault 01: late press, contact at 30 frames, hip hitch, trailing foot. Delivered as lowvault01-final1, isolated copy only, awaiting final visual review. Movement 02 not started. (Claude)
- 2026-12-30 — Mohamed sends the Safety Vault 02 directive, stage 1 only. Ten still poses delivered as safetyvault02-poses1, isolated copy only, nothing animated, awaiting pose approval. (Claude)
