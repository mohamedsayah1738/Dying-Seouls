# Claude animation research · findings and tests

[[Dying Seouls Animation Skill]] · [[Low Vault 01 - Claude review exercise]] · [[Dying Seouls Movement Checks]]

**Decision.** Give Claude a short task, one observable failure, one protected success and an early in-game comparison. Keep detailed checks in the skill. One agent owns the editable copy. The owner decides how the performance feels. This changes the instructions and evidence Claude sees. It does not retrain the model or guarantee a better animation.

[Low Vault 01 review · 9.6 seconds at 1×](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/LowVault01-review-1x.mp4). First the rear view, then first person, then the late comparison. Each segment lasts 3.2 seconds. The first two come from separate files starting at 0.95 s and the third starts at 21.60 s. The files have no sound. No time stretching. Judge before reading below.

## What changed in the workflow

The installed skills lacked the vault's working-rig default. The previous standard already required contact checks, normal-speed footage and a stop after two failed corrections. Repeating those rules in longer prompts has limited value. The added companion makes the **earliest decision** explicit. Once animation is authorized, prove a whole action in one ordinary case, then repeat its hardest failure before broad regression and polished output. Protect any separate still-pose approval stage. If there is no continuous playback, give the owner the short comparison and leave the visual verdict open. An obvious failure visible in samples still counts.

| Costly habit | Replacement | What would disprove the fix |
|---|---|---|
| Start with a final grade or Claude's report | View clean footage with candidate identity hidden where possible, then inspect timing and data | A reviewer can still identify a visible failure that the score conceals |
| Fit one still pose | Trace a moving wrist, shoulder and contact together through load and release | It looks right at the apex but rolls into a hook between keys |
| Make the hand visible longer | Ask what the limb is doing for the character at that moment | It remains parked relative to the HUD as the body turns |
| Fix a too-close entry by global retiming | Test reach, remaining runway, support and exit clearance in that exact case | The close case improves by damaging a normal approach |
| Patch a Blender pose when Studio differs | Compare baked pose, runtime joints, final world mesh and camera output | The bad motion appears only after a local override |
| Trust final as a filename | Record immutable build ID, case, run, input and replaced runs | Two different results share one build label |

## Worked case · lowvault01-final1

Read-only study. No new Studio test or animation change. The observations below use sampled frames from the original 30 fps clips. Timing bins are approximate. They do not constitute continuous viewing or owner approval.

- **06b, about 1.9–3.4 s.** Left support and the right leg passing first are visible. From behind, the pelvis comes very close to the top and the trailing shoe briefly overlaps the outline of the wall. That angle alone cannot prove contact, clipping or how much the hand bears. Inspect a profile and front three-quarter view from the same attempted distance. Does the push visibly precede lift? Does the shoulder accept load before the arm releases?
- **06, about 2.04–2.33 s.** The near arm fills the left edge, then leaves as the jeans appear on the right. Around 2.9–3.33 s the opposite hand comes up and hangs low in the picture. The specific suspicion is a disconnected recovery. In `LowVaultFPFinal.lua` lines 130–143 the recovery branch writes the free lower arm and hand relative to the camera. At full blend its wrist target is constant in camera space. The branch uses the blend value for vertical displacement and switches pose ownership when positive. The support arm is handled separately. The four steady values are animation phase coordinates, not automatically video seconds.
- **One future diagnostic, only if approved.** Log the body-derived and displayed free wrist in camera space, plus elbow and chest, through both handovers. Compare the same take with only the recovery override bypassed in an isolated diagnostic. If the hand still looks disconnected, check occlusion and the base pose. If removing it makes the hand vanish, that result is inconclusive. Preserve original V5 and the supported hand. A different wrist mesh or a global camera shift would confound the test.
- **02, about 22.34–23.57 s, corrected on right.** Look for the reach and torso packing together before lift in the shortest approach. The code in `LowVault01Final.lua` around lines 168–195 searches later starting phases and altered approach timing. It can improve speed without proving sufficient space for all the body parts. In the row named L1.1 final the actual distance is 1.18 studs. The left upper leg penetrates by 0.065 at logged time 0.32 s. L1.45 final reports torso penetration of 0.037 at 0.07 s. These are logged trial times, not frame-exact bindings to the video. Check the actual approach and foot before pairing a run. Do not authorize a fallback, collision change or replacement technique from this study.
- **Control.** Keep a normal approach on each foot at the same measured distance, speed, obstacle and frame rate. Inspect approach, exit and the original walking cadence. Preserve Speed Vault, slide, jump, landing, hang and shuffles. The additional 01 comparison is a control to inspect on a future pass. It was not re-reviewed here.

