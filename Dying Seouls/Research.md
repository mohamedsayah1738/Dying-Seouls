# Research (Nov 30)

Research on Blender tools that can help the map work, and on the game design side: movement, fighting, day/night, quests and story. Links at the bottom of each section.

## 1. Blender repositories worth learning from

| Repo | What it is | How it helps Dying Seouls |
|---|---|---|
| ranjian0/building_tools | MIT-licensed Blender add-on for building exteriors: floorplans, floors, windows, doors, balconies, stairs, roofs. Each feature is its own Python package (geometry + operators + properties). | Best reference for clean, modular building code. Its window/door/balcony modules are a good pattern for our villa and shop generator. |
| vvoovv/bcga | "Computer Generated Architecture": small Python rule functions, each refining the building and adding detail. | The rule-based idea fits Seoul facades: rule for shop ground floor, rule for villa floors, rule for rooftop clutter. |
| durman/buildingnodes | Procedural buildings with Geometry Nodes (Blender 3.0+). | Geometry Nodes buildings stay editable live; worth considering for facade variety later. |
| vvoovv/blosm (blender-osm) | Imports OpenStreetMap buildings, roads, forests and ~30 m terrain, projected onto the terrain. Base version free (GPL). | Same job as our own OSM + terrain pipeline. Useful to compare how it drapes roads and buildings on terrain. |
| domlysz/BlenderGIS | OSM import and real elevation/geodata in Blender. | Alternative terrain/geodata importer. |
| ahujasid/blender-mcp | The Blender MCP project (now "mcp-for-blender"); lets AI run Python in Blender, view viewport screenshots, search Sketchfab models. | The kind of bridge we already use. Sketchfab search could help with the car problem later. |

Notes:
- Paid alternatives exist (ArchGen, Procedural Building Generator, BRiCKiTECT) but nothing Korea-specific; our own generator stays the plan.
- Nothing gets installed without asking first.

Links: https://github.com/ranjian0/building_tools · https://github.com/vvoovv/bcga · https://github.com/durman/buildingnodes · https://github.com/vvoovv/blosm · https://github.com/domlysz/BlenderGIS · https://github.com/ahujasid/blender-mcp

## 2. Blender to Roblox export (for later)
- Roblox's current docs: export FBX with Transform > Apply Scalings = FBX Unit Scale (older advice of 0.01 scale is outdated). Disable Add Leaf Bones; apply rotation and scale first; -Z forward, Y up.
- PBR comes in through SurfaceAppearance with 4 maps: Color, Normal, Roughness, Metalness. Split meshes by material and get UVs right before export, or PBR won't carry over.
- Our build is in studs (1 Blender unit = 1 stud), so scale needs a test export before the big one.

Links: https://create.roblox.com/docs/art/modeling/export-requirements · https://create.roblox.com/docs/art/blender

## 3. Movement (Dying Light)
- Techland's core idea: freedom of movement came first and shaped level design, objects and missions. Remove artificial barriers like knee-high fences you have to walk around.
- Practical, not flashy: in a zombie apocalypse you're not doing triple backflips. Movement is "fight or flight".
- Ledges: they first hand-placed invisible grab points and ended up with 50,000 ledges on one map, still not enough. Solution: detect ledges at runtime with code, constantly scanning in front of the player.
- Dying Light 2 lessons:
  - Players disliked parkour locked behind skill trees for the first ~10 hours.
  - Smoothing assists added input lag and removed weight.
  - Techland later removed stamina cost from parkour.
  - Dying Light: The Beast: no stamina limit on climbing, no parkour helpers, 17 unique edge-climb moves.
- GDC talk to watch: Bartosz Kulon, "Parkour: How to Improve Freedom of Movement in First-Person Games in 20 Simple Steps" (free on GDC's YouTube).
- Roblox side: the usual approach is raycasts forward/down to find valid grab points, plus a state machine (grab, climb, vault, wall-run, drop) with timers so you can't cling forever.

What it means for us:
- Our Seochon buildings are full of natural grab points: window sills, security bars, AC brackets, gas pipes, signs, rooftop parapets, walls between alleys. Runtime ledge detection would make all of them climbable for free.
- Keep parkour free from stamina and skill locks; use skills to add moves, not unlock basics.
- The parkour belongs to the collaborator. Share these notes with them, don't change their code.

## 4. Fighting
- Dying Light: 100+ melee weapons, 1,500+ variants with crafting; weapons wear down and break.
- Health, fitness and stamina govern combat. Early stamina (2-3 swings) was the most-criticised part of the first game.
- Two classes, like our plan: one-handed (axes, machetes, pipes, knives, hammers) and two-handed (bats, big axes, hammers, swords). Blunt vs sharp matters.
- Fighting is loud and attracts more zombies; a weapon breaking mid-fight is a big danger moment.
- DL2's mods (fire, electric, poison) also add durability.
- Roblox hit detection: the common tool is "Raycast Hitbox" (DevForum, by TeamSwordphin), with rays from points along the blade that trace the swing. Recommended setup: client detects the hit, server sanity-checks distance/angle before applying damage.

What it means for us:
- Keep durability but make it fair (warning when low, repairs).
- Light stamina in combat only, never for movement.
- Each weapon's swing arc is defined by attachment points on the blade, which pairs well with our Blender-made weapons.

## 5. Day and night
- Day: zombies slow and clumsy. Night: extremely aggressive, plus Volatiles. UV light is the main defence. Safehouses let you skip the night.
- Night rewards: bonus XP at night, no XP penalty for dying at night.
- DL2 lesson: Techland admitted they dialled night tension back too far, so players skipped nights; they later brought back roaming Volatiles. The Beast refocused night on Volatiles and sound design.

Ideas for Seoul:
- Nights in the narrow Seochon alleys and on rooftops.
- Safe zones with UV lights (the "sky beacons" idea).
- The Inwangsan trail as a high-risk night route.

## 6. Quests and story
- Ghost of Tsushima: give open-ended goals ("investigate the spirit killing people") instead of checklists; remix existing systems and assets so quests don't feel copy-pasted.
- The Witcher 3: many open-world stories were built by reusing assets already made, and side quests are used to steer where players go.
- Chris Avellone and others: even routine quests can be memorable if they're designed with care.
- Common quest shapes: arrowhead (side branches off the main line), "one of many", moral dilemma. Generated side quests are usually templates placed in the world with swapped details.
- Story layers: embedded (written story, The Last of Us) vs emergent (player-made, Fallout 4). The Last of Us is the reference for environmental storytelling and grounded, human stories in a zombie world.

Quest ideas tied to the real map:
- **Tongin Market supply run:** loot food stalls under the broken canopy.
- **The 22nd Police Guard Unit compound:** an overrun checkpoint, armoury loot, the soccer field as a horde arena.
- **Rescue in Nuha-dong:** a survivor trapped in a half-basement (반지하).
- **Inwangsan trail:** escape or radio-tower climb at night.
- **The butcher shop:** the first safe house.

Environmental storytelling we already have: fallen sign letters, shutters stuck half-down, taped windows, burnt cars, abandoned bikes.

## 7. Open questions for later
- Stamina: combat only, or none at all?
- Night: how scary, and can it be skipped?
- Main story premise (who is the player, why Seochon)?
- Quest system: hand-written main story + templated side quests?
