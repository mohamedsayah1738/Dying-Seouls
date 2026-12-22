# Sprint and vault on Robloxian 2.0
2026-12-17 · [[Last Sunrise - third person reference]] · [[Movement Fix Log]]

Isolated review only. No approval, no shared place edits. [1× Studio capture](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/SprintVault20.mp4) · [Saved review place](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/SprintVault20.rbxlx) · [Measurements and avatar IDs](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/SprintVault20.json)

Verified the game's AvatarSetup body IDs. Both sides refresh joint bindings before solver construction. A uses existing movement tuning. B uses the underlying captured sprint without extra elbow flare and kick amplification, a forward torso bias, lateral vault and balance arm, wrist and foot corrections, and carry-through while forward is held. No hang, shuffle or climb changes in this candidate.

Separate automated R15 trials, matched 3-stud high and 1.4 deep barrier. Trigger positions differed by 0.146 studs. A and B entered at 13.5. Middle vault horizontal travel averaged 10.13 and 13.53 studs/s respectively from render samples. At +150 ms after exit, A was 10.16 and B was 13.50. B released forward to zero after the vault. Walking remained 4.8 at exit. No missing run or vault solver samples in the final two sprint trials. B sampled foot bounds clearance about 0.12 and minimum hand bounds gap -0.004 studs. Bounds do not establish precise mesh contact.

Reviewed sampled frames from the normal-speed recording, including the hand plant and release. Replay hides cosmetics. Chase framing can crop feet near approach. No manual market run, angled obstacles, first-person or multiplayer tests. Test window issued a StarterPlayerScripts chat warning. Saved XML includes the container. Keep in review pending explicit user decision and movement gate.
## BodyMotion20 | Shared timing comparison
[Studio playtest](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/BodyMotion20.rbxlx) · [1× recording](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/BodyMotion20.mp4) · [Trial](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/FlowReview/BodyMotion20.json)

A reprojects the prior Momentum poses using the same root and animation clock as B. B changes shoulder drive, counter-rotation, ankle path, toe roll, heel recovery, and knee lead on the captured run. Vault uses earlier reach, more rotation and a lateral knee sweep. After the sprint feedback only the running pose was reworked. Compare [[Last Sunrise - third person reference]]. Full-speed replay with three angles. Inspected sampled frames including contact, transition and repeated stride phases. Exact joint correspondence to the obscured reference cannot be established.

One controlled automated run. Robloxian 2.0 body IDs verified. Shared vault 0.484 s. Entry and exit 13.5 studs/s, sampled mid-vault 13.42. B sampled foot clearance 0.115 and minimum palm bounds offset -0.004 studs. Bounds estimates only. No live integration, manual market test or approval. Saved XML validated for structure, not separately relaunched.
