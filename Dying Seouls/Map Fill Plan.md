# Map Fill Plan (Dec 13)

Research to make Seochon full and parkour-ready, in Dying Light 1 style. Nothing here is built yet. Mohamed picks what goes in.

## Why the map isn't ready yet
- The terrain is fixed, but the streets and roofs are mostly empty.
- Planks are stuck between buildings instead of resting across gaps. These need a full re-check.
- There are almost no obstacle "themes": places that are fun to run through.
- Buildings are empty shells, with nothing on balconies and no shops at street level.

## What DL1 does (research)
- **Freedom of movement came first.** Techland built level design and object placement around it from the start. They removed fake barriers like knee-high fences you have to walk around.
- **Soft landings.** In DL1, landing on trash piles, tents or car roofs breaks your fall. Landing on bare ground hurts or kills.
- **Vertical safety.** Being even one floor above the street keeps you away from most zombies.
- **Landmarks to climb.** Antenna towers and a crane in the Slums each have a flag on top. They're the hardest climbs and show you where you are.
- **Spikes and traps on the route.** Spiked barrels, spiked cars and barricades instantly kill a zombie you kick into them. Car alarms are traps too.
- **Parkour Fever time trials.** These are checkpoint races, 5 in the Slums and 5 in Old Town. For example, "First Assignment" has 26 checkpoints in 2:15.
- **The Slums vs Old Town.** The Slums are narrow, packed shanties. Old Town is more open and taller. Seochon is closer to the Slums.

## Seoul references
- **Police bus walls (차벽).** Seoul police park buses bumper to bumper to wall off Gwanghwamun, right next to Seochon. In 2020 they used about 300 to 537 buses from Gwanghwamun to City Hall. This makes a perfect real Seoul quarantine wall that you can run on top of.
- **Yellow school buses.** Children's school buses in Korea must be fully painted yellow. Many are small, like the Hyundai County or the Staria Kinder.
- **Alleys.** Narrow, twisting, full of motorbikes and delivery bikes. Construction is everywhere in Seochon.
- **Tongin Market** is in Seochon: a covered market alley with stalls and shutters.
- **Rooftops:** water tanks, rooftop rooms (옥탑방), laundry lines, satellite dishes, plant pots.

## Obstacle themes (proposal)
Each theme is a spot in the map built around one idea, like DL1's set pieces.

