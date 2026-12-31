# How to make movement read in Dying Seouls

Use the requested stage only. For an audit stop at evidence and diagnosis. Never start a new movement because a checklist describes one.

## Before changing a number

Write one line for each of these four decisions. Keep it short.

1. **Intent.** What action should a player identify at first glance, at this approach speed, from this camera? What visual failure would make it unacceptable even if the contacts pass?
2. **Evidence.** Name one closely matched clip, time range, viewpoint, approach, obstacle geometry and contact order. State what it cannot establish. A running or pre-alpha first-person clip cannot supply hidden walking leg timing. Keep alternate techniques separate.
3. **Authority.** Who drives horizontal travel, lift, hand targets, body pose, first-person limbs and the final rendered camera? Which can change for this request? Trace the actual active scripts, track priorities and late frame writes before blaming keyframes.
4. **Test.** Give the first bad frame or short interval and what should change there. Pick the cheapest comparison that would disprove your explanation. Preserve one known-good case alongside the failure.

## Choose a plausible action

- Record takeoff side, support side, lead and trailing limbs in character space. Describe drive, first support, maximum load, release, landing and first recovered step. Mark which contacts bear weight, brush the surface or are hidden. Do not add a contact just to fill a blank screen.
- At walk speed examine whether the planted foot can push, the palm can reach while the shoulder takes load, and the pelvis can pass the near edge without a chest collision. Test the reach and landing space before shaping the swing. If these conditions fail, report the infeasible entry and separate it from normal play. Get the owner's decision before changing move selection, adding a step, or switching technique.
- Distinguish **a step vault** with opposite foot support on top, **a one-hand pass** without that plant, and **a running speed vault** with forward carry. Don't slow one down to represent the others. Use the movement brief's naming and actual contact sequence.
- For a hang, establish hand shape around the edge, body swing and arrest. For a shuffle, unload one hand, reach and regrip, then transfer the trunk. Check the other direction. For a pull-up, establish the support change that gets the hips above the lip. Feet may push only where the wall exists.
- For ground moves, follow the pressure point from heel or forefoot to toe. Measure the part that is planted during that phase. For a slide, follow the transition into hip support and back over the planted foot. For a prop, the object responds after contact and the hand clears its path. Never reuse a vault timing rule for another family.

## Early proof once animation is authorized

1. Use the approved rig and poses. Work one representative case through the entire action with a natural approach and recovery. Preserve the original stride phase and controller path. Block mass and support in Blender first. Check the silhouette from the gameplay angle and a profile perpendicular to travel. Add breakdowns between poses where a limb changes side, a load transfers or an edge is tight. Inspect the interpolated frames for arcs, reversals, holds, abrupt rotations and missed contacts. Keep smooth curves only where physically justified.
2. Reproduce that case at 1× in the isolated Studio copy. Use the real runtime speed and body. Include the last two approach steps and first two recovery steps where applicable. Start with the whole body in profile, then rear gameplay and first person. Include the labeled diagnostic separately. Compare clean A and B at the same moment and rate. For a human comparison, hide which is new until after the verdict where practical.
3. State the apparent force and first visible break **before** consulting the scores. Can the viewer see the push, the body travel past its support and an uninterrupted exit? If the hips appear to float, inspect root displacement and supporting joints at the same instants. A plausible palm position alone proves little about load. Keep rendering settings, body type and obstacle identical.
4. First person is an independent check. Track each limb from entry through exit. Does the contact stay attached to the environment through look changes? Does the recovery grow out of the previous swing? Watch for camera-locked hands, sudden wrist seams, near-plane cuts, and hands and shoes entering in unrelated beats. Empty frames are acceptable when supported by the reference. Never optimize for a percentage of screen coverage alone.
5. If continuous review is unavailable, deliver a short 1× clip with the unresolved question and mark visual review pending. Inspect sampled evidence separately. Do not claim playback from a decode, transcript, contact sheet or frame log. Do not issue an overall visual score with missing categories. If the proof already visibly fails, resolve only the authorized cause or stop at the blocker before spending time on a polished reel. Keep required regression work for the candidate that survives this check. Respect any explicit request for the full tests.

## One change and a control

Find the first layer where the failure exists. Compare the Blender rig, exported poses, runtime world pose, then the on-screen limb. In an authorized diagnostic copy temporarily isolate one suspected contribution. Reproduce the failure and replay the control. If nothing changes, discard that hypothesis. If the exact defect has survived two focused corrections, stop tuning values and report the constraint, alternatives and permissions. Do not silently convert a diagnostic override into a feature.

For example, a recovery hand fixed at one spot while the body descends calls for a comparison of body-relative and camera-relative wrist transforms over that interval. If only the first-person output diverges, leave the third-person poses and V5 alone. A contact that fails only at 30 fps calls for comparing event time and the final rendered transform in both runs before re-keying.

## Record and evaluate

Associate each run with exact candidate and saved revision or file digest, case ID, takeoff foot, measured distance, angle, obstacle dimensions, frame timing, viewpoint, input, clip time and pass criterion. Distinguish input time, animation phase and video time. Name superseded runs and why. Missing or unlabeled measurements stay unknown. Keep the result of the ordinary case separate from the hardest case and record the worst excursion with its duration. Do not pool earlier revisions. Tie each claimed fix to a paired clip or measured result, remaining issue and rollback. Reuse verified evidence only for unchanged behavior and explain why it transfers.

Report in this order: visual decision pending or observed, first bad beat and its evidence, one next action or stop, protected control, technical results and untested paths. State who judged normal speed. Owner approval, integration and publishing remain separate decisions.
