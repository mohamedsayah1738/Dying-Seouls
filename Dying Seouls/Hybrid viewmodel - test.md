# Hybrid first-person viewmodel - test

Status: **archived** (22 Dec). Owner kept V7 round 4. Revisit sprint looks when clothing and sleeves come in.
In the test place the hybrid code and data are in ServerStorage > Archive_HybridViewmodel_2026-12-22 (not running).

## Files
- Test place: DyingSeouls\DYINGSEOULS_HybridViewmodel_Test.rbxl (copy of V7 r4 file). Main game not touched.
- Fallback kept: DYINGSEOULS_ArmsV7.rbxl, module 34908:984056666, ArmsV7\motion\round4.
- Blender: Hybrid\FP_Hybrid_Rig.blend (scene FP_Hybrid, action FP_Sprint). Original Robloxian2Source Default.blend untouched.
- Export: Hybrid\export\fp_sprint_cframes.json, HybridSprintData.lua, FP_Sprint.fbx
- Studio source: Hybrid\src\FirstPersonV5_withHybrid.module.lua (37789:236752122), HybridSprintData.module.lua
- Recordings: Hybrid\recordings (3-way normal + 3x slow, neutral + sunset, arm strips), raw\ = unmodified normal speed runs

## Rig
- R15 2.0 arm and hand meshes, scaled to in-game part sizes. Original 2.0 hands, skin colour, no sleeves/fingers.
- Chest, clavicles, upper arm, forearm (+ twist bone), hand, IK targets and poles.
- First-person shoulders moved lower/forward (R 1.13,-1.85,-0.45; L -1.90,-2.15,-0.85) so the forearm sits under the fist like LS.
- Camera: vertical FOV 80, 1344x756.

## Sprint loop
- 41 frames at 60 fps = 0.683 s (our cadence). R peak frame 4, L peak 24.5.
- Hand-keyed: chest counter-turn, shoulder drive, wrist path, elbow pole, forearm twist, wrist flex/twist. L and R keyed separately.
- Visible hand path solved to the LS curves (73 strides, 3 clips); error under 0.0015 of the screen.
- Corrections this round: right forearm rolled so the thumb points up and inward; left shoulder/elbow moved so the forearm enters across the bottom-left corner.
- Observed (LS): hand screen position, size, timing. Inferred (not visible): shoulder, elbow, back swing.

## Studio
- ArmsVersion "Hybrid" samples the baked part CFrames by stride phase (align 0.044, matched to V7 with V6Hold).
- Roblox adds only: turn lag (same as V7), strafe trailing, sprint start/stop blend. No V7 swing layered. Camera code untouched.
- Keeps the V6d hold and traversal handover (same branch as V7).
- Test toggle: N switches V7 <-> Hybrid (ArmsV6Toggle, test copy only).

## Results
| | LS | V7 r4 | Hybrid |
|---|---|---|---|
| Stride | 0.692 s | 0.685 s | 0.683 s |
| L peak after R | 0.347 s | 0.341 s | 0.350 s |
| R hand top | 0.694 | 0.708 | 0.726 |
| R hand area | 4.5% | 4.5% | 4.9% |

Visual (normal speed + strips): Hybrid does **not** visibly beat V7.
- Better: left forearm comes across the corner like LS, right thumb diagonal reads closer to LS.
- Worse: fists look bigger and blockier, a seam shows where hand meets forearm (both arms), right forearm rim shows at the peak.
- Trajectory and timing: about equal.

## Tests (Hybrid)
- Clean (no double arms, no hand jumps, no errors): straight sprint, start/stop, repeat sprint, turns -15/+25/-10/180, strafe A/D, jump x2, slide, 1st<->3rd person (V), vault (sandbag), climb (ledge h=11.6), stamina run, death/respawn.
- Wall push: arms toggle on/off at low stamina. Same in V7 - shared V6d hold logic, not the hybrid.
- Not tested: stairs, hang/shuffle, exact 45/90 turns.
- Recordings were made before the align change (0.094 -> 0.044, 34 ms). Looks the same, timing vs footsteps differs slightly.

## Rating (honest)
- V7 r4: about 7/10. Hybrid: about 6.5/10. Target 9.5 not reached.
- Continuous playback could not be watched by Claude; reviewed frame by frame. Owner should watch at normal speed.

## If continuing
1. Remove wrist twist on the forearm/hand pair (twist the forearm only) to close the seam.
2. Calibrate Blender camera to 1344x800 game view and push hands ~10% further away.
