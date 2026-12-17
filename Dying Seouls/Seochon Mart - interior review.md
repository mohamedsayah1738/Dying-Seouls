---
title: Seochon Mart - interior review
tags: [map, seochon, playtest]
---
# Seochon Mart interior
[[Seochon Mart - exterior review]] · [[Seochon Brief]] · [[Pilot - Tongin Market loop]]

![[Seochon Mart - interior.jpg]]

2026-12-16 · Studio edit on version 175, unpublished. Workspace → Pilot_SeochonMart → 09 • Interior. The raised entrance opens into the sales floor with Korean department signs, drinks, snacks, a checkout and a separate stockroom. Props are static. No loot or trading logic.

## Play check
The avatar walked from the street up the ramp, past the repositioned register, through the staff doorway and back outside with 100 health. A separate jump and climb from the entrance reached the awning with 100 health. No movement changes. Check the remaining exterior faces of this building and performance before repeating this layout.

## Recovery
ServerStorage → MartBeforeInterior175 holds the two original ground floor meshes (7 and 11 from V3_B306346782_Node), shutter and displaced props. The original exterior script records prop placement. [Interior build script](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/SeochonMartInterior.luau)

## Store interactions and food models
2026-12-16 · The exterior looks good to the user. Keep the current interior for now. The merchandise is placeholder art. The layout has not been verified against a specific mart interior in [[Seochon Real References]].

- [ ] Make doors players can open and close manually. Start with the stockroom as a suggested test. Check both sides, collision, multiplayer state and clearance on the entrance route. Automatic opening is optional only where the location warrants it.
- [ ] Replace placeholder merchandise with recognizable 3D food and drink models, varied shapes and original Korean packaging. Suggested first set includes ramyeon cups, snack bags, milk cartons and bottles.
- [ ] Plan other interactable store objects. Decide which items players can handle before adding loot mechanics.
