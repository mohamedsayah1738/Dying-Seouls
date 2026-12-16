---
title: Map Handoff - 2026-12-15
date: 2026-12-15
tags: [dying-seouls, map, handoff]
---
# Seochon map handoff

[[Map]] · [[Seochon Brief]] · [[Map Fill Plan]] · [[Parkour To Do]]

## Review status

The [handoff PDF](file:///C:/Users/digit/Downloads/Dying%20Seouls%20Map%20Handoff%20for%20ChatGPT.pdf) reports DYINGSEOULS Team Create v156, place 135913109393772. Studio was disconnected during review. No builder was run and no map or animation changes were made.

| Area | Reported buildings | Climb column status |
| --- | ---: | --- |
| Pilot / Tongin Market | 155 | Handoff reports 89 of 95 columns and 332 pieces in v155 |
| West | 203 | 128 planned locations |
| Nuha | 223 | 111 planned locations |

I compared the coordinate lists in the PDF and [Climb Column Builder.lua](file:///C:/Users/digit/Downloads/Climb%20Column%20Builder.lua). Both sets match. Actual placements and clearances still need verification in Studio.

## Builder risks

> [!warning] Do not run the supplied file as-is
> The script defaults to West. Both point lists are in comments and the active POINTS table is empty. ClearAllChildren runs before placement, so the script could erase existing West columns and leave the folder empty.

The builder can accept a position with remaining window overlaps. Check the WindowOverlaps attribute. Validate the district folders, kit and point count before building into a temporary folder. Preserve existing columns until the replacement passes inspection.

## Next map checks

- [ ] Confirm the place, saved version and existing columns in Studio. Preserve ledges, window blockers, terrain collision and movement code.
- [ ] Check West first, then hilly Nuha. Inspect elevations from above and verify window clearance.
- [ ] Test kiosk, awning, crate stack, dumpster and raised AC starts in Play. Record counts, screenshots and [[Performance]] findings. Track defects in [[Fix List]].

The handoff targets a street-to-roof route within 35 studs, 4 studs of street clearance, 4.8 overhead, AC depth of 2.4, sideways offsets of 3 and at most 7.5 between holds. See [[Parkour Obstacle Plan]]. The proposed follow-up order is street details, roof routes, landmarks and set pieces.

## Studio follow-up · version 160

Connected in Edit mode to place 135913109393772. This supersedes the disconnected status above. Read-only checks confirmed 155 Pilot, 203 West and 223 Nuha buildings. All 128 West and 111 Nuha planned points each resolve to one building. All five starting kit models exist. Seochon_Climb contains only Pilot with 89 columns and 332 pieces.

### Window clearance for [[Fix List]]

GetPartsInPart against Seochon_WindowBlockers found four intersecting parts among 1,550 Pilot parts. These are collision-query results. Visual obstruction and gameplay impact need inspection.

- 052 (V3_B307148948) has two AC parts intersecting and a stored overlap flag.
- 074 (V3_B306346773) and 084 (V3_B306350781) each have one awning part intersecting despite no positive stored flag.
- 083 (V3_B307150027) has a stored flag but no detected part intersection. The builder uses padded clearance boxes.

Check actual geometry as well as stored flags on future placements. No changes to Studio, no Play test and no publish.