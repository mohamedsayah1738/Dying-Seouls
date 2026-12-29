# Vault and climb momentum review
2026-12-17 · [[Movement Fix Log]] · [[Last Sunrise - movement reference]] · [[DL1 Movement Numbers]]

Review only. No live edits, no replacement approved. [Normal-speed Studio replay](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/Momentum.mp4) · [Local test place](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/MomentumReview.rbxlx) · [Trial data](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/Results.json)

A is the existing controller. B carries approach speed through a low vault and direct climb, subject to movement input and sprint cap. B shortens the vault and the pull phase, changes horizontal easing at the catch and exit and keeps the existing animation sources. Manual hangs, shuffles and thin parapet paths are outside this change.

Used both Last Sunrise recordings for the quick wall exit and DL1 low broken wall and nighttime brick ledge for the reach and recovery. These clips do not establish an exact target speed.

## Controlled Studio results

Automated forward input on R15 at 13.5 studs/s, matched track geometry, movement triggered near 2.7 studs from the obstacle. The replay shows body transforms recorded in separate trials with accessories hidden. Time aligned to the action request. Times include simulation frame rounding.

| Test | A | B |
| --- | --- | --- |
| 3 stud vault | 0.633 s | 0.551 s |
| Vault speed 150 ms after exit | 10.014 | 13.5 |
| 6.5 stud climb | 1.101 s | 1.052 s |
| Climb velocity commanded at exit | 2 | 13.5 |
| Climb speed 150 ms after exit | 13.5 | 13.5 |

Releasing forward during either move gave zero forward speed 150 ms after exit. A walking entry in B retained 4.8 through vault recovery. The automatic climb still charges stamina in both phases as in A. The Studio harness had a missing StarterPlayerScripts chat warning. The saved XML includes that container.

Reviewed sampled full-body and transition frames of the 1× recording. The far vault hand is obscured and foot clearance is close. Do not mark contact or first-person feel approved. Next check from the other side and try manual inputs in a private copy of the actual market with varied approach angles, early release, stamina and consecutive obstacles. Keep the shared place unchanged until explicit approval and the movement check.


Follow-up — [Reverse view](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/Reverse.mp4). Sampled the vault at 20 fps from the hand side. The hand reaches the top and releases as the hips pass. Exact mesh penetration and foot clearance remain unverified.

## Next vault study
[[Vaulting — Reference and pose brief]] covers Last Sunrise and DL1 evidence, technique selection and the six-pose review for Claude. Planning only.
