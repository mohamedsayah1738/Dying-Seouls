---
tags: [map, fixes]
---
# Fix list (things to change later)

Found while walking the Seochon pilot block in Blender. Not fixed yet; do these in a batch later. See [[Map]].

## Objects stuck inside structures (Nov 30 2026)
- **Parked cars clip into street trees and tree pits.** A black car sits right through a ginkgo trunk and its metal tree-pit grate.
  ![[fix_car_in_tree.png]]
- **Parked cars clip into buildings and shopfronts.** A car is pushed into a storefront and canopy, and dark flat panels stand on the sidewalk in the way.
  ![[fix_car_in_building.png]]
- **Fix when we get to it:** the car placer and prop placer need a clearance check against trees, tree pits, poles, building footprints, canopies, steps and doors before placing anything. Then sweep the whole pilot, west and Nuha blocks for any other clipping (trash, poles, mirrors, gutters).
- The cars are also still the boxy code-built ones, and they get replaced later anyway (cars are planned for later).

## Done (Dec 6), pilot block only
- Backup first: G:\SeoulTextures\Blender\DyingSeouls_Models_backup_before_fixlist.blend
- Clearance check (real mesh overlap) run on the visible pilot block.
- Cars moved clear of buildings, the ginkgo, poles, mirrors and trash: Car.007, 010, 011, 013, 015, 027, 029, 030. Car.007 was boxed in, so it moved about 4 m and turned 60 degrees.
- Mirrors 016 and 028 pulled out of walls, now flush against them.
- 13 trash props pushed out of buildings.
- All 60 cars and trash props were sunk 0.1 to 0.7 studs into the ground; now sitting on it.

## Still open
- Pole.026: its trunk is inside building B307148967. Not moved, because the overhead wires are one mesh and would no longer line up.
- 15 street tree canopies and 22 pole crossarms touch building walls (trunks are fine).

## Done (Dec 7)
- Backup: G:\SeoulTextures\Blender\DyingSeouls_Models_backup_before_panels.blend
- Dark sidewalk panels found: they were the dark fake-interior walls (D_RoomDark) of shopfronts, poking out of buildings onto the ground. Removed 81 stray panels across 31 pilot buildings and 9 across 5 west/Nuha buildings. Checked visually.
- West block: 3 trash props moved out of buildings, 2 street trees (064, 068) moved out, 39 props grounded.
- Nuha block: 2 trash props moved out, 32 props grounded. No mirrors or trees stuck.
- West and Nuha blocks hidden again afterwards (for speed).

## Still open
- Pole.026 trunk inside a building (wires would break if moved).
- Some tree canopies and pole arms touch walls (minor).

## Wires (Dec 7)
- Backup: G:\SeoulTextures\Blender\DyingSeouls_Models_backup_before_wires.blend
- Mohamed's rule: no telephone or power wires may pass through walls.
- Checked every wire span in all three blocks against buildings, the market roof and the new water tanks.
- Removed the 82 spans that passed through something: 51 pilot, 16 Nuha, 15 west. Re-check found 0 left.
- Wires that end on a wall (house connections) were kept.

## Roblox fixes (Dec 8, Testing place)
- **Walking into buildings.** Most windows were real holes in the building walls.
  - Added 14,453 dark window blockers (workspace.Seochon_WindowBlockers). They block you and look like dark rooms.
  - Vaults and thin-ledge climbs now check your whole body fits on the way over.
- **Floating dark window panels.** The merged RoomDark meshes stuck out of some walls. Moved to ServerStorage.Backup_MergedRoomDark.
- **Floating black grid by the spawn.** This was TestArea.Grid, left floating once the Baseplate was gone. The whole TestArea folder is now in ServerStorage.

## Still open (Dec 8)
- Doors and open shopfronts may still let you walk into buildings. Only windows are blocked.
- Mohamed saw something sticking out of a building corner (a slanted box at ground level). Not found yet; show it in Play mode.

## Map clearance scan (Dec 10, Roblox Testing place)
Scanned all 858 props, parkour pieces and kits, and all 628 buildings, for things inside each other, floating or sunk.

### Done
- Trash piles and street mirrors pushed out of poles, trees, other mirrors and walls. 28 of the 31 worst ones are clear. A fix script was still running when we stopped.
- Saved as place version 55.

### Still to fix (next session)
- **West and Nuha blocks overlap.** Where they meet (around x -1050 to -1180), about 40 building pairs sit deep inside each other: a West building and a Nuha building on the same land.
  - Needs a decision on which one to keep in each pair (big change, do it in Blender too).
  - A few West pairs also overlap: B-62/B-63/B-64, B-17/B-56, B-35/B-4.
  - Two West/Pilot border pairs overlap too: B-3/B307149028 and B-10/B307148985.
- **Market canopy:** cuts about 5 studs into 11 pilot buildings.
  - Poles 048 to 052 go up through the canopy.
  - The shop kit (D_Shop_Body, D_Shop_Facade, signs, D_Tree_Ginkgo) overlaps building B306346771 and the canopy.
  - Check by eye.
