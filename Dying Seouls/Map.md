# Map

## Direction
- Near-accurate Seoul following the real street layout (from OpenStreetMap data), scaled down.
- Dying Light approach: a smaller, dense, walled core of central Seoul at real scale. The rest of the city is a backdrop you can't walk to, far away like Harran's.
- Walls and gates on the map edges.
- Varied buildings, no rows of identical apartments, nothing that looks repeated.
- Buildings made of several textured blocks (real shapes), not one box with a texture wrapped on it.
- Structures and infrastructure come before textures. Buildings placed at real Seoul spots by building type (not exact copies), with small alley gaps, not clumped.
- Run-down and apocalyptic: fires, damage, debris, massacre sites. Gore level to be worked out later for Roblox age ratings.
- Real landmarks and tourist spots, metro stations, currency exchange spots.
- Many safe zones, roughly two minutes apart, with sky beacons over them.
- About 10 minutes to run across (from the earlier plan).

## Places
- Test district first: Seoul Station + Myeongdong, built to the new standard before the rest.
- Cheonggyecheon and the Han River, with wider Han bridges.
- Subway with abandoned, stalled trains, starting with the Seoul Station to City Hall link (Line 1).
- Rooms inside buildings come later.

## Building standard (Nov 28)
- Real Korean style, not exact copies of each real building. Like GTA 5 does with LA.
- What he didn't like about the co-developer's CityDetail buildings: they don't look Korean, they're too narrow, barely any furniture, no lights, and some doors lead back to the hallway. Main point: not accurate to Korea. He likes the idea of buildings you can go into.
- Every new building should have:
  - a Korean look: brick villas, green rooftops, water tanks, AC units, gas pipes, window bars, stacked Korean signs, shop shutters, power lines, block numbers on apartments;
  - its real footprint width;
  - furnished rooms and lights;
  - every door leading to a real room.
- Screenshot each building while building it, and walk through it in Play to check the doors.
- Build as a separate kit; don't change the co-developer's generator.

## Seochon (Nov 28)
- He picked Seochon next: the area west of Gyeongbokgung, up to Inwangsan. In real life it's low-rise (hanok alleys, 2–4 floor brick villas, Tongin Market). The old placeholder there had 15-floor officetels and towers.
- Test block built on the west side of Jahamun-ro:
  - four shops (pharmacy, bunsik, laundry, real estate) with academies and a dentist upstairs;
  - an alley with a power pole and a convex mirror;
  - a red-brick villa with 6 furnished flats and stairs up to the roof;
  - a hanok with a courtyard, gate and jar terrace.
- Scripts are in ServerStorage.SeoulBuild: KoreanKit, KoreanBuildings, SeochonTest.
  - SeochonTest.build() rebuilds the block.
  - SeochonTest.restore() puts the old buildings back. They're kept in ServerStorage.Backups.SeochonTestBlock_old.
- About 2,800 parts for the whole block; the villa is about 1,500.
- Checks run: no overlaps and no door hitting anything. In Play: walked up the villa stairs to the roof, through a whole flat, into a hanok room and into the pharmacy storeroom.
- Waiting on his feedback before doing the rest of Seochon.

## Seochon corner in Blender (Nov 29)
- Models now come from Blender (DyingSeouls_Models.blend), not built in Studio. References: the hanok street shot and the shop row shot he sent.
- Hanok wall + gate: weathered stone base, 서촌 sign, rubble, vines, round tile ends, gate chain and notices, stone steps, burnt car.
- Pharmacy (서촌약국) and mart (서촌마트), sign text modelled in.
- Street corner, he picked "one corner" with villas, old shops and the covered market:
  - crossroads with crosswalks, cracks, puddles, manholes (one open), drains, weeds;
  - 3 brick villas (one with 서촌부동산, one 세탁소), 서촌커피 and 서촌마을 shops, 통인시장 entrance with arched roof;
  - burnt green bus, burnt cars, power poles with sagging wires, one standing and one fallen traffic light, 자하문로 sign;
  - 따릉이 bike rack, scooters, bins, vending machine, garbage piles, checkpoint (barriers, sandbags, flag, 통제구역 sign);
  - fire on one car and a barrel: only markers in Blender (FX_ objects), flames and smoke get added in Studio.
