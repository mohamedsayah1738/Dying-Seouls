# Parkour Obstacle Plan

Approved Dec 6. Building starts Dec 7.
Sizes come from [[DL1 Movement Numbers]] (3.1 studs per metre).

## Sizes (approved)
- Vault obstacles: about 1 m (3 studs).
- Climbable ledges: up to about 2.5 to 3 m (8 to 9 studs).
- Jump: about 1 m high (3.1 studs). Testing later moved to 76 studs/s². See [[Parkour System]].
- Rooftop gaps: jumpable at sprint (to be tuned in Roblox).
- Safe fall: under 6.5 m (20 studs). Lethal fall: 12 m (37 studs).

## Obstacle types (approved, matched to the Seochon references)
- To vault over: barricades, low walls, bins, car roofs.
- To climb: AC units, awnings, pipes, outside stairs.
- On top: water tanks, roof edges, roof-to-roof routes.

## Still to do
1. Claude proposes one or two connected routes in the pilot block (street, up the walls, across the roofs) and shows them with screenshots.
2. Claude picks a test block to export to the Roblox test place.
3. Mohamed: name one dark sidewalk panel (click it in Blender, read the name top-left).
4. Mohamed: OK to sweep the west and Nuha blocks for clipping.

## From the Seochon concept board (Dec 6)
Reference: References/Seochon/Seochon_District_Concept.png. Set 2 years after the outbreak.
- Vehicle parkour: a chain of wrecked cars, vans and trucks to run across.
- Alley ramp: wooden planks leaning up to a balcony or roof.
- Scaffolding route: climbable scaffolding with tarps up a building face.
- Rooftop crossing: planks bridging the gaps between roofs.
- Barricade and checkpoint: jersey barriers, steel hedgehogs, sandbags, military tent, "A-3 Quarantine Sector" wall.
- Chained gate: locked fence gate ("출입금지 NO ENTRY") that blocks a route.
- Survivor structure: rooftop camp with tarps, crates, a fire barrel and a red X flag.
- Props: AC units, sandbags, crates, oil drums, cones, pallets, metal crowd barriers, red cloth markers.
- Red cloth and red arrows mark parkour routes (like DL1's red markings).

## First route built (Dec 7), pilot block
- Backup first: G:\SeoulTextures\Blender\DyingSeouls_Models_backup_before_parkour.blend
- Collection PK_Parkour: 34 objects, about 1,400 triangles. Map: References/roof_routes.png.
- Area: the group of 21 connected buildings south of the market. Roofs are about 37 or 49 studs high, with gaps of about 5 studs.
- 2 scaffolds as ground entry points (west alley side and east side):
  - Decks every 6.2 studs; top deck 5 studs below the roof edge.
  - Blue or green tarp, red cloth marker at the top.
  - A dumpster (3.7 studs) and a concrete barrier (2.5 studs) in front to vault.
- 10 water tanks (6.2 studs tall on a stand) on the lower roofs, next to every one-floor-higher roof. From the tank top it's about a 5 stud climb.
- 4 plank crossings over the widest roof gaps (6 to 7 studs). The other gaps (5 to 6 studs) are plain jumps.
- Water tank 2 wire clash fixed with the wire cleanup.

## Added (Dec 7, second pass)
- Backup: G:\SeoulTextures\Blender\DyingSeouls_Models_backup_before_stairs.blend
- 2 outside stairs like the real Seochon photos, on the west alley (bldg 306350799) and north alley (bldg 306350786):
  - Granite steps up to a first-floor landing (10 studs), with stainless steel railings.
  - Above each landing, 4 wall AC units as climbing ledges (tops at 16, 22, 28 and 34 studs). The roof edge is about 36, so every step is 6 studs or less.
- 8 street vault obstacles on the alleys around the route:
  - 2 sandbag walls (2.6 studs), 2 concrete barriers (2.5), 2 metal crowd barriers (3.4), 2 crate stacks (3).
  - Each sits parallel to the nearest wall, with at least 4.5 studs clear around it.
- Collision: all PK_ pieces are built from simple boxes, so Box collision works in Roblox. No separate collision meshes needed.
- Next in the plan: export one block to the Roblox test place (waiting for Mohamed's OK).

## Roblox import and West/Nuha pass (Dec 8)
- Everything from Blender is in the Roblox Testing place (terrain, buildings, props, wires). All models unpackaged.
- Windows and AC units merged into 661 parts (folder Seochon_Merged). Map went from about 98,000 parts to about 11,800. Blender backup: DyingSeouls_Models_backup_before_merge.blend.
- Invisible walls fixed: merged windows/AC and wires don't collide; buildings, ground and props use precise collision; tree canopies don't collide.
- New parkour, built in Roblox (folder Seochon_Parkour), copies of the pilot pieces:
  - West: 10 water tanks, 8 roof planks, 4 outside stairs with AC ledge columns, 3 scaffolds, 14 street vault obstacles.
  - Nuha: 6 water tanks, 5 roof planks, 1 outside stair, 1 AC climb column, 5 vault obstacles.
- Rules used: tanks next to roofs 7 to 12.5 studs higher; planks over 6 to 8 stud gaps with flat landings; AC ledges every 6 studs, last one within 6 of the roof; vaults 5.5 studs off a wall with open space behind.
- Nuha is hilly with stepped walls, so it got fewer entries. Needs a manual pass.
- These new pieces exist only in Roblox, not in Blender.

## Alignment fixes (Dec 8, later)
- Ground collision: the big terrain pieces had rough collision up to 17 studs above the visible ground. Terrain now has invisible collision tiles (folder Seochon_TerrainCollision, 32-stud tiles in the play area). The visible terrain no longer collides. Checks match Blender exactly.
- 11 duplicate buildings where the West and Nuha blocks overlap were removed (and 1 pilot/West). Their floating windows were removed and those window tiles rebuilt. Blender: moved to REMOVED_Duplicates (hidden). Backup: DyingSeouls_Models_backup_before_dupes.blend.
- Duplicate wires inside the building models removed.
- 78 props regrounded (mostly West street trees and poles that were 4 to 17 studs underground, plus 3 floating ones). 9 props stuck inside buildings removed. Same changes made in Blender.
- West/Nuha street parkour (stairs, scaffolds, AC climbs, vaults) rebuilt on the correct ground: West 5 stairs, 3 scaffolds, 3 AC climbs, 14 vaults; Nuha 5 stairs, 3 scaffolds, 3 AC climbs, 10 vaults.
- Still to check: about 25 poles stand partly inside building walls or the market canopy (left so the wires stay attached).

## Concept board pieces added (Dec 8)
- Removed the default Baseplate (it covered the pilot streets at height 0). SpawnLocation moved onto the pilot alley at about (-59, -67).
- New kit modelled in Blender (collection KIT_New, file Seochon_Kit2.glb): fire barrel, oil drum, tarp shelter, red X flag, red cloth marker, red arrow, Czech hedgehog, "A-3 QUARANTINE SECTOR" wall (with 격리구역 출입금지), chained gate (출입금지 NO ENTRY), military tent, traffic cone, pallet stack. In Roblox: ServerStorage.Seochon_KitTemplates, plain colours until texturing.
- Red route markers (folder Seochon_RouteMarkers): red cloth on water tanks, planks, stair tops, scaffolds and AC climbs; red arrows on the walls next to entry points.
- Folder Seochon_Encounters:
  - Car chains: 2 pilot, 2 west (4 wrecked cars each, 2.5 to 4 stud gaps). None in Nuha (streets too narrow).
  - Checkpoints: 1 each in pilot, west and Nuha (jersey barriers and sandbags across the street with a gap, hedgehogs, cones, quarantine wall, tent, red X flag, barrels).
  - Chained gates: 1 per block, in 10 to 12 stud alleys.
  - Rooftop camps: 2 pilot, 2 west, 1 Nuha (tarp shelter, tent, fire barrel, drums, pallets, crates, red X flag).
- These placements exist only in Roblox.