- **Pole trunks inside buildings:** Pole.026 (pilot), Pole.116 and Pole.141 (Nuha). Moving them breaks the wires.
- **Pole crossarms into walls:** about 45 poles, 0.4 to 3.5 studs.
- **Tree canopies into walls:** about 40 trees, up to 4 studs.
- **Rooftop planks:** pilot planks 1, 5, 8, 11 sink about 3 studs into roof edges or parapets. Check by eye.
- **Water tank stands:**
  - 5 in West/Nuha float 0.5 to 3 studs above the roof.
  - 4 in pilot (1, 7, 9, 10) cut into parapets.
- **Into walls:**
  - Scaffolds (6) go 1.2 to 1.6 studs in.
  - Outside stairs (12) go 0.9 to 1.6 studs in.
- **Rooftop red X flags:** concrete bases sink into roofs (4 flags).
- **Checkpoint cones:** overlap the oil drums slightly (3 checkpoints).
- Poles and trees are set about 1 stud into the ground. That's normal, so left as is.
- **Studio's viewport came back plain white in screenshots this session**, so nothing was checked by eye yet. Do a visual pass first next time.

## Map fixes done (Dec 12)
Backups:
- Blender: DyingSeouls_Models_backup_before_overlap.blend
- Studio: everything removed is in ServerStorage.Backup_RemovedBuildings and Backup_MergedPreOverlap

### West/Nuha overlap
- Rule (Mohamed): keep the bigger building in each clashing pair.
- **Buildings removed:** 35, every pair that sat 6+ studs inside another. Mostly at the West/Nuha border, plus a few inside West and at the West/Pilot border.
  - Blender: moved to REMOVED_Duplicates.
  - Studio: moved to the backup folder.
- **Their windows and AC units removed:** 765.
  - The merged window/AC meshes were cut in Blender, re-uploaded (Merged_Overlap_1 to 13) and swapped in Studio.
  - 154 merged pieces were updated; 13 merged pieces were left empty and removed.
- **Also removed with those buildings:**
  - 646 window blockers and 882 ledges.
  - 2 parkour entries (a stair plus its AC climb), 2 planks, 4 red markers.
  - 2 water tanks floating with nothing under them.
- **Re-scan:** no building now sits 6+ studs inside another.

### Other fixes
- **Pilot shop kit removed:** the big blank D_Shop_Body box plus its facade, signs and kit tree (D_*) were sitting on top of the real market buildings. Now in the backup folder.
- **Water tanks:** 5 floating ones dropped onto their roofs (0.5 to 3 studs).
- **Scaffolds:** 6 pulled 1.5 studs out of walls.
- **Checkpoints:** cones and oil drums no longer overlap.
- **Poles:** 026, 116 and 141 moved out of buildings. 116 moved 5 studs, so its wires may not meet it exactly.
- **Trash and mirrors:** pushed out of poles, trees and walls.
- **Window blockers re-seated:** 13,449 now sit flat on the wall. 1,994 that were on solid wall or had no wall were moved to the backup folder (Backup_OrphanBlockers2).
- **Shop interiors sticking out:** on 44 buildings the dark shop room, floor and ceiling went past the front wall, so street corners showed open, slanted boxes. Trimmed in Blender to fit inside the walls (backup: DyingSeouls_Models_backup_before_interiors.blend), re-uploaded (Interior_Fix) and swapped in Studio. Old pieces are in ServerStorage.Backup_InteriorsPreFix. Saved as version 71.
- **Shop interiors, second pass:** buildings with notched or cut corners still had the interior poking into the notch. Cut the interiors along the real wall lines on 100 buildings (backup: DyingSeouls_Models_backup_before_interiors2.blend), uploaded as Interior_Fix2, swapped 300 pieces. Old pieces: ServerStorage.Backup_InteriorsPreFix2.
- **Interior pieces render fidelity:** set to Precise. On Automatic, Roblox's lower-detail versions filled the cut-out holes back in, which also made the floating sheets. Saved as version 72.

### Map fixes (Dec 12, evening)
- **Shop interiors, third pass:** 37 more buildings had bits of the dark shop room outside the walls (one was a loose dark box in an alley). Trimmed and swapped (Interior_Fix3). Old pieces: ServerStorage.Backup_InteriorsPreFix3. Blender backup: DyingSeouls_Models_backup_before_interiors3.blend.
- **West / Nuha border strip (x about -1186 to -1060):** both districts had been built over the same strip. West sits on the terrain; Nuha's ground sat about 20 studs higher and cut through the West buildings. Mohamed chose to keep West.
  - 10 Nuha buildings moved to ServerStorage.Backup_StripFix: V3_B1569925263, V3_B-19.001, V3_B-72.001, V3_B-5.001, V3_B1569925262, V3_B-4.001, V3_B-6.001, V3_B-189, V3_B-87.001, V3_B-93.001.
  - Also moved there: 25 Nuha poles, trash and mirrors in the strip; 478 window blockers and ledges left with nothing to sit on; the empty V3_Ground_yard.002; the old Nuha wires (two parts, now one).
  - Nuha ground, gutters and wires cut at x = -1186 (Strip_Fix_2). Nuha windows and AC units in the strip cut out of the merged meshes (Strip_Fix_1 and Strip_Fix_3).
  - New concrete retaining wall along the cut (Workspace.Seochon_RetainingWall, 280 sections plus 4 caps over the holes left by removed buildings). Up to about 27 studs tall where the hill is steepest.
  - Blender backups: DyingSeouls_Models_backup_before_trim.blend, DyingSeouls_Models_backup_before_strip.blend.
