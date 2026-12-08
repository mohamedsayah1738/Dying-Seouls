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
