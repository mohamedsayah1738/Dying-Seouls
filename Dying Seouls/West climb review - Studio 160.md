---
title: West climb review
tags: [dying-seouls, map, parkour]
---
# West climb review

[[Map Handoff - 2026-12-15]] · [[Parkour To Do]] · [[Map Fill Plan]]

Studio place 135913109393772, starting version 160. Review folder in Workspace under Seochon_Climb → West_Review. No publishing or changes to Nuha, movement scripts, existing ledge data or terrain.

## Placement

128 columns on the planned buildings, 577 pieces. Starts include 65 awnings, 41 raised AC units, 10 crate stacks, 10 dumpsters and 2 kiosks. The farthest start is 33.43 studs horizontally from its proposed point. This measures displacement from the plan, not citywide coverage. Column 085 uses tighter window clearance on a slope. Column 102 moved 2 studs along the wall to clear 057.

Pilot 052 and 074 moved along their walls, and 084 was refitted with a raised AC start. Backup models are in ServerStorage → MapBackup_PreWest160. Pilot 083 retains its clearance warning. No part intersection was detected there.

## Checks

- Checked 4,237 parts in Pilot and West against queryable window blockers and other columns. No intersections after corrections.
- West had no hold-to-hold or final roof rises above 7.5 studs after the starting obstacle. Vertical rays at hold centers found no West pieces blocking the first 4.8 studs overhead. This does not guarantee full avatar clearance on every approach.
- Play tests used the existing character controller. Each trial started by positioning the avatar at street level, then aiming the camera and using movement and jump inputs. No teleport between holds.
- West 005 raised AC, 056 kiosk, 085 awning and 002 dumpster reached the roof. Face the wall on 002 for the second grab. Aiming sideways there dropped the player.
- Pilot 052, 074 and 084 and West 001 passed first-hold tests only.
- West 015 crate stack reached the building roof after stepping sideways on the crate before the second grab. The roof underfoot was at Y 47.05, about 0.57 below the edge. This approach is less forgiving.
- The Edit camera was positioned at 085 for review. The middle AC is close to a window corner in this view. Recheck the visual margin before sign-off.

## Pending

Review 015 and 002 for ease of use. Five West routes received full climbs. The other 123 still need full traversal checks. Door access, complete alley clearance and performance have not been certified. Hold Nuha for user review. Local check scripts are in [West-Review-160](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/West-Review-160). The scripts record this specific setup and should not be rerun over an existing district.