1. **Bus Wall (quarantine line).** A line of white-and-blue police buses blocking the main road on the east edge. The roofs make a running route, some buses have open doors and broken windows to run through, and there are gaps to jump between them. It works with the existing "A-3 Quarantine Sector" checkpoint.
2. **School bus crash.** A yellow school bus crashed on its side or nose-first into a shop front. You can run through it: in a door, along the seats, out a window. Kids' backpacks scattered around.
3. **Traffic jam street.** Cars, trucks and delivery scooters jammed bumper to bumper. You chain jumps across the roofs. One delivery truck has an open box you can run through, and one car is an alarm trap.
4. **Tongin Market alley.** Stall canopies you can bounce off and climb, roller shutters, hanging signs, crates and gas bottles.
5. **Construction site.** Scaffolding, a tower crane as the big landmark (like DL1's crane flag), rebar, sandbags and a half-built concrete frame to climb.
6. **Rooftop survivor camps.** Water tanks, rooftop rooms, laundry lines, antennas, satellite dishes, plant pots, tarps and a red X flag.
7. **Hillside stairs.** Steep concrete stairs with railings and retaining walls up toward Inwangsan. Good for fast climbing routes.
8. **Antenna tower.** One tall telecom or radio tower as the hardest climb, with a flag on top.

## General fill rules
- Every roof route has at least 2 ways up: a scaffold, an AC unit stack, a water tank, outside stairs or a car-to-awning chain.
- There's a soft landing below every big drop (trash bag pile, mattress, awning or car roof), with sizes from [[DL1 Movement Numbers]].
- Red cloth and red arrows mark the main routes, as already planned.
- There are no knee-high objects you can't vault: everything low enough is vaultable.
- Planks rest on both roof edges, never jammed between walls.
- Time trials come later: 2 or 3 checkpoint courses like Parkour Fever, about 15 to 25 checkpoints in 2 to 3 minutes.

## Filling the buildings
- **Street level:** shop fronts in Seoul style (convenience store, PC bang, laundromat, chicken place, phone shop). Mostly shuttered, some broken open.
- **Balconies:** drying racks, plants, boxes, AC units, boarded windows.
- **A few cut-through flats:** you enter a window, run through, and leave by another window, like DL1.
- **Safe zone candidates** (already in [[DL1 Reference]]): a convenience store with a shutter, and a PC bang on the 2nd floor.

## Suggested order
1. Re-check and fix every plank and the objects that didn't load.
2. Build one theme as a test (Bus Wall or School bus crash). Mohamed reviews it.
3. Build the rest of the themes one per session.
4. Fill rooftops and balconies along the routes.
5. Do street-level shop fronts and a few cut-through flats.
6. Add time trials and colours at the end.

## Built: Bus Wall (Dec 13, version 91)
- On Jahamun-ro, at the south map edge and up the east lane. Blender collection PK_BusWall. Roblox: Workspace.Seochon_BusWall.
- 11 police buses (Hyundai Universe size, 12 m = 37.2 studs long, roof about 10.6 studs): white with a navy band, a red/blue light bar, and mesh guards on the windows.
  - Cross wall: 2 buses across the road at the map edge (A1, A2), with sandbags and fences.
  - Long wall: 8 buses along the east lane (B1 to B8), with gaps of 5 to 9 studs to jump. Steel crowd barriers close each gap at ground level.
  - B4 is a run-through bus: open door on the Seochon side, seats inside, open windshield and rear window.
  - B6 is burnt and angled. B9 has crashed diagonally toward the east buildings.
- Ways up: a jersey barrier and crate stack at A1, cars parked against B4, B7 and B8 (taxi V3_Car.013 and CarChain cars moved next to the buses), and a dumpster and crates at B6.
- Way off: from B9's roof, jump to a scaffold (PK_BW_Scaffold) and climb to the roof of the building east of Jahamun-ro.
- Collision: invisible "Col" boxes per bus (solid box; B4 has floor, walls, seats and a step by the door). The bus meshes don't collide.
- Blender backup: DyingSeouls_Models_backup_before_buswall.blend.
- To check: a ginkgo canopy hangs over B9's roof. Colours are placeholders.

## Built: whole-map obstacle pass (Dec 14, version 93)
- Roblox: Workspace.Seochon_Fill (folders plank, scaffold, car, barricade, trash, edge_bar, bus). Blender: collection PK_Fill. Backup: DyingSeouls_Models_backup_before_fill.blend.
- Placed by a script that reads every building, road and existing prop in all three districts (Pilot, West, Nuha):
  - 65 roof planks across 5 to 12 stud gaps, checked in Roblox so both ends rest on a roof.
  - 39 scaffolds up building walls that face a street, sized to each building's height, so every roof network has a way up within about 70 studs.
  - 14 wrecked-car chains of 2 to 3 cars on roads at least 14 studs wide, for car-roof hopping.
  - 29 street barricades (jersey barriers, sandbags, crowd fences) across roads and alleys, with a gap left in most.
  - 33 trash piles under tall roof edges as soft landings (DL1 style).
  - Quarantine blocks at all 18 road exits on the map edge: barricade lines plus fences, and buses where they fit.
- The 13 old planks in Seochon_Parkour (West and Nuha) floated with both ends in the air. Moved to ServerStorage.Backup_OldPlanks.
- The Bus Wall scaffold was facing the wrong way and half inside the building. Turned around.
- Still to do: rooftop clutter (water tanks, antennas, laundry, rooftop rooms), ladders where neighbouring roofs differ by more than 7 studs, the school bus crash and traffic jam set pieces.

## Sources
- https://www.gamedeveloper.com/design/game-design-deep-dive-i-dying-light-i-s-natural-movement-system
- https://www.mcvuk.com/development-news/the-vaulting-dead-implementing-first-person-parkour-in-dying-light/
- https://dyinglight.wiki.gg/wiki/Freerunning
- https://www.gamesradar.com/dying-light-flags-collectible-location-guide
- https://gosunoob.com/?p=32167
- https://www.gamepressure.com/dyinglight/the-use-of-parkour-and-environment-elements/z37246
- https://dyinglight.fandom.com/wiki/Parkour_Fever
- https://www.asiae.co.kr/en/article/2020100910564989527
- https://thediplomat.com/2020/10/south-korea-baffled-by-stop-and-search-police-bus-walls-during-protests
- https://www.asiae.co.kr/en/article/2023082415412143035
- https://www.caradvice.com.au/news/kinder-surprise-hyundai-launches-staria-kinder-school-bus/
- https://prod.lsa.umich.edu/lsa/news-events/all-news/search-news/seoul--the-big-picture.html

## Priority change — Seochon Market Street first
User moved Phase 2 ahead of Phase 1. Complete market street, district landmarks and environmental polish before the general repair pass. Keep new placements grounded and keep active routes accessible. Claude owns movement and animation. Map work only here.

### Buildings first
The user moved buildings and interiors ahead of vehicles and outdoor dressing. Complete the pilot commercial row first. Reserve street access, sightlines, the trolley route, pedestrian bypass and climbs 091 and 037. General repairs remain last.

Use [[Seochon Brief]] for the two-storey row and at least two furnished, enterable rooms per accessible building. Review the existing 서촌마트, then fit 서촌약국 and 서촌커피. Check structural walls, openings, stairs, back exits and rooftop connections before detailing. The Studio frontage survey found V3_B306346783_Node and V3_B306346771_Node flanking the mart. The latter angles toward the street. These are candidate sites only. Verify footprints and interior clearance before assigning tenants.

Defer [[Seochon Mart - delivery truck 01]], other vehicles, vendors, street furniture, vegetation and outdoor clutter until the buildings and their access routes are established. Recheck the earlier truck study against the finished frontage.

[Street placement study](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/Phase02-Street.svg) uses an edit-mode ray survey. Suggested footprint 16 × 6.4 at local X -28, Z 11 in the SeochonMartJade storefront frame. Shifted away from arcade footing at X -19 Z 13. Four wheel samples hit V3_Ground_alley at world Y -6.491 to -6.399. Check full swept volume, open doors, canopy supports and route before detailed modeling. No Studio edits or route test in this survey.

### 서촌약국 · Concept 01
Exterior and interior concept only, pending review. No Studio changes. Proposed brick upper floor, ivory fascia, separate red 약 badge, teal entrance, clear central aisle and rear dispensing room. Lighting and weathering are illustrative.
![[SeochonPharmacy01.png]]
