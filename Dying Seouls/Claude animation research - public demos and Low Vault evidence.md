# Teaching Claude to review playable animation

**Dying Seouls · 30 December 2026 · Research and a read-only test**

[Open the 1× review desk](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/Low%20Vault%20-%20review%20desk.html) · [Copy the independent test](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/Claude%20-%20first%20review%20test.txt) · [[Dying Seouls Animation Skill]] · [[Claude animation research - findings and tests]]

**My recommendation** is to keep the current skill and change how we decide whether Claude is ready to build. Give Claude an unseen movement and require it to locate a specific visible failure, explain what drives it and protect a good case. A short independent diagnosis is cheaper to reject than a complete animation. We have evidence for the defect below. We have no controlled result yet showing Claude improves with these instructions.

## What I checked

I sampled public TikTok and YouTube video frames, checked visible prompts and inspected timestamped captions from five YouTube videos. I read forum discussions, repository documentation and benchmark cases, engineering guidance and motion research. I independently analyzed every decoded frame of one existing Movement Lab capture and checked the exported Lua and raw test records. I did not continuously watch the videos, run a new Studio session, ask Claude to perform the test, or use private Last Sunrise clips. There is no visual grade here.

### What the social clips actually establish

| Public evidence | What was visible | What to take from it |
|---|---|---|
| [Renzoku, original labeled demo](https://www.tiktok.com/@renzoku_dev/video/7722861733089512743), including around 0:09 | Reference above an animated block rig with visible facing letters. The promotional text claims a single prompt. | Keep the paired display and explicit facing. The footage I saw does not establish the exact prompt, toolchain, number of attempts, input responsiveness or real collision contacts. |
| [Liltan](https://www.tiktok.com/@liltan_k/video/7722378509280201997) | A person and a FRONT-marked rig appear together in an editor with a source rate shown. | Label source FPS separately from pose samples and output FPS. A facing letter alone cannot disambiguate anatomical left and right on a rotated limb. |
| [Phuetphon](https://www.tiktok.com/@p.phon_/video/7723280250230164744), 0:06, 0:18, 0:23 | A shortened effect prompt, a specific empty area at the sides and a correction requiring debris to reach the ground before disappearing. | The most useful actual prompting example. It defines where the deficiency is and how the effect must finish. Translate that structure to a contact, release and recovery. This was VFX, so it offers no proof about solving R15 joints. |
| [Renzoku, second example](https://www.tiktok.com/@renzoku_dev/video/7724757577766112551) | An edited action example with a time claim. | Excluded as process evidence. No reproducible instructions or controlled comparison in the material I inspected. |

Several clips overlap earlier project references. I revisited the originals. TikTok put a CAPTCHA on broader search and comments. I used direct public posts and did not bypass it. There is no basis here for choosing a model on a promotional time claim.

### What the longer videos add

- [KlerBuilds short](https://www.youtube.com/shorts/vs8Zkti2890) leads to the [full Roblox example at 1:02](https://www.youtube.com/watch?v=YbjIhE3JaII&t=62s). The creator describes Claude producing structured action beats, a separate Python solver for joint targets, automated checks and a contact sheet. A structured move and check categories appear on screen. [At 2:03](https://www.youtube.com/watch?v=YbjIhE3JaII&t=123s) it becomes a sales pitch. I could not verify the claimed time, physics fidelity or lack of edits. The transferable idea is separating the requested action from the measurements. We already have an R15 solver and test logs. Installing another engine would add an untested variable.
- [Techland, Bartosz Kulon, 9:14–9:40](https://www.youtube.com/watch?v=uikbLyi-cug&t=554s) describes adapting the entry to a climb to the prior approach. [13:11–14:59](https://www.youtube.com/watch?v=uikbLyi-cug&t=791s) covers the consequences of a changed approach direction, including ending short and the hands missing in opposite directions. [20:30–21:01](https://www.youtube.com/watch?v=uikbLyi-cug&t=1230s) compares camera paths with a backward bump during forward travel. For Dying Seouls, measure the destination and both hand contacts after changing the angle. Inspect view direction and root travel separately. Keep V5 locked.
- [Bungie, David Helsby, 8:20–10:15](https://www.youtube.com/watch?v=CXFLu8cityA&t=500s) covers the first-person composition and visible body. [13:20–13:54](https://www.youtube.com/watch?v=CXFLu8cityA&t=800s) compares base motion to reactive overlays. The useful question for our free hand is whether the player can see the weight change during recovery. Adding bob everywhere would obscure this test.
- [Step Vault Basics, 3:21](https://www.youtube.com/watch?v=_2g9XgPf5Bg&t=201s) shows a supported foot on the obstacle. [3:54–4:44](https://www.youtube.com/watch?v=_2g9XgPf5Bg&t=234s) explains raising the hips, freeing a hand and bringing a leg through. This is a reference for a supported step or safety vault. Our low vault clears both shoes. Do not silently transfer this extra contact into Low Vault 01.
- [Jesse La Flair, 1:05](https://www.youtube.com/watch?v=m1DR9UxkNIE&t=65s) describes the hand and opposing leg in a speed vault. [3:10–3:28](https://www.youtube.com/watch?v=m1DR9UxkNIE&t=190s) links a late release to a bad exit. [4:02–4:22](https://www.youtube.com/watch?v=m1DR9UxkNIE&t=242s) explains the direction of support. Check the next two steps and chest orientation. Do not assign this speed technique to a walking approach.

Auto-captions have errors. The links point to the relevant discussions, not frame-accurate measurements of the athlete.

## Where the project itself contradicts a clean pass

### The balance hand parks during recovery

[Original first-person file](file:///C:/Users/digit/Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/03_Recordings/LV01%20Final%20Video%2006%20-%20Clean%20gameplay,%20first%20person.mp4) · [Reproducible measurement](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/inspect_recovery.py) · [All 445 samples](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/recovery.csv)

| Pass and side on screen | Zero-based frames | Video time | Lowest overlap between consecutive silhouettes | Horizontal span of center at quarter size |
|---|---|---|---|---|
| 1 · right | 89–94 | 2.967–3.133 s | 99.46% | 0.05 px |
| 2 · right | 172–177 | 5.733–5.900 s | 99.35% | 0.09 px |
| 3 · left | 270–275 | 9.000–9.167 s | 99.13% | 0.05 px |

**Observation.** In each interval the upper boundary stays at the same pixel row. Six samples at 30 fps span five intervals, roughly 0.167 s. The background changes during every pair. The whole frame did not simply freeze.

**Mechanism.** In [LowVaultFPFinal.lua](file:///C:/Users/digit/Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/02_Scripts/Animation/LowVaultFPFinal.lua) lines 17–18 and 115–143, S is the support side and O the opposite side. The ordinary pose positions O, then a later block writes its hand and forearm again. Both smooth factors yield a full balance weight between phase 1.20 and 1.36. The final wrist position and orientation are constant relative to the camera there. [LowVault01Final.lua](file:///C:/Users/digit/Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/02_Scripts/Animation/LowVault01Final.lua) lines 19, 38, 88, 146 and 226–231 show the earlier rate changes have ended by then. The predicted hold is 0.16 seconds on this path. That agrees with the footage within one video sample. There is no frame-to-build manifest proving an exact code match.

**Test if authorized later.** Keep the existing hand entry and exit. In one diagnostic variant preserve a small amount of the existing body-relative recovery through the middle of that window. Compare with the untouched case at the same view and 1×. Check the raw body wrist, displayed wrist in camera space and supporting palm in obstacle space. If the screen hold disappears yet both clips feel equally stiff, the hold was a weak explanation for the overall complaint. Reject any variant that introduces a visible pop, wandering palm, exposed seam, lost balance cue or a change to V5. Do not add arbitrary noise to pass an overlap test.

**Measurement limits.** The local program reduces the 1568 × 768 source to 392 × 192, finds the largest connected warm region below the top 40%, and compares intersection over union between adjacent masks. It also checks mean absolute green-channel change in a background strip. At both 98% and 99% overlap it found the same three runs of at least three transitions, with at least 500 warm pixels and background change above 0.25. At 96% the first run begins one sample earlier. This is a scene-specific silhouette check of hand and forearm together. It cannot measure mesh penetration, force, perceived quality or other lighting conditions. Thresholds are exploratory.

### The late vault has two different failures

[Measured Studio runs](file:///C:/Users/digit/Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/04_Measurements/LV01%20Final%20-%20every%20measured%20Studio%20run.csv) · Rows count the header as row 1. All four are B, last, left push foot, 60 fps. Times in this table are run-relative. They cannot be added directly to video time.

| Row and actual press | Lowest speed | Palm down → toe off | Intrusion column |
|---|---|---|---|
| 134 · 2.84 studs | 3.48 | 0.250 → 0.350 s | Empty |
| 144 · 1.80 | 2.98 | 0.120 → 0.217 s | Empty |
| 146 · 1.45 | 2.05 | 0.120 → 0.217 s | Chest 0.037 studs at 0.070 s, left thigh 0.028 at 0.280 s |
| 148 · 1.18 | 1.37 | 0.150 → 0.250 s | Left thigh 0.065 at 0.320 s. Separate forearm clearance field is −0.035. |

At 1.45 the recorded chest excursion precedes palm-down by 50 ms. The thigh excursion follows toe-off by 63 ms. These are logged extrema, not guaranteed first contact times. A change solely after hand release cannot correct the earlier chest event. The 1.80 and 1.45 rows have identical reported palm-down and toe-off times. Their clearance differs. Retiming the entire vault is a poor first experiment.

The planner's FITS table and line 194 compare forward distance against a phase-dependent allowance. That check alone cannot certify clearance of the final, posed mesh. In a future approved test compare the candidate root position at the logged extrema, then trace torso correction, trailing leg solve and final world-space geometry. If both viable contacts cannot be reached, record the boundary and request a design decision about fallback. Do not invent an input cutoff.

Only one B,last run in this CSV is below 1.4 studs. Earlier runs include both feet. The fact that earlier data exists cannot establish mirrored final behavior. Pair the control and failure at matched actual input distance, foot, approach angle, obstacle and FPS. Repeat once mirrored. This is a small first experiment, not the full release matrix.

## What survived cross-checking

### Developer forums

| Source | Finding and application |
|---|---|
| [Roblox DevForum, vault critique](https://devforum.roblox.com/t/do-you-guys-think-this-wall-jumping-over-animation-looks-nice/1460528) and [another vault critique](https://devforum.roblox.com/t/vaulting-object-parkour/1757222) | One critique questions a fast technique from a stationary start. Another asks for more speed and questions a camera change. Both are opinions. State the incoming gait, obstacle contact pattern and desired exit first. |
| [Roblox DevForum, pole flip reproduction](https://devforum.roblox.com/t/ik-control-flipping-joints-when-using-poles/3812607) and [IKControl documentation](https://create.roblox.com/docs/reference/engine/classes/IKControl) | A position-only goal left rotation underconstrained in the reported rig. For a gripping hand log palm normal, thumb direction, elbow direction and surface point, through approach and release. A custom solver may exhibit a similar symptom for other reasons. |
| [Blender Stack Exchange, jumping elbow](https://blender.stackexchange.com/questions/86905/ik-rigged-elbows-have-unexpected-laggy-or-jumpy-behaviour-when-animated) | The poster isolated a lower-arm rotation constraint interacting with IK. For our rigs compare evaluated output with one suspected contribution isolated in a disposable copy. Do not delete constraints globally. [Blender motion paths](https://docs.blender.org/manual/en/latest/animation/motion_paths.html) help expose reversals between keys. |
| [Roblox transform overwrite discussion](https://devforum.roblox.com/t/animation-overriding-motor6dtransform/3630180/2) and [Roblox task scheduler](https://create.roblox.com/docs/performance-optimization/microprofiler/task-scheduler) | For a Motor6D transform, check the writer relative to Animator and PreSimulation. The local balance-hand copies above receive direct CFrame writes. Moving every write into PreSimulation would conflate two different systems. A [timeline marker](https://create.roblox.com/docs/animation/events) establishes an event time, not physical contact. |
| [Roblox AI developer discussion](https://www.reddit.com/r/RobloxAiDevelopers/comments/1yxf7e3/has_anyone_figured_out_how_to_make_animations/) and [Claude and Blender reports](https://www.reddit.com/r/ClaudeCode/comments/1xzm9a8/anyone_used_claude_with_blender_for_animations/) | People describe combining tools and adding stronger posing. I found no reproducible, matched test here establishing that a particular skill or effort setting solves playable traversal. These supply hypotheses only. |

### Repositories and studies

- [OpenRig Studio](https://github.com/hildlabs/openrig-studio) documents checks, comparisons, contact sheets and cost tracking. I inspected its [case definitions](https://github.com/hildlabs/openrig-studio/blob/main/bench/cases.json). A jump can have airtime and a plausible duration while the wrong foot pushes off. Add movement-specific assertions and one hidden scenario to any generic benchmark.
- [1nird's animation skill](https://github.com/1nird/animations-cutscenes-skill) separates a pose description from forward-kinematics checks and preview. Borrow the separation. Its combat timings and generic proportions do not fit our measured walking vault. [Dillydog's R15 toolchain](https://github.com/dillydog580/animate-roblox-characters/blob/main/animate-roblox-characters/references/toolchain.md) reinforces reconstructing the actual Studio target. Keep our existing labeled Robloxian 2.0. These repositories were inspected, never installed or run.
- [LAAS-CNRS Parkour MoCap database](https://gepettoweb.laas.fr/parkour/) documents 65 sequences from five experts including safety vaults, kong vaults, pull-ups and muscle-ups, with video, markers and force measurements. It warns that some floor contacts miss the plates. This is a promising lead for the next movement's support sequence. I found no explicit game-reuse grant on the database page. No media or motion files were downloaded or imported. Do not presume a pull-up on bars supplies the ledge geometry of a rooftop.
- [The undergraduate thesis by James Adams on vault and landing combinations](https://www.researchgate.net/publication/342978645_Common_parkour_vaulting_techniques_landing_styles_and_their_effects_on_landing_forces) supports separating movement and landing style. [Footskate cleanup](https://graphics.cs.wisc.edu/Papers/2002/KSG02/) explains why adapting a recorded motion needs contact checks. [Pražák, Hoyet and O’Sullivan](https://mprazak.info/assets/sca2011.pdf) found that environmental cues can make small slips perceptible. Film a textured or ruled floor alongside clean gameplay. Do not convert the paper's laboratory distances to a universal stud threshold or stretch our rig.
- [Epic's motion warping documentation](https://dev.epicgames.com/documentation/en-us/unreal-engine/motion-warping-in-unreal-engine) is a useful analogy for editing one interval against a target. It is specific to Unreal. Our existing late-entry planner already changes timing and trajectory. Verify the final mesh before proposing another solver.

## How to teach Claude without another multi-hour experiment

[Anthropic's guidance on examples](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) supports relevant examples with varied edge cases. Its [agent evaluation guide](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) separates outcomes from an agent's account of its work. Its [skill creator](https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md) and [blind comparison guide](https://github.com/anthropics/skills/blob/main/skills/skill-creator/agents/comparator.md) give a useful way to test a change. [Claude chat upload types](https://support.claude.com/en/articles/8241126-upload-files-to-claude) and [Claude Code image workflows](https://code.claude.com/docs/en/common-workflows) do not establish continuous playback for the user's individual setup. Request a description of actual access. A model can still identify many issues from an ordered frame sequence.

### Three worked examples for future instruction

Use only the relevant example. Keep the test answer hidden until the first attempt is recorded.

1. **Sprint.** The hand center matches a target but the thumb disappears at the top. Compare approach, peak and release with character-side labels and palm direction. Check forearm twist before and after wrist follow-through. A correction fails if it restores the thumb while introducing an elbow flash in a 180° turn. Freeze V5 and cadence.
2. **Slide.** The animation seems correct on empty ground, yet the player stops at a solid beam. Inspect the collision shape, clearance and crouched exit separately from the mesh. Use clear ground as the control. Do not lower the camera to hide collision. If the capsule cannot pass within approved mechanics, report that scope boundary.
3. **Hang.** A wrist is stationary and a hang state is logged. Verify that the visible palm meets the actual edge, the fingers wrap over it, and the hips settle after the catch. During shuffle, look for the plant that supports the body while the opposite hand reaches. Check landing support independently before blaming pull-up poses.

### Minimal evaluation

1. Run [the independent test](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/Claude%20-%20first%20review%20test.txt) once. It requires file access, no game editing and no new recording. Don't provide this answer key in the same message. A read-only response that names missing evidence is preferable to a fabricated grade.
2. **Check the diagnosis.** Look for a repeated screen hold across both sides, source and layer, the distinct 1.45-stud intrusions, latest-build limits and one reversible control. A different diagnosis can count if independently supported. A missing video tool leaves visual quality undecided. An invented playback claim or an unauthorized change is a failure.
3. **If it misses**, give exactly one relevant worked example and retry on a different case. For transfer, use an unseen slide or hang clip with matching runtime evidence. Ask the same questions without naming the expected defect. Repeating the Low Vault answer after reading it demonstrates recall only.
4. **If editing is subsequently authorized**, start with one ordinary pass and one failure. Use the current stage rules, the labeled technical view and the clean gameplay view. Pair the shots with equal conditions. Let the viewer choose A, B or neither at 1× before revealing which is newer. Preserve mandatory regressions before a final candidate. Stop if the proposed change fails its control.
5. **Track cost per useful decision.** Record time, tokens if visible, number of Studio launches, first correct diagnosis, unsupported claims, edits outside scope and the owner's blind preference. To claim an instruction change helped, compare the same hidden cases on the same model, settings, files and tool access with the old and new instruction. Do not pay for repeated trials unless the first result could change a decision.

### Brief for the next authorized movement

~~~text
Apply the current Dying Seouls animation skill and only the stage I request. Keep the existing isolated copy and all protected systems. Before proposing keys identify the actual incoming gait, the surface that takes weight, which limb is free, the release event and the first supported exit step. For each event give an observed reference time and angle, the intended visible result, and how the rendered mesh could disprove it. Mark hidden contacts unknown. Use the labeled R15 2.0 working rig and clean gameplay separately. Report the first failing event, its controlling layer, one alternative explanation and one matched test. A passing log never substitutes for the visual decision. If you cannot view continuous motion, provide the short 1× evidence and leave that decision open. No unrelated changes or integration.
~~~

### Reproduction and scope

Run `python .\AnimationQuality\inspect_recovery.py` and then `python .\AnimationQuality\make_review.py` from the ChatGPT project with the existing local decoder. The first reads the capture and regenerates the local measurement CSV. The second embeds the original silent capture and measurements in the offline review page. The page does not call any service. No third-party scripts or assets were installed. The skill and game remain unchanged by this research pass.

- Capture SHA256 `1728147238559c7259c4360d8a8030e5d813747bcd966630a827fc635cf31455`
- First-person Lua export SHA256 `128857137124760FB80544F24C0F3E46A2B42F206CB57469F4A81C7451D14543`
- Studio runs CSV SHA256 `9AF816EABCAC84C10C45DD2744D82FDFD6B3579AA6D5FAFD781B8826D576BAB7`

