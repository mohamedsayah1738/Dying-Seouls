---
title: Pilot support repairs
date: 2026-12-16
tags: [dying-seouls, map, parkour]
---
# Pilot support repairs

Follow-up to [[Parkour support audit - 2026-12-16]] and [[Pilot - Tongin Market loop]]. Studio place 135913109393772, work started on version 160. No publish.

## Changes

- Refit 47 Pilot columns. Added 21 AC holds across 13 columns where the original height sample reached a lower building ledge. Total 353 pieces in 89 columns.
- Fitted steel brackets on 155 wall-mounted pieces in the repaired columns. The brackets are visual supports and have no collision. Added a physical timber pallet at 081, moved a trash prop clear of 078 and shifted 021 out from the building lip.
- Six rooftop crossings (329, 332, 334, 339, 342, 345) now have timber decks, steel rails underneath, painted edges and approach ramps. Shifted 329 away from a roof corner. In Studio see Seochon_Fill/plank, Seochon_Climb/Pilot and Seochon_Parkour/Pilot_Supports.
- Originals are in ServerStorage/Pilot_PreSupport_160. The models ending in _Fit1 are intermediate versions. [Local repair and inspection scripts](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/SupportChecks/Repair160) record the sequence for this specific map state. Do not rerun build steps over the completed work.

## Verification

- No completely unsupported wall pieces in the nine-point check, no flagged ground gaps or buried bases. 34 wall pieces still have partial readings near corners or trim. Partial readings need visual review. No intersections with window blockers or neighboring Pilot columns detected in the climb pieces.
- Play using the existing movement controller. Climbs 060 and 081 reached the roof. All six crossings passed a one-way walk from before the ramp to beyond the far end with 100 health. Staged test starts, no teleport between holds.
- Pilot 047 reached the higher roof using the added upper hold after moving sideways and forward on the kiosk. A stationary attempt missed. Test approach forgiveness with the player.
- All six updated crossings have both ends on roofs in the endpoint check. The remaining 15 flagged planks are outside Pilot. No separately named door geometry was found in Pilot, so door clearance is not certified. The remaining climbs, reverse crossings, full loops and performance have not been playtested in this pass.
- Keep focus on Pilot. No changes to West, Nuha or movement scripts. The exact route in the original screenshot remains unidentified.