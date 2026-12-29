# Character Animation — Rig Labeling and Debug Standard
27 Dec 2026 · [[Parkour Animation Development Standard]] · [[Working Rules]] · [[Sliding — Reference, Animation and Testing]]

**Status:** Built and tested in the slide test copy and in Blender. Waiting for Mohamed's visual review. Not in the main game, not in the original Movement Lab.

**Rule:** every animation job uses this, for player, zombies, weapons and first person. Mohamed should not have to ask for it. Reference video: https://www.tiktok.com/@renzoku_dev/video/7722861733089512743

## Labeled working avatar by default · movement library v2

For animation creation, correction and technical demos, use the labeled Robloxian 2.0 review rig from the first pose onward. This supersedes the earlier optional demo and labels-off startup guidance for working sessions. The plain dressed avatar alone is insufficient. Keep the actual R15 dimensions, native joint names, hierarchy and mesh. Hide obscuring clothing, hair and accessories locally for the diagnostic view. Never replace the player's live avatar.

Use ~/Documents/DyingSeouls/ParkourAnim/00_AnimationDebug/DS_Robloxian20_AnimationDebug.blend and AnimationDebug.rbxmx. Follow Character Animation — Rig Labeling and Debug Standard. Reuse the existing debug layer. Check the current binding map before touching keys. In the isolated working copy, enable the review preset on entry and after Play or respawn. If the shipped layer starts off, explicitly turn it on before each review. No changes to global Studio preferences. An audit may toggle an existing display but must never install or edit one.

Always use character-left blue, character-right orange, neutral center, with text readable in grayscale. Mark HEAD, CHEST, PELVIS, ROOT, local FRONT and travel direction. Label both sides from shoulder, upper arm, elbow, forearm, wrist and hand through hip, thigh, knee, shin, ankle and foot. Use explicit L-KNEE, R-KNEE, L-FOOT and R-FOOT tags. Locate joints at actual pivots. Tag PALM, THUMB side, HEEL, SOLE and TOE. Distinguish FP and TP limbs. Stagger callouts or split views so tags never mask critical contact. If a joint is only a dot, add readable L/R callouts in the isolated review layer. No new bones for labels.

Before posing, verify a left-hand reach and right-knee lift in front and rear views. Supply a legible labeled proof in Blender and Studio for new work. Include a labeled normal-speed technical demo for animated work, then a separate clean comparison of the same motion with the diagnostic overlay disabled. Check the actual window capture because quick capture can omit labels. No diagnostics in clean footage, exports, replication, collision, ray tests or gameplay. Return the working view to labels on. If unavailable, report missing proof and do not substitute the unmarked avatar for technical sign-off.

## Colors
Left and right are always the character's own, from any camera angle. Blue is left, orange is right, grey is the middle.

| Part | Hex | Tag |
|---|---|---|
| Head | #F2F2F2 | HEAD |
| UpperTorso | #A7B0BC | CHEST |
| LowerTorso | #596574 | PELVIS |
| LeftUpperArm / LeftLowerArm / LeftHand | #2563EB / #38A3FF / #80DAFF | L-UA / L-FA / L-HAND |
| RightUpperArm / RightLowerArm / RightHand | #E85D04 / #FF8C24 / #FFBF69 | R-UA / R-FA / R-HAND |
| LeftUpperLeg / LeftLowerLeg / LeftFoot | #1D4ED8 / #289BFF / #70D6FF | L-THIGH / L-SHIN / L-FOOT |
| RightUpperLeg / RightLowerLeg / RightFoot | #D9480F / #FF851B / #FFD08A | R-THIGH / R-SHIN / R-FOOT |

With First-Person Debug on, tags start with FP- (first person copy) or TP- (real body).

## Letters on the body
- F front, B back, L left-facing, R right-facing, U upper, D lower. The arrow beside L or R points to the front of that part.
- Hands: PALM, BACK, WRIST, TIP, THUMB, and T with an arrow to the thumb side.
- Feet: TOE, HEEL, SOLE, and an arrow to the front.
- They turn with the part. The boxed name tags face the camera.
- The 2.0 hand has no separate thumb. THUMB marks the front edge of the hand when the arm hangs down (read from the shape, not given by Roblox).

