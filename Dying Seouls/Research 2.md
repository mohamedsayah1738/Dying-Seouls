---
tags: [research]
---
# Research 2 (Nov 30 2026)

Follow-up to [[Research]]. Covers the Roblox side, zombies and night, Seochon lore, and Blender tools.

## 1. Movement (deeper)
- Watch first: GDC 2018, "Parkour: How to Improve Freedom of Movement in First-Person Games in 20 Simple Steps" by Bartosz Kulon (Techland). About 26 minutes and free on the GDC YouTube channel.
- Dying Light 1 first tried hand-placing ledges and ended up with about 50,000 on one map, which still wasn't enough. They switched to detecting climbable edges automatically from the geometry. For us: use raycasts to find ledges at runtime, and don't tag every edge in Studio.
- Freedom of movement drove level design, object placement and mission design. Rooftop routes, pipes, AC units and awnings in the Blender map need to be climbable on purpose.
- DL2 makes parkour feel frictionless, so climbing a pipe flows straight into a ledge hang. Mix in some roadblocks so it doesn't become autopilot.
- Roblox structure: run each action as a state (grab, climb, vault, wallrun, drop), with decay timers so players can't cling to walls forever and cooldowns between moves. Raycasts check what's ahead.
- Our collaborator's parkour exists already. Compare against it, and back up before touching anything.

## 2. Combat
- Melee hit detection: Raycast Hitbox 4.01 by TeamSwordphin (free, no credit needed, works with attachments on weapons). The newer ShapecastHitbox by the same author is its successor and uses block or sphere casts.
- Avoid .Touched for damage. Forum devs call Roblox's built-in hit detection unreliable at scale.
- Check any downloaded module for hidden scripts before using it.

## 3. Zombies and AI
- Dying Light enemy roles to copy: slow Biters, Bombers that explode up close, fast Virals, and Volatiles that only come out at night.
- The night is a pillar of the design, not a lighting effect: Volatiles are mostly something you run from, not fight.
- DL2's chase levels: the level rises while infected are chasing you, and you reset it by reaching a safe zone. Players complained that Volatiles only showed up at high chase levels, which made nights too easy to skip. Lesson: keep some roaming night hunters.
- Safe zones and UV light are where you rest during a chase. We already planned a flashlight on F, so a UV mode could be an upgrade for it.
- Roblox performance for hordes:
  - Despawn zombies that are far away or out of sight.
  - Scan for targets less often when no player is near.
  - SimplePath handles the tedious parts of pathfinding.
  - The server can be just one simple part per zombie, with the full body drawn on each player's computer.
  - BulkMoveTo for moving many at once.
  - For reference, one dev ran 100 zombies on a weak PC with no slowdown.

## 4. Getting the Blender map into Roblox
- Mesh triangle limits: about 21k per mesh through the 3D Importer and 10k through the Asset Manager. An FBX import takes up to 200 objects, so split big batches.
- Our lean buildings are about 1,300 triangles each, which is fine. Merged ground and terrain pieces need cutting into tiles.
- Turn on StreamingEnabled and cut big meshes into chunks so far-away parts don't load.
- SLIM (combined meshes) cuts draw calls, triangles and memory. It needs StreamingEnabled on and the place published.
- Known problem: some devs report large Blender-made maps where meshes break or lose their textures during play. Test early on a small chunk.

## 5. Seochon setting and lore
- Seochon means "West Village" because it sits west of Gyeongbokgung Palace. It's one of the oldest neighbourhoods in Jongno.
- It lies between the palace and the slopes of Inwangsan. It's quiet and residential, with hanok streets, studios, bookshops and small eateries.
- Tongin Market in Hyoja-dong opened in 1941 under Japanese rule and grew after the Korean War. Visitors pay for food with old-style brass coins (the yeopjeon lunchbox). Idea: brass coins as an in-game currency or trade item.
- Roughly 600 hanok remain, linked by a web of narrow lanes. Good for tight alley chases.
- Many hanok hide behind iron gates added for security, so locked gates can be barriers.
- Interpreters and doctors once lived around Tongui-dong. The Pak No-soo Art Museum is in Ogin-dong, the next area north we planned to build.
- Nearest subway: Gyeongbokgung Station (Line 3). Could be an underground zone, like DL2's tunnels where Volatiles hide during the day.

## 6. Blender repos and tools
- Blosm (formerly blender-osm), github.com/vvoovv/blosm. Imports OpenStreetMap buildings, roads and terrain. The free version works; premium adds textures. Useful to cross-check our own OSM pipeline.
- BlenderGIS, github.com/domlysz/BlenderGIS. OSM and terrain import, and it reprojects to UTM.
- Building Nodes, github.com/durman/buildingnodes. Free, fast procedural building modelling.
- Buildify by Pavel Oliva. Free geometry-nodes building generator; it can work with Blosm footprints.
- City Generator, github.com/AxiDragon/city-generator. Geometry-nodes city for Blender 4.2. For ideas only; it doesn't fit our real-map approach.
- Traverser, github.com/AitorSimona/Traverser. A Unity parkour toolkit (ledge-to-ledge, vault, slide), but its logic is good to study.

## Next ideas to decide on
- Should night have roaming hunters, chase levels, or both?
- Use brass coins as currency?
- Should Gyeongbokgung Station be an underground zone?
- Raycast Hitbox or ShapecastHitbox for melee?