- He wants to clear most of the old rough-draft district before importing. Back it up first and keep the roads and his collaborator's parkour.

## Seochon interiors (Nov 29)
- Enterable only where access isn't blocked. Closed: laundry villa (세탁소, boarded), burnt corner villa, 서촌마을 shop (quarantined), all garage shutters and many market stalls.
- Villa A rebuilt deeper (22 x 34 studs, 3 floors) with a stairwell entrance beside the garage: 2F flat ransacked, 3F flat is the survivors' hideout ("3층 생존자 2명"), barricade on the stairs, roof with rain barrels and laundry.
- Pharmacy: survivor camp (sandbags, cot, lanterns). Mart: looted. Coffee shop: untouched, frozen in time.
- 통인시장 rebuilt at real scale: 14-stud alley, stalls about 13 deep x 9 wide, 12 stalls, arched roof, survivor tent.
- Hanok became a courtyard house: front wing with two rooms and a maru, courtyard, main wing with the 대청 hall; survivor stronghold. Players get in by climbing the wall (gate chained from outside).
- Textures: 46 Poly Haven CC0 sets downloaded into G:\SeoulTextures\SeoulTextures (wood floors, carpet, tiles, wallpaper, fabrics, planks, painted concrete...). Rule: no flat colours anywhere.

## Assets
- Allowed: AI-generated 3D models and Fab/Megascans downloads.

## Real Seochon rebuild (Nov 29)
- Built from OpenStreetMap at true scale (1 m = 3.1 studs), half of Seochon: Tongin Market side, alleys, Jahamun-ro.
- Terrain: Copernicus GLO-30 elevation (free, 30 m grid), buildings filtered out and smoothed, heights x1.3. Tongin ~44 m, palace side ~41 m, Nuha-dong ~64 m, Inwangsan foot ~158 m. Town east is genuinely flat; slope comes from the west side.
- Town terrain plan (approved): real heights + carve the ~130 OSM stairways + steeper western alleys + terraced buildings (foundations, retaining walls, half-basements).
- NGII 5 m DEM is the precise option (map.ngii.go.kr, needs an account); Copernicus chosen because it's easier.
- Pilot block = Tongin Market + surrounding alleys (box -320,-20 to 420,540 studs). 155 buildings after cleanup.
- Rules: shops on the same street share walls; everything else keeps a 1.5 m walkable gap; overlaps removed. Heights by zone: hanok 1F, shops 2-3F, villas 3-4F, +1 on big roads. Hanok decided by rule (small courtyard-shaped houses in hanok zones) - none fall inside the pilot box.
- Ground: no flat template. Asphalt, patched concrete alleys, brick-paver sidewalks with granite curbs only on big roads, gravel/dirt in building gaps, concrete yards, weedy lots, ginkgo street trees on Jahamun-ro.
- Tongin Market: covered arcade (translucent canopy on steel arches, some panels missing or hanging). Main entrances east and west.
- Detail pieces approved: signs (box, blade, channel letters), AC units, city bike, scooter (ok for now), ginkgo (more leaves added).
- Flashlight on F and turning off the indoor darkness: wanted later, after the buildings.

- West block (Nov 29): OSM is missing most buildings west of the pilot (only ~46 outlines vs ~40 mapped shops). Decision: option 3 - keep real streets and mapped buildings, fill empty land with generated villas/shops along the real streets (shops where real shops are mapped); swap in official Korean building outlines (GIS건물통합정보, data.go.kr/vworld) later if he gets access. Microsoft's global building data has no Korea coverage.
- Buildings optimized: single-surface walls with real openings, 12 shared window models reused everywhere; ~1,300 tris per building.
- Street dressing done (poles, tangled wires, mirrors, gutters, trash). Cars postponed: code-built cars looked too boxy; revisit later (Fab models, AI 3D, or hand-modelled).
- Soccer field added at the real 22nd Police Guard Unit field (turf, lines, goals, fence, benches, floodlights).

## District count (Dec 6)
- Decided: 11 districts in total. Which ones is not decided yet.
