# Seochon Brief (Dec 6)

References: [[References/Seochon]] (concept boards are AI-generated; 07 is his Blender screenshot; 08 is a gameplay map, not a survey; real photo links in 09).
The look must be authentically Seochon, Seoul, not a generic abandoned city.

## Environment
- Dense 2 to 4 floor commercial and residential buildings.
- Hanok mixed with modern concrete and red brick buildings.
- Flat green rooftops with water tanks, vents and AC units.
- Main roads connected to narrow residential alleys.
- Pharmacy, coffee shop and grocery side by side (서촌약국, 서촌커피, 서촌마트), each 2 floors.
- At least 2 furnished, enterable rooms per enterable building.
- Korean shop signs and district entrance signs (서촌 / Seochon, 서촌동).
- Covered market based on Tongin Market.
- Utility poles, overhead cables, sidewalks, crosswalks, streetlights.
- Outside stairs, rooftops you can reach, connected parkour routes.
- Mountain terrain based on Inwangsan.

## Apocalypse details
- Cracked concrete and asphalt.
- Broken windows and damaged shopfronts.
- Abandoned cars and buses.
- Military barricades and quarantine signs.
- Overgrown plants.
- Rubbish, debris and abandoned furniture.
- Rust, weathering and water damage.

## Modelling
- Modular, reusable building parts, but buildings must not all look the same.
- Optimized for Roblox export.
- Named objects in organised collections.
- Roads and layout before details.
- No rectangles scattered on flat ground: real street layout, real details, elevation changes, variety.

## Decisions (asked Dec 6)
- Scale: keep realistic 3.1 studs per metre (not Roblox 2.0 avatar size).
- Layout: keep the real OpenStreetMap layout and redo the buildings to match the references.
- Shop row: put the pharmacy, coffee and grocery row in a new spot on a main road. Keep the old Jahamun-ro test shops.
- Order:
  1. Fix List.
  2. Parkour obstacles (DL1 numbers).
  3. Export a test block for the parkour rewrite.
  4. Then the reference rebuild.


## Neighborhood identity · 2026-12-16

Mohamed wants realistic Korean storefronts and recognizable logos on delivery trucks and vans. Give commercial buildings distinct tenants, Hangul signs and visible clues to what they sell. Keep residential frontages distinct. Vary landmarks across districts.

Suggested locations include groceries, cafés, jewelry shops, a school, a playground and an abandoned military post. A hospital and a gun shop are possibilities if they fit the setting. Locations and final business names are open.

Proposed Pilot example near Tongin Market — use the existing 서촌마트, 서촌커피 and 서촌약국 concept. Carry the grocery logo onto a delivery vehicle, cartons and the loading entrance. Give each shop its own materials, lettering and wear. Preserve the alley bypass, entrances, sightlines and climb access. Review at player height before repeating elsewhere. See [[Parkour To Do]].
## Pilot neighborhood proposal · 2026-12-16

[[Seochon Pilot plan 2026-12-16.pdf|Four-page map and site list]] · [Open the interactive plan](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/Seochon.html)

The map uses Studio v160 geometry sampled every three studs. Candidate storefronts on the south side of the canopy are café B306346771, grocery B306346782 and pharmacy B306346783. Test the delivery van on the east road with a handcart route through the market. Keep climbs 091 and 037 clear. Later studies include jewelry, school and pitch, playground, clinic and a checkpoint. A full hospital needs a separate site review.

Proposal only. Verify access, frontages and the continuous west loop before building. No changes made to Studio. See [[Pilot - Tongin Market loop]].
- [[Seochon Mart - exterior review]] · First storefront built in Studio. Review before expanding.

