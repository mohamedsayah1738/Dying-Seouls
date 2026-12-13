# DL1 Movement Numbers

Real values read from Mohamed's own copy of Dying Light 1 (DW\Data0.pak, read only, nothing changed).
Sources inside the pak: data/skills/default_levels.xml (player stats), common_skills.xml (skills), animscripts m_fpp_nm_climb.scr and m_fpp_nm_jump.scr (animation timings).
DL1 units are metres. Studs = metres x 3.1.
Reference only, for tuning our own parkour. Don't copy the files into the game.

## Speeds
| Move | DL1 (m/s) | Studs/s |
|---|---|---|
| Walk/run forward | 3.5 | 10.9 |
| Backward | 2.5 | 7.8 |
| Strafe | 2.5 | 7.8 |
| Sprint | 6.0 | 18.6 |
| Crouch (all directions) | 1.5 | 4.7 |
| Dodge | 9.0 | 27.9 |
| Swim / swim sprint | 1.5 / 2.0 | 4.7 / 6.2 |
| Zipline | 9 to 15 | 27.9 to 46.5 |

- Acceleration 40 m/s² (124 studs/s²); stopping (deceleration) 40 m/s². Starting and stopping are almost instant.
- Sprint acceleration 10 m/s² (31 studs/s²): sprint builds up over about half a second.
- Crouch: acceleration 4, deceleration 10.
- Minimum move speed 0.5 m/s (1.6 studs/s).
- When sprinting, FOV widens by 4.5 degrees.
- For comparison, Roblox's default WalkSpeed is 16, faster than DL1's normal run.

## Jumping
- Jump height: 1.01 m = 3.1 studs (the tutorial uses 0.9 m = 2.8 studs).
- Air control factor: 0.22 (you can only steer a little in the air).
- Jump costs 0.1 stamina.
- Wall run (skill) lets you run up a wall 1.8 m = 5.6 studs.
- Wall jump back: 0.8 m high (2.5 studs) at 3 m/s (9.3 studs/s). Up to 2 wall jumps in a row.
- Extra gravity on wall run 9.5, on wall stick 15.

## Falling
| Height | DL1 (m) | Studs |
|---|---|---|
| Fall starts hurting | 6.5 | 20.2 |
| Fall kills (no roll) | 12 | 37.2 |
| Fall kills (rolled/landed well) | 17 | 52.7 |
| Safe Landing II skill adds | +3.3 | +10.2 |
| Fall damping (roll) works up to | 9 | 27.9 |
| Auto respawn if falling | 150 | 465 |

- Crouch timing window to soften a landing: 1.0 s.

## Stamina
- Max 1.0. Regenerates 1.5 per second after a 2.5 s pause (4 s if fully empty).
- Sprint drains 0.1 per second. Tackle costs 0.4. Kick costs 0.
- When stamina is critical, sprint and look turning slow down.

## Moves unlocked by skills
- Slide (skill). Cooldown 0.5 s (2.0 s in the tutorial).
- Vault over (JumpOver) is OFF at the start and unlocks with the first agility skill. Jump on top of low things is ON from the start.
- Jump over zombie, tackle, drop kick, leg breaker slide, wall run: all skills.

## Animation timings (30 fps)
| Move | Time |
|---|---|
| Climb up a ledge from the ground (no hang) | 0.27 s start + 1.53 to 1.73 s |
| Short climb version | 0.25 s + 0.72 s |
| Full climb from bottom with hang | 0.33 s + 2.0 to 2.23 s |
| Edge grab then climb | 0.3 s + 1.5 to 2.5 s |
| Vault over low obstacle | 1.17 s |
| Jump onto low ledge | 0.5 s |
| Jump start while moving | 1.0 s |
| Slide down a slope | 1.83 s |
| Dodge left/right | 0.67 to 0.75 s |
| Dodge back | 1.0 s |
| Wall run side | 0.17 s start + 0.4 s |
| Wall jump | 0.57 to 1.17 s |

- Climbs play an edge-grab sound plus a grunt voice line at the start.

## Not in the files
- The max climb height and vault height are not stored as numbers. DL1's "natural movement" engine code finds ledges at runtime.
- Common estimate from play: you can grab ledges around 2.5 to 3 m above your feet. That's an estimate, not from the files.

## Roblox tuning update
The tables above are reference values. Testing moved from 30.4 to 76 studs/s² on Dec 8 because the original jump felt floaty. See [[Parkour System]] for the later settings.

## Original Roblox decisions
- Gravity (decided Nov 30): Option A. Set Workspace gravity near 30.4 studs/s² (real gravity, 9.81 x 3.1), with a jump height of about 3.1 studs. This gives DL1's longer air time.
  - Done Dec 8 in the Testing place (ParkourServer sets it). See [[Parkour System]].
- The new parkour code (Dec 8) uses these values. See [[Parkour System]].
