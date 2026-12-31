# Animation validation — Low Vault 01 evidence

**lowvault01-final1 · incomplete · awaiting visual review**  
This is the first test of [[Skills/dying-seouls-animation/validation|the shared validator]]. The saved candidate, controllers, approval record and published game are unchanged. The evidence comes from archived Studio measurements, a new background evaluation of the saved Blender scene, and decoded frames of the existing first-person recording. No new live playthrough or 1× visual rating was performed.

[Detailed review](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/LowVault01-validation-v13/Review.md) · [Measurements and hashes](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/LowVault01-validation-v13/results.json) · [Video frame data](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/LowVault01-validation-v13/screen.csv) · [Blender samples](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/LowVault01-validation-v13/blender.json) · [Local playback desk](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/Low%20Vault%20-%20review%20desk.html)

## What the validator caught

**Takeoff improved.** The same reusable check caught a downward hip reversal during the loaded push in 3 of 4 [earlier traces](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/compareA/Review.md), up to 0.1247 studs. None of the 4 [corrected traces](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/compareB/Review.md) reversed. This conclusion covers the sampled push only. The 49 runs labeled B/last recorded 0.001–0.003 studs of palm drift. That metric alone cannot establish how the arm bears weight.

**Late input still needs a matched test.** These are recorded extrema in studs. Times are relative to each Studio run. The first measured maximum need not be the first frame of contact.

| CSV row | Approach | What to check |
|---|---|---|
| 134 | Left, 60 FPS, 2.84 studs | Keep as the ordinary control. Lowest speed was 3.48 studs/s, landing drift 0.020. |
| 146 | Left, 60 FPS, 1.45 studs | Chest intrusion 0.037 at 0.070 s, before the palm loads at 0.120. Thigh intrusion 0.028 at 0.280 s, after toe-off at 0.217. Check entry and clearance separately. |
| 148 | Left, 60 FPS, 1.18 studs | Forearm inside by 0.035 and thigh inside by 0.065 at its worst. Only close entry under 1.4 studs in this group. |
| 120 and 114 | 40° approach and sprint held | Landing drift 0.036 and 0.034 against 0.030. Compare the planted shoe in obstacle space. |

**Watch the free hand on recovery.** In video 06, review 2.967–3.133, 5.733–5.900 and 9.000–9.167 seconds at 1×. Across 445 decoded frames at 30 FPS, the visible warm-colored limb stayed nearly fixed in those three intervals while the background moved. The detector is calibrated only for this recording. Inspect the camera-relative balance wrist in LowVaultFPFinal.lua lines 129–141 around animation phase 1.20–1.36. This is a possible explanation. A deliberate brace could also be steady. Inspect the clean playback before deciding.

**Inspect leg crossover and arm rotation.** The Blender evaluation covered 394 frames over three takes. Shin and opposite thigh triangles intersected at 64 and 264. Foot and opposite thigh intersected at 69, 269 and 559. Inspect those frames and the adjacent ones on the labeled and clean rig. Also inspect upper-arm rotation at 18, 218 and 517. The 1,800°/s flag is an inspection trigger. Triangle hits do not measure penetration depth or prove visibility in Studio. Blender, Studio and video clocks are independent.

## What remains open

Of 158 archived Studio records, 49 have the B/last label. That label includes earlier attempts and retests with no immutable per-run build ID. The audit found 19 threshold violations, 49 inspection flags and 11 evidence gaps. These counts describe checks across the archive. They cannot be attributed to one final build or counted as distinct animation bugs. Rows 127 and 128 lack clearance values. There is no matched walking-vault reference trace for a similarity score.

On the next authorized test, record the exact build hash, run ID and input distance at capture. Reproduce row 134 before matching rows 146 and 148. Cover both leading feet at 30 and 60 FPS. Preserve the failed takes and link retests explicitly. Review a clean first-person recovery and a full-body side view at 1×, then inspect the labeled contacts. Keep the normal vault and unrelated systems protected. A technical result cannot authorize integration.

See [[Low Vault 01 — Reference, Poses and Testing]], [[Dying Seouls Movement Checks]] and [[Dying Seouls Animation Skill]].
