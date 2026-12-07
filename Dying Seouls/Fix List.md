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
- The dark panels on the sidewalk (screenshot) were not found by the check. Mohamed to point out where they are.
- West and Nuha blocks (hidden) not swept yet.
