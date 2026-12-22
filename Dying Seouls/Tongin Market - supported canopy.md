# Tongin Market canopy · 2026-12-17

[[Seochon Mart - exterior review]] · [[Pilot - Tongin Market loop]]

Mart retained for now per user. Replaced the oversized continuous canopy with a freestanding arcade following market photos 26 and 28. Translucent roof, arched steel ribs, hanging lights, braced posts with bases and a clear span at the grocery. Existing overhead wires and grocery awning remain.

![[ArcadeStreet.jpg]]
![[ArcadeTop.jpg]]

Studio edit only. Workspace → Tongin Arcade. ServerStorage → TonginOldRoof185 holds the previous canopy node from Seochon_Pilot_Buildings and retired façade brackets from Pilot_SeochonMart → 11 • Market lane. [Source](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/TonginArcade.luau)

- 61 footings checked at their centers. Minimum sampled side clearance about 2.2 studs against building geometry. Merged detail and wire collision volumes gave broad hits, so sampled mesh vertices separately. This does not certify every wire segment.
- Play checks near the grocery at 100 health. The existing pallet stops a direct sprint into it. Adjacent lane sprint covered 35 studs. Jump from the entrance reached the awning. Separate roof sprint covered 31 studs after positioning on the ridge.
- The entire 524-stud route and device performance remain untested. Profile the 1,033 parts before repeating.

## Full route verification · 2026-12-17

Studio edit. Backup in ServerStorage → ArcadeBeforeFullTest. No movement script changes. The following results supersede the earlier short run.

- Compared both wire meshes against canopy boxes using all 28,992 triangles. Checked building, vehicle, pole and merged detail meshes separately. Moved one post and braces from local X 256 to 254.5 to clear a trash prop. Extended 21 light stems to the ridge. Checked all 61 footings at nine points each. No measured gaps. No exterior mesh contacts detected on recheck of changed areas. These are canopy checks only.
- Continuous roof traversal in both directions, 109.30 s walking and 66.41 s returning with sprint bursts. No airborne interval or health loss. Ground traversal took 99.30 s and required jump inputs near local X 91 and 277. Endpoints were set separately. Used temporary client steering through the Humanoid and keyboard input.
- The original curved roof failed the grocery transfer. Added a braced diamond-plate tread above the grocery awning. In the final playtest, climb the awning above the entrance, face away from the shop, back up slightly and move forward with jump. Reached the roof with 100 health. This connection was retested separately after the full runs.
- [Traversal logs](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/ArcadeTraversalChecks.txt) · [Mesh check](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/ArcadeContactAudit.luau) · [Footing check](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/ArcadeFootCheck.luau)
