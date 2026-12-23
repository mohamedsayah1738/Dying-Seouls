# Hang controller fix - test results

See also [[First person arms V7 - test]].

## 22 Dec, test copy only
- ParkourClient line 978 `local held = rawMove()` hid the hang CFrame `held` (line 362). Renamed to `moveInput` on lines 978, 982, 994, 1042. Line 1122 unchanged. 4 lines changed. ParkourClient 45963:257814752. V7 module + flicker fix unchanged (35655:544922732).
- Retest on L15693 (test-only step under it, removed after):
  - Hang: works (Ledge Catch -> Ledge Hold, "hang L15693").
  - Shuffle right 5.9 studs, shuffle left back to start: works.
  - Drop (S): works, lands on the step.
  - Back to sprint: arms on at 11.6 studs/s, off when stopping. No double arms anywhere.
  - First-person arms off for the whole hang, real arms shown, then back for the sprint: correct.
  - Pull up: does not happen. Nothing is there to stand on.
- Found: L15693 floats in the air. No building, roof or wall around it (only empty terrain, ground 78 studs down). All 19 Seochon_Ledges groups fail the same check (no wall or floor at any ledge). Ledges span y 88-331; buildings span y -19 to 219. No single vertical offset lines them up (best 7 of 174).
- So hanging only works where the ledge data is, not on real buildings, and pull-up can never find a top. This also explains why hang could not be triggered on AC units earlier. Vault and climb are fine because they use the real geometry.
- Not fixed: needs the owner's call (rebuild or re-align Seochon_Ledges).


## Independent geometry check
In the Hybrid test place in Edit mode, L15693 is at Y 108.55. A downward ray one stud inward hit merged glass at 29.06, roughly 79.5 studs lower. This is a placement problem at that marker independent of playtest streaming. L00001, L15693 and L18001 have the same stored positions to 0.01 stud in the pre-V5 backup and five local test files. Current shared place not verified. Recommend a read-only registration check with rotation and translation before any rebuild. Keep backups and validate roof support, front clearance, links and pull-up space. No map or script edits.

## Studio ledge registration retest
Main place 135913109393772 inspected read-only at version 230. All 17,577 center probes one stud inside the old markers missed a solid top within one stud vertically. Main still has the held variable shadowing issue. Test copy inherits Claude's moveInput fix and V7 r4. No controller or animation edits in this pass.

Local test only in Documents\ChatGPT\DyingSeouls\LedgeAudit\LedgeTest.rbxl. Applied world Y rotation -14.8847 degrees then translation (-88.899, -102.56, 276.302). Restored L15693 to within 0.05 studs of the top. 730 failed center and both side support probes. Refit 31 using three consistent wall/top intersections. Parked 699 unverified records untagged in ServerStorage/UnverifiedLedges with original group stored. Cleared 23 link fields with prior values retained. 16,878 active. 88 still need center support review. Probe success alone does not establish grab or landing clearance.

Staged airborne approach followed by Studio keyboard input. Hang, right and left shuffle, pull-up and standing observed in logs at L15693, L18269 and L13889. Repeated L15693 and L18269 after selective repair and Play restart. Normal-speed recordings FinalTest.mp4 and L13889.mp4 in same directory reviewed via sampled frames. External observer camera restored head visibility during capture. No continuous playback assessment, detailed palm closure approval, full route or multiplayer pass. Inspect unresolved spans before integration. Main game unchanged.
