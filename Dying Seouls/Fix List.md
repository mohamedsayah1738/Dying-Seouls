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