- **V3_B-16 trimmed** where it sat 1 stud inside V3_B-17.
- Saved as version 77.

### Terrace rebuild, session 1: West test block (Dec 13)
- **Cause found:** West buildings sit on the real terrain, but West's ground mesh sat 8 to 16 studs above it, so on the hill the ground ran through the ground floors (up to 24 studs on the uphill side).
- **Test block:** Blender x -1010 to -790, y 430 to 610 (Roblox z -430 to -610). 12 buildings, including V3_B-83, V3_B-84, V3_B1148251602 and V3_B1148251607.
  - Ground set onto the real terrain (+0.3). Long edges subdivided so it follows the slope. Blends back to the old height over 40 studs around the block.
  - Ground removed inside building footprints where it was more than 1 stud above the floor.
  - Gutters, wires, 6 poles/trash and 1 parkour vault lowered with the ground.
  - V3_B-114 raised 5.1 and V3_B-123 raised 5.8 so their ground floors meet the street. Their windows, AC units, blockers and ledges moved with them.
  - Result: no building floats; uphill sides are buried 5 to 13 studs as half-basements (was up to 24).
- Old pieces: ServerStorage.Backup_TB1. Blender backup: DyingSeouls_Models_backup_before_terrace.blend. Saved as version 83.
- **Not covered yet:** the rest of West (including the area by the border wall), Nuha (about 19 studs too high everywhere), Pilot.

- **Update Dec 13:** the "not covered yet" areas are now done (see below).

## Terrain fix, whole city (Dec 13)
- **West (version 86):** all West ground set onto the real terrain (+0.3). Ground removed inside buildings. 10 buildings nudged so floors meet the street (V3_B-114 back down 5.1). 76 Roblox items and 68 poles/trash/trees lowered with the ground. Old pieces: ServerStorage.Backup_CityA.
- **Nuha (version 87):** Nuha was 10 to 70 studs too high. All 223 Nuha buildings lowered onto the terrain (median 25 studs), with their windows, AC units, blockers (12,176 parts) and ledges. Nuha ground, gutters, wires and stairs rebuilt on the terrain. 60 poles/trash/mirrors and 50 parkour, encounter and route items lowered with them.
  - Seochon_RetainingWall and V3_Stairs_Nuha2 are no longer needed: moved to ServerStorage.Backup_NuhaB with the old pieces.
  - Uphill sides of buildings are buried as half-basements (up to 13 studs). No building floats.
- Blender backups: _before_cityterrain.blend (West), _before_nuhalower.blend (Nuha).
- **Still to check:** the Pilot/West and West/Nuha borders by eye.

### Checked, left as is
- **Outside stairs touch the wall:** that's intended. Moving them broke the climb to the AC units.
- **Rooftop red X flags and checkpoint flags:** look fine. Only the ropes touch walls.
- **Planks between roofs:** rest on the parapets correctly.
- **Market canopy:** joins into the buildings about 5 studs, by design.

### Still open
- **Buildings cutting into neighbours:** re-checked Dec 12. Only touches of half a stud or less are left (shared walls), plus the market canopy joins, which are on purpose.
- **Tree canopies into walls:** about 40.
- **Pole crossarms into walls:** about 45. Moving them breaks the wires.
- **Trash.090 (Nuha):** couldn't find a clear spot.

- [ ] [[Parkour support audit - 2026-12-16]] · Start with Pilot 060 and 081. Inspect other flagged wall attachments and plank ends before expansion.

- [[Pilot support repairs - 2026-12-16]] · Pilot refit, six crossings and three full climbs tested. Partial wall readings and doorway access remain for review.


## Deferred map polish · 2026-12-16
- [ ] Seat plank ends flush on visible rooftops. Check from below and sideways for floating edges even where crossing tests pass.
- [ ] Simplify telephone wire routes. Remove unnecessary spans, sharp bends and window or building intersections. Add poles only where needed to support natural spans. Keep poles and crossarms clear of buildings, windows and traversal paths. Check from street and rooftop views.
## Visual fit follow-up · 2026-12-16
Deferred by user. Preserve manual placements. The four screenshots identify symptoms, with exact locations still unconfirmed. See [[Pilot fit and street test 175]].
- [ ] Images 1, 2 and 4. Check the whole ramp, including underside, beams and posts, for clipping through roof edges and parapets. Seat both ends flush and keep the span clear of walls.
- [ ] Image 3. Check AC cages, cases, top boards and supports against projecting walls, trim and window openings. Attach to solid surfaces without embedding or floating.
- [ ] User reports windows protruding, missing or misaligned. Match each pane and frame to its intended opening before positioning nearby obstacles.
- [ ] Apply to all new props. Review from both sides, below and above. Record visible fit separately from collision checks and route playtests.