## Joints and contact
| Color | Meaning |
|---|---|
| Yellow | Joint |
| White line | Bone |
| Purple | Root position and forward direction |
| Green | Touches the floor and is meant to |
| White ball | Touches, but nobody said it should |
| Red | Through the floor, or a joint pulled apart |
| Grey | In the air, with the distance |

- Distance is from the real mesh shape to the floor, not the bounding box. Touching is within 0.03 studs.
- Green needs the ContactIntent attribute on the character model, like "L-HEEL,HIP,R-HAND".
- Angles are the turn from the rest pose, in the parent part's axes. Bend is between the two long axes, twist is around the child's long axis. A bent joint is not marked as bad.

## Studio
Place: ParkourAnim\02_Slide\05_TestPlace\DyingSeouls_MovementLab_Slide01_Test.rbxl
Code: ReplicatedStorage > Development > AnimationDebug, and StarterPlayerScripts > AnimationDebugClient.
To use it in another test copy, insert ParkourAnim\00_AnimationDebug\AnimationDebug.rbxmx and move the folder and the script to those two places.

| Key | Does |
|---|---|
| L | Open or close the panel |
| F6 | Character colors |
| T | Body labels |
| Y | Direction markings |
| U | Joint markers |
| B | Contact markers |
| X | Joint info (pick the joint with < and >) |
| Z | Normal appearance |

Skeleton and First-Person Debug are buttons in the panel.

Why not the suggested keys: F7 and F8 start test sessions in Studio, F9 is the console, and Shift is sprint, so Shift + F6 would fire while running.

- Studio only. The original layer starts off. Turn on the labeled preset before working and verify it after respawn.
- Still figures: DebugRig.new(model, {parent = workspace}), then rig:set("colors", true) and rig:update().
- Taking pictures: Studio's quick capture leaves out name tags, joint balls and contact numbers. Photograph the Studio window instead.

## Blender
File: ParkourAnim\00_AnimationDebug\DS_Robloxian20_AnimationDebug.blend. 1 unit is 1 stud, the character faces +Y.
- The body is exported from the test place: his real 2.0 meshes, sizes and clothes. Hair and accessories are not in it.
- The skeleton uses the game's part names, parents and joint positions.
- Numbered collections switch each layer. For buttons, run DS_toggles.py in the Text Editor, then press N and open the DS Debug tab.
- Timeline: rest pose at 0, S01 at 10 up to S12 at 120, the old slide at 130.
- Export with DS_export_clean.py. It takes only the character and the skeleton.

## Review sheets (27 Dec)
![[Sheet 1 - Character orientation.jpg]]
![[Sheet 2 - Joints and contact.jpg]]
![[Sheet 3 - Slide pose comparison.jpg]]
![[Sheet 4 - First person.jpg]]

## Workflow for every animation
1. Study the reference movement.
2. Find the supporting limbs and contact points.
3. Build or check poses on the labeled rig.
4. Check direction, joints and real mesh contact.
5. Check the same poses with the normal look.
6. Animate.
7. Watch it with the labels on.
8. Watch it with the labels off.
9. Test first and third person.
10. Show normal-speed footage for approval.

Require both a labeled technical demo and a separate clean check of the same rig. Check physical mesh contact with markers hidden. The owner decides visual approval.

## Tests (27 Dec)
- 73 scripts in the original lab, 73 identical in the test copy. Only the debug files and the slide pose files are new.
- Layer on or off: same body mass, same parts, same item count. 109 debug parts, none solid, touchable or findable by rays. 400 rays through them, 0 hits.
- Blender export with and without the layer: the GLB files are identical, and the FBX has the same animation, meshes and names.
- The Blender body matches the Studio parts to about 0.02 to 0.05 studs in a picture comparison.
- Keys L, F6, T, Y, U, B, X, Z and the panel buttons tried in a play test.

## Not checked
- Slide distance with the layer on and off. Studio ran at about 10 frames per second, too rough to compare.
- Other avatars, multiplayer, and vault, climb or hang with the layer on.

## Remove it
Delete the AnimationDebug folder and AnimationDebugClient. Nothing else refers to them.
