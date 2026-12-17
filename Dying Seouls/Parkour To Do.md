# Parkour To Do

Saved Dec 14 so we can pick it back up later. The goal is DL1-style parkour across the whole city.

## Where we are
- My honest rating of the city's parkour right now is 3/10.
  - Street to roof: 2
  - Street obstacles: 3
  - Roof network: 4
  - Landmarks: 1
  - Soft landings: 3
  - Building quality: 3
- Bus Wall: 5/10. Fill pass: 3/10.
- Built so far: the Bus Wall (version 91) and the whole-map fill (version 93): scaffolds, cars, barricades, trash, edge bars, 65 planks.

## What Mohamed wants
- Getting up on roofs shouldn't mean ledge jumping every time.
- The AC units against walls work well as ledges. Use more of that.
- The ground has nothing to do on it. It needs barrels, obstacles, and walls to ledge-climb and jump to other roofs.
- Rate every creation 1 to 10 against DL1 parkour.
- Plan placement first. Nothing thrown in randomly.
- Explain what will be done before touching Blender.

## Step 1: windows (checked)
- The "windows inside walls" were mostly Studio's selection outline showing through walls. The Roblox merged meshes match Blender.
- Real issues to fix during step 2:
  - 171 windows hang past the end of their wall.
  - About 85 windows float in front of their wall or sit too deep.

## Step 2: climbable walls (next)
- First: a plan PDF with route maps per district, for approval.
- A climb point every 6 to 8 studs: street shacks or kiosks, then awnings, then AC units or balconies per floor.
- Keep 4 studs of clearance in alleys.
- Nothing placed over windows or doors.
- Build one district first, then Mohamed tests it before the rest.

## Later steps
1. Street layer: shacks, kiosks, barrels, crates, low walls, fences.
2. Rooftops: water tanks, sheds, laundry lines, antennas, ladders between roof levels.
3. Landmarks: antenna towers, a crane with flags, ziplines.
4. Set pieces: school bus crash, traffic jam.
5. Re-rate the city out of 10.

## Also still open
- Car and truck colours (last step).
- Tree tops and pole crossarms clipping into walls.

## DL1 numbers to build around
- Jump height 3.1 studs. Grab height about 8 to 9 studs.
- Fall hurts from 20.2 studs. Fall kills at 37.2 studs.
- Sprint 18.6 studs/s. Scale: 3.1 studs = 1 m.

## Step 2 plan (Dec 15), waiting for Mohamed's OK
- Goal set by Mohamed: get the city's parkour from 3/10 to at least 8/10.
- Plan PDF: "Map Parkour Plan.pdf" (route maps per district).
- Measured today: only 14% of street spots are within 35 studs of a way up; 291 of 581 roofs can be reached from the street.
- Proposal: 334 climb columns (Pilot 95, West 128, Nuha 111). After: 93% of street spots within 35 studs, 578 of 581 roofs reachable.
- Climb column: kiosk or shack, awning, AC units, balcony, roof edge. Every step 8 studs or less. Nothing over windows or doors. Kit made in Blender (about 8 pieces), placed by script.
- Questions asked: is 35 studs the right density, start with Pilot, kit in Blender and placed by script.

## Step 2 built in Pilot (Dec 15, version 155)
- Mohamed approved: 35 studs spacing, Pilot first, kit made in Blender and placed by script.
- Blender: collection KIT_Climb (kiosk, dumpster, awning, AC unit in a steel wall cage, gas box, balcony, shop sign, crate stack, pipe). Backup: DyingSeouls_Models_backup_before_climbkit.blend. Export: RobloxExport\Seochon_ClimbKit.glb.
- Roblox: templates in ServerStorage.Seochon_ClimbKit, columns in Workspace.Seochon_Climb.Pilot.
- 89 of 95 columns placed (6 skipped: no flat wall at that spot). 332 pieces. Bottoms: kiosk 29, awning 24, crates 14, dumpster 2, AC unit up high in narrow alleys 20.
- Rules used: steps 6.4 to 7.5 studs, AC units zigzag 3 studs sideways so the next one isn't over your head, wall pieces checked against the window blockers (2 small overlaps left), 4 studs kept clear at street level.
- Found while testing: anything under about 1 stud deep counts as a thin rail, so AC units are now in a 2.4 stud deep steel cage. Gas box and shop sign are not used as holds.
- Parkour fix: the side ledge check now also starts further back, so you can grab the next AC unit while standing tight against the wall (ParkourClient findLedge).
- Tested in Play from the street to the roof: AC column (6 holds), kiosk (6), crates (6), dumpster (5), awning (2). All reached the roof. Some grabs needed a second Space press.
- Rating: street to roof in Pilot 7/10 (was 2). Whole-city parkour still about 3.5/10 until West, Nuha and the later steps are done.

## West review · Studio 160
- [[West climb review - Studio 160]] — 128 staged columns, five street-to-roof Play tests. Review 015 and 002 before Nuha.


## Priority change · 2026-12-16

Mohamed wants street and rooftop parkour in the current section before expanding. Work section by section. Defer Nuha climbing.

Proposed first section — Pilot around Tongin Market. Map one continuous loop through the market, up an existing climb, across roofs and back to street level. Check existing planks and drops before adding crossings. Provide a street bypass and test both routes in Play with the existing controller. Review the section before moving to West, then Nuha. See [[Map Fill Plan]] and [[Parkour Obstacle Plan]].

Planning update only. No Studio changes.
- 2026-12-16 · [[Pilot - Tongin Market loop]] built in Studio for review. Keep work in Pilot pending a full lap and feedback.

- [[Pilot support repairs - 2026-12-16]] · Pilot refit, six crossings and three full climbs tested. Partial wall readings and doorway access remain for review.


## Pilot feedback · 2026-12-16
Current repair pass acceptable for now. Plank seating and telephone wires deferred to [[Fix List]]. Next proposed work is a continuous lap of [[Pilot - Tongin Market loop]] and its street bypass, then a second street route in Pilot that connects back to the existing rooftop network.

### Pilot street design · 2026-12-16
Pair the next street route with the Korean storefront and delivery vehicle direction in [[Seochon Brief]]. Proposed first review block near Tongin Market includes a grocery delivery stop, café and pharmacy. Check logo readability from the street and verify the parked vehicle, signs and awnings leave the existing route and bypass playable. Other landmarks are ideas for district planning.See [[Pilot fit and street test 175]] for placement rules, live tests and remaining checks.