- [[Seochon Mart - interior review#Store interactions and food models|Mart follow-up]] · Keep the pilot interior for now. Manual doors and modeled food are pending.
Vehicle design review · [[Seochon Mart - delivery truck 01]]
[[Seochon asset design review]] · Truck design retained. Collect concepts before implementing entities.
[[Seochon lighting comparison 01]] · Keep the Studio sunset for now. Revisit sunrise and sunset after the Pilot material and prop pass.

## Store and restaurant circulation
Place shelves and fixed displays flush against appropriate walls. Shorten or reduce depth to suit the space. Keep entrances, customer aisles, counter approaches, seating access and turns clear of fixtures and loose props. Check shelf backing, support and product fit visually. Walk the route with the R15 avatar before handoff. See [[Seochon Pharmacy - implementation]].

## Building distribution update
Distribute destinations throughout the pilot section. Include apartments and residential stretches between commercial pockets. This supersedes the earlier requirement to group the café, market and pharmacy together. The existing mart and pharmacy can remain together. Future sites are proposals pending review.

## Required building checks for every new or revised property
Build continuous walls and return each finish around exposed corners into the existing shell. Inspect from both alleys, behind and above, including the underside. Close holes and exposed edges. Check furniture, products, racks and trim against every wall and partition. Resize or reposition fixtures so no part sticks outside. Preserve customer and parkour clearance.
Fit signs square and flush to the correct wall. Inspect in profile and below. A projecting sign needs visible, connected brackets, a wall plate and a supported rim. Keep readable text separate from logos. Check for remnants of old signs. Save evidence before handoff.

## Whole-building requirement
For every new property finish all exterior elevations, upper walls, rear, both alley sides, parapet and roof before calling it done. Inspect full views as well as close-ups for gray remnants and mismatched corners. Selected commercial and residential buildings should eventually have accessible upper interiors. Pharmacy upstairs deferred.

## Residential concepts for review
01 red brick villa, 02 apartment walk-up, 03 courtyard hanok, 04 duplex with outdoor stairs. Concept art only. No Studio edits or site assignments.
![[SeochonHomes01.png]]
See [[Seochon Villa 01]] for the first residential build and traversal review.

## Residential plans
Every enterable dwelling needs a connected private layout, practical kitchen, living and dining space, a bedroom with storage and a bathroom with sink, toilet and shower. Adjust unit size or count to fit. Walk the whole route and check door clearances. See [[Seochon Villa 01]].
[[Seochon Duplex 04]] is on a separate residential block at plot 307149014.

## Residential variety

- Design each home around a different household. Aim for a distinct layout in nearly every unit, including apartments in the same building. Shared structure, wall finishes, shafts and plumbing can stay consistent where appropriate.
- Vary the route from the entrance, room connections, furniture placement and silhouettes. Change sofa shapes, beds and bedding, wardrobes, kitchen configurations, bathroom fixtures, tile patterns and shower arrangements. A recolor or mirrored copy alone does not count.
- Choose a palette for each household. Stop defaulting to green furniture, bedding, cabinets and bathroom tile. Green roof finishes remain appropriate where they fit. Carry each household's character through practical details such as storage, laundry, work surfaces and personal belongings.
- Before handoff compare floor plans and room views against neighboring units and previous builds, including Villa 01 and Duplex 04. If they still look interchangeable with the colors removed, redesign them. Retain working doors, clear walkways, full room functions and parkour routes.

## Future furniture and window detailing

- After layouts are established, refine furniture in Blender and Studio. Model the drape of bedding and soft pillow shapes, bake fine wrinkles and fabric weave into normal maps, and vary roughness for glossy speaker cabinets, matte grilles and worn surfaces. Keep household variety and simple collision shapes.
- Give windows real openings through the walls. Align exterior and interior frames around the same transparent pane. Remove opaque backing and check the actual view in both directions. Aim for subtle sky reflections and sunset highlights that preserve visibility into rooms and out to the street.
- Test a furnished room from both sides, straight on and at an angle, in daylight, at sunset and at night on multiple graphics settings. Preserve parkour clearance. This is future work. Standard exterior reflections cannot provide a precise live mirror of the street or player.

## Next session — better models and searchable objects

- Start with reference research and design planning. Study how Dying Light 1 communicates which objects can be searched, how they open and how players recognize an already searched container. Develop original designs for Dying Seouls.
- Prioritize medicine cabinets, toolboxes and supply crates. Research other interactable objects for homes, stores, workshops, alleys and rooftops. For each, propose believable locations, likely materials or supplies, visible interaction cues, open and emptied states, and clearance for the player and moving parts.
- Plan higher-quality models with distinct silhouettes, hardware, finishes and wear. Review the shortlist and placement ideas with the user before modeling, scripting or placing any interactables. No implementation authorized yet.

## Window timing

- During architecture, build real wall openings, aligned frames, transparent glass and basic reflections in every new building. Verify visibility both ways. Retrofit the pharmacy, grocery store, villa and duplex before expanding far into other districts.
- During final visual polish, tune reflections, sunset glare, tint and weathering, add damaged glass variants and check performance across devices.

## Environment texture reference — parking garage

Use the owner's 30-second garage clip (v14044g50000dc8l23nog65ni4g20mdg.mp4, @haruuharu44) as a general material and lighting reference. Compare the blockout at 12.5 s with the finish at 15–25 s. The change comes from surface detail and lighting together.

- Keep broad shapes readable. Vary concrete tone, darken damp seams and wall bases, scuff corners and wear paint along traffic paths. Keep some surfaces clean for contrast.
- Break up rough floors with isolated puddles and soft light reflections. Keep dry concrete matte. Distinguish metal, painted steel, rubber, fabric and glass by how they catch light.
- Use local light to guide the eye. Cool overhead pools and sparse red warning lights suit enclosed service spaces. Adapt color and wear to the location and household. Keep traversal edges, signs and searchable objects easy to read.
- During polish, compare the same camera angle before and after, including a neutral-light view. Keep the original architecture, parkour clearance and household variety. This is visual direction only.

![[Garage texture reference.mp4]]

[[Seochon searchable objects]] covers medicine cabinets, toolboxes and relief crates. Concept review only.
