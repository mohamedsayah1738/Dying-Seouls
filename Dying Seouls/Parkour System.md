# Parkour System

Built Dec 8 in the Roblox Testing place. First person, based on [[DL1 Movement Numbers]].

## Studio integration · 13 December 2026

DYINGSEOULS place 135913109393772, Team Create version 81, saved without publishing. MovementAnimations selects 11 embedded sequences in ReplicatedStorage.Parkour.MovementClips. PosePlayer samples the joints on PreSimulation. ParkourMotionRelay and ParkourObservers carry cosmetic state to other clients. Four superseded clips are in ServerStorage.PreFootingClips. [Script snapshot](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Studio_v81).

Crouch speed is 5.405 studs/s. V toggles third person. The vault follows a continuous arc with a left hand target. The jump uses vertical velocity and a two-foot landing. All 11 states triggered on a test floor, low barrier and tagged ledge in Play. Test other players, real map surfaces and avatar proportions before release. No persistent animation IDs were needed or created.

## Earlier testing update · 13 December 2026
- The Dec 8 sections below are a development log. Later entries supersede the early values. The last test used gravity 76 studs/s², jump height 3.1 studs, crouch speed 4.7 studs/s and slide time 0.9 seconds. The fitted sprint was staged at 13.5 studs/s. Check ReplicatedStorage.Parkour.Config before tuning.
- While hanging, A/D moves sideways, Space pulls up or reaches higher, and S or C drops. W was removed from pull-up to avoid automatic climbing.
- ReplicatedStorage.Parkour.MovementClips holds the local sequences. StarterPlayer.StarterCharacterScripts.MovementAnimations selects them for ParkourClient. The last test used Studio-local clip registration. See [[Animation Plan]] before replacing clips.
- Dec 8 ledge and window counts predate the Dec 12 removals in [[Fix List]]. Recount in Testing when exact totals matter.

## Scripts
- ReplicatedStorage.Parkour.Config: all the numbers in one place.
- StarterPlayer.StarterCharacterScripts.ParkourClient: movement, parkour, camera, stamina bar.
- ServerScriptService.ParkourServer: applies gravity from Config, fall damage, the ParkourMove collision group.

## Controls
- Move: WASD. Walk 10.9, back and strafe 7.8 studs/s.
- Sprint: hold Shift. 18.6 studs/s, builds up over about half a second, uses stamina.
- Space near an obstacle: vault, climb, or jump and grab. Only when Space is pressed, never automatic.
- Crouch: C or Ctrl. While sprinting it slides.
- Hanging: A/D to shimmy, Space to pull up, S or C to drop.
- Landing roll: press C up to 1 second before landing from 8 studs or more.
- Phone and controller buttons for Sprint and Crouch are added.

## Moves
- Vault: obstacles 1.2 to 4.2 studs high and up to 3.6 deep, keeps your speed.
- Climb: ledges up to 9.3 studs from the feet. Jump and grab up to 11.8.
- Thin edges (parapets, slanted roof edges, gate tops): climb over and drop on the other side.
- Ledge grab in the air: edges 3.5 to 8.5 studs above the feet when moving at a wall.
- Looks to the sides for the next hold (the AC unit columns zigzag).
- Checks there is room to stand before climbing, so you can't end up inside a wall.
- Roblox's own ladder climbing is turned off.

## Damage and stamina
- Fall damage from 20.2 studs, lethal at 37.2. With a roll: none up to 27.9, lethal at 52.7.
- Stamina: sprint 0.1/s, jump 0.1, climb 0.05. Refills 1.5/s after 2.5 s (4 s if empty).

## Camera
- Locked first person, head bob, landing dip, sprint FOV +4.5, roll spin.
- 21 Dec 2026: first person sprint camera and arms replaced by V5 (FOV 80, no sprint FOV kick). See [[First person camera V5 - integration]].

## Obstacle changes for it
- AC units: the pipes and wall streaks no longer collide, so the AC columns can be climbed.

## Tested (Dec 8)
- Vault over a jersey barrier.
- Pilot stair and 4 AC units to the roof, over the slanted roof edge.
- West stair with 7 AC units to the roof.
- Ledge grab, shimmy, pull up.
- Fall damage, landing roll, slide.

## Dec 8 update
- Everyone spawns with the Roblox 2.0 body (R15), keeping their own clothes (ServerScriptService.AvatarSetup).
- Your own body, arms and legs show in first person (FirstPersonBody script). Camera sits 1.1 studs forward.
- Most windows were real holes in the building walls. Added 14,453 dark window blockers (Seochon_WindowBlockers) that block and look like dark rooms. The old floating dark window planes are in ServerStorage.Backup_MergedRoomDark.
- Vaults and thin-ledge climbs now check the body fits the whole way, so you can't vault through a window into a building.

## Ledge system (Dec 8)
- Every hangable edge in the map is baked into workspace.Seochon_Ledges: 18,751 ledges, IDs L00001 to L18751 (rebaked Dec 8: removed fake ledges where a wall just carries on up, joined broken pieces).
- Each ledge is an invisible part tagged "Ledge" with attributes:
  - LedgeId
  - Length (studs)
  - ClimbUp (true if there's room to stand on top, 4,873 of them)
  - LinkA / LinkB (the ledge that carries on at each end, for shimmying around)
- The part's front face points away from the wall.
- Found from the mesh shapes of every building and prop: a flat top meeting a wall below, with room for hands on top and the body hanging in front.
- The model is set to Persistent so it never streams out.
- To see them in Studio: select Seochon_Ledges and set the parts' Transparency to 0.
- Hanging uses these ledges:
  - Hold Space while falling or jumping at a ledge: grab it. Walking off something never grabs on its own.
  - Space under a ledge too high to climb: jump up and hang.
  - A/D: shimmy, carrying on to the linked ledge.
  - Space: pull up if there's room, otherwise reach to the next ledge above. W no longer pulls up (it was climbing on its own).
  - Shimmy carries on past the end of a saved ledge if the real wall edge keeps going.
  - S or C: drop.

## Gravity (Dec 8)
- Changed from 30.4 (real) to 76 (2.5x real). Real gravity felt floaty. Set in ReplicatedStorage.Parkour.Config.

## Map fix (Dec 8)
- The floating black grid by the spawn was TestArea.Grid. TestArea is now in ServerStorage.

## Open on Dec 8
- Jumping from one ledge to another (sideways, backwards, up to a sign). Planned next.
- No climb or vault animations yet, only walk and run (see [[Animation Plan]]).
- No sounds.
- Not tested with other players watching.

- [[Last Sunrise - movement reference]] · First-person gameplay study, 2026-12-17