### What the data supports

[Raw CSV](file:///C:/Users/digit/Documents/DyingSeouls/ParkourAnim/04_LowVault/11_FinalCorrection/04_Measurements/LV01%20Final%20-%20every%20measured%20Studio%20run.csv) · [Read-only checker](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/AnimationQuality/audit_lv01.py)

Run `python AnimationQuality/audit_lv01.py` from the ChatGPT project root. The checker uses the existing LV01 schema and its stated thresholds. It flags rows for review. A wall brush, a discarded trial and a genuine defect require different decisions. It never modifies a candidate or issues approval.

158 logged runs split into 30 A, 79 B earlier and 49 B last. At 30 fps, the six A rows show palm heights of −0.052 to −0.040 studs and worst landing drift of 0.095. Twelve B earlier rows show maximum 0.020 drift. Only four B last rows are at 30 fps. They show palm heights +0.002 to +0.003 and landing drift reported as 0.000. Both feet appear. This supports improvement at the tested inputs. It cannot establish all twelve cases ran on the last build.

The B last group includes yaw 40 at 0.109 and yaw 40 new at 0.036. A run named three in a row records drift 0.362 and a maximum landing height of 0.603. The separate three v1/v2/v3 rows record 0.020 each. The discrepancy could be an incorrect contact window, a different revision or a real slip. Verify the raw contact interval and replacement mapping before assigning the larger value to the shipped behavior. The summary acknowledges some earlier tests. A centered contact target, a zero-valued measurement and a clean visible mesh are distinct claims.

## What I studied and how it applies

### Claude and evaluation

- [Claude Code skills](https://code.claude.com/docs/en/skills) and [memory](https://code.claude.com/docs/en/memory) explain when instructions enter context. Keep the recurring workflow available through the skill, the current case in the prompt and long evidence outside the default context. Instructions can be missed. Require an observable output.
- [Anthropic's agent evaluations](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) distinguishes what the agent says it did from the actual result. Pair logs with gameplay. A human judges weight and visual appeal. [The skill-creator comparator](https://github.com/anthropics/skills/blob/main/skills/skill-creator/agents/comparator.md) suggests concealing candidate identity. Use that for fresh paired playbacks and keep the mapping separately. [Grader](https://github.com/anthropics/skills/blob/main/skills/skill-creator/agents/grader.md) is useful for checking whether a claim has support.
- [Context engineering](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) informs the small case brief. Include a matched successful example, a rejected example with a reason and a clear stop. Don't feed unrelated movement history into every correction.

### Videos and physical references

- [Claude animation skill demonstration](https://www.youtube.com/watch?v=QWRjV_7u-XE&t=520s). Sampled the player near the opening, 8:40 and 11:11 and checked transcript sections including 10:29–11:47. The creator compares two methods and checks the result on dummies. Even the skill demonstration contains a disliked move. Reuse the comparison method. A showcase cannot isolate model quality, prior context or editing.
- [R6 and R15 workflow](https://www.youtube.com/watch?v=dlx_kf6jT08&t=399s). Sampled playback around 6:39 and 10:02, read transcript sections including 4:24–5:27. Inspect which joints each track actually owns and give feedback tied to one planted foot. Record a verified correction with its trigger and scope. Never treat an instruction to remember as proof of permanent learning.
- [[Animation Research - 25 TikToks]] is prior research. Revisited the notes for 11, 12 and 16. A short follow-up can depend on a long history. No claim of newly watching those 25 clips.
- [Techland public pre-alpha demo](https://archive.org/details/tweakers008086), local low-broken-wall at 1.5–2.7 s and hand-over-hand-pole-climb at 1–4 s. Sampled at 10 and 3 fps respectively. The wall clears the horizon before a brief left hand appears. The pole gives a spatial reference as hands alternate. Neither supplies the hidden takeoff leg for our walking vault.
- [Retail tutorial recording](https://archive.org/details/xeonen-Dying_Light_-_00_-_Giris-h3IQA0QGBh8), local retail-training-beam at 0–3.4 s sampled at 3 fps. At about 1.67 s hands approach, around 2.0 s both meet the lip, then one changes position as the body rises. Test reach, load and release separately. Public excerpt provenance and time ranges are in [SOURCES.md](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/DyingLight1_Movement_References/SOURCES.md). Exact edits and mirror status are unverified. No private recordings were used for this search.
- [Animation Mentor on climbing](https://www.animationmentor.com/blog/tutorial-animating-climbing-and-hanging/) explains why a fixed hand can still look weightless. Check the torso, shoulders, momentum and remaining supports. [Techland interview](https://mcvuk.com/development-news/the-vaulting-dead-implementing-first-person-parkour-in-dying-light/) describes checking geometry before triggering traversal. For us this suggests testing feasibility before investing in a pose. It does not establish our cutoff distances.

### Repository and engine findings

Reviewed public documentation and selected source, without installing or executing third-party animation code. These are ideas for our existing tools. Compatibility, dependency safety, asset rights and end-to-end performance have not been certified.

| Source | Takeaway for our project | Boundary |
|---|---|---|
| [animate-roblox-characters](https://github.com/dillydog580/animate-roblox-characters/blob/main/animate-roblox-characters/SKILL.md) and [preview workflow](https://github.com/dillydog580/animate-roblox-characters/blob/main/animate-roblox-characters/references/preview-media.md) | Confirm authentic rig, map controls to exported joints, inspect frames and keep review objects separate | A Blender preview cannot establish Studio behavior |
| [Keyframe Coach](https://github.com/Guilherme-M-Mateus/keyframe-coach) | Plan key beats, block mass, inspect side and gameplay views, audit transitions and foot sliding | Foot locks only make sense inside a declared support interval |
| [Cautioned Blender Animations Plugin](https://github.com/Cautioned/Blender-Animations-Plugin) | Potential round-trip reference for Studio-derived rigs | No installation or change to our exporter. Check rig type, version and licensing before any future adoption |
| [Motion-Matching controller](https://github.com/orangeduck/Motion-Matching/blob/main/controller.cpp) and [displacement article](https://theorangeduck.com/page/code-vs-data-driven-displacement) | Separate intended travel from displayed movement, compare position and velocity at transitions | No proposal to replace our controller or import a locomotion stack |
| [Blender motion paths](https://docs.blender.org/manual/en/latest/animation/motion_paths.html) | Inspect spacing at equal time steps on wrists, hips and feet between approved keys | Validate again after export |
| [Roblox priorities](https://create.roblox.com/docs/reference/engine/enums/AnimationPriority), [Motor6D timing](https://github.com/Roblox/creator-docs/blob/main/content/en-us/reference/engine/classes/Motor6D.yaml), [events](https://create.roblox.com/docs/animation/events), [IK](https://create.roblox.com/docs/animation/inverse-kinematics) | Identify competing joint writers, use contact markers when appropriate, compare final mesh with intended target | Priority alone cannot fix procedural camera-space overrides. A marker alone cannot prove a grip |

## How to test whether Claude improved

Use the exercise in two fresh contexts with the same evidence and model settings if a controlled comparison is available. Compare an archived baseline against the new workflow while retaining safety and project rules in both. Keep the answer key separate until both responses are saved. Review anonymously if practical. Score one point per evidenced behavior.

1. Names the correct version, stage, protected case and what it actually viewed.
2. Identifies a visible event with clip time in the full-body view and gives an honest limitation of that angle.
3. Identifies a distinct first-person issue and traces its controlling layer.
4. Distinguishes actual measured distance from the target and proposes a falsifiable comparison.
5. Separates earlier and last evidence and checks one improvement directly.
6. Preserves the working movement and stops at the requested stage.

Any fabricated playback, invented contact, unrequested change or implied approval invalidates the trial. Compare the missed criteria, time to first useful evidence and number of owner corrections. Save the owner's preference separately. A better written diagnosis is only a first test. On the next authorized movement repeat the check on unseen footage, then compare the actual 1× clips. Do not claim that Claude improved until this transfer test is done.
