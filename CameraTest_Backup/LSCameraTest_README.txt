LSCameraTest - backup (21 Dec 2026)

Test place: C:\Users\digit\Documents\DyingSeouls\DYINGSEOULS_CameraTest.rbxl
(local copy of DYINGSEOULS, not the Team Create place)

Script: StarterPlayer > StarterPlayerScripts > LSCameraTest (LocalScript)
Test area: Workspace > LSTestField (ground at Y=1000, marks, far buildings, brick walls at X=-9 and X=9)
Lighting in the copy: ClockTime 13, fog off, Atmosphere density 0

Keys in the playtest:
  K      V1 (previous) -> V2 (revised) -> V3 (stride-locked shake) -> V4 -> V5; starts on V5
  J      V5 only: V5 arms on/off (off = V4 arms)
  O      new camera on/off (off = the game's normal camera)
  [ ]    shake size (starts x0.7)
  - =    shake pivot (starts 0 = centre)
  Shift+W sprint, A/D strafe lean

Stamina is unlimited in this test (set by the script at runtime, Config is not edited).
Not changed: ParkourClient, Sprint09, PosePlayer, FirstPersonBody, Config, CameraModeToggle.

To restore: paste LSCameraTest.client.lua into a LocalScript named LSCameraTest
in StarterPlayer > StarterPlayerScripts.

V3 (21 Dec, afternoon): V2 + the shake driven by the stride instead of a free 3.64/s timer.
  Measured in 1221.mp4 0:05-0:14: the shake is locked to the stride (5 waves every 2 strides),
  pitch and roll about the same size, roll about 103 deg behind pitch, no impact/recovery shape above noise.
  Our V3 recording measured the same way: 3.67/s, pitch 0.25, roll 0.42, roll 91 deg behind
  (Last Sunrise: 3.63/s, pitch 0.26, roll 0.38, roll 104 deg behind).
LSCameraTest_V2_backup.client.lua = the exact V2 script from before V3.

V4: V3 with shake roll 0.28 and pitch 0.32 (same phases, same stride, everything else the same).
  Measured from our recording: 3.67/s, pitch 0.33, roll 0.25, roll 96 deg behind pitch.

V5: V4 with shake pitch 0.40 and roll 0.28, plus smaller arms that show for less of the stride (J switches the arm change).
  Measured from our recording: 3.67/s, up/down 2.29 px at 540p (0.41 deg), roll 0.250 deg, roll 99 deg behind pitch.
  Shake after stopping: under 0.01 deg. Hands visible 21-22% of the time while sprinting (V4: 27%).
  The exact V4 script is LSCameraTest_V4_backup.client.lua, and a disabled copy is in ServerStorage in the place.
