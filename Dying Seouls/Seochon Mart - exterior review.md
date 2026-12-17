---
title: Seochon Mart exterior review
tags: [dying-seouls, map, pilot]
---
# 서촌마트 · Seochon Mart

![[Seochon Mart - exterior review.jpg]]

[[Seochon Brief]] · [[Pilot - Tongin Market loop]] · [[Parkour To Do]]

Studio reported version 175. Workspace → Pilot_SeochonMart sits on the market side of V3_B306346782_Node, near X 179, Z −239. Exterior only. A shutter and closure notice cover a bay with existing collision. No building mesh, controller or neighboring business edits. Not published.

The green basket logo repeats on produce stands and cartons. A striped awning, hanging lamps and round projecting sign draw on vault photos 25 and 28 in References/Seochon/Real and [Seoul’s Tongin Market reference](https://english.seoul.go.kr/tongin-market/). A tipped basket, dropped fruit and one unlit lamp suggest an interrupted workday.

## Play checks
- Both directions along the market lane passed with 100 health. Repeated the forward sprint after the awning refit.
- The thin pitched awning initially failed the grab. With the flatter front deck the character climbed from the shutter approach and stood on top with 100 health.
- Final contact check found no intersections with queryable climb pieces, window blockers or wires. The rear routes, rooftop continuation and district-scale performance are untested.
- 293 parts in this prototype. Review visual quality and optimize repeated details before expanding. Await feedback before the café, van and pharmacy.

[Local build script](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/SeochonMart.luau)Update 2026-12-16 — The shutter bay now opens into [[Seochon Mart - interior review]].

## Street concept · 2026-12-17

![[Seochon Mart - street sunset concept.png]]

Generated from the exterior review for visual discussion. The proposed café, pharmacy, interrupted delivery and sunset establish the street palette. Shop positions are illustrative. Verify signage, light, reflections and playable clearances before treating this as a build target. No Studio edits or approval.

## Gameplay mockup · 2026-12-17

![[Seochon Mart - gameplay mockup.png]]

Generated estimate for a desktop view based on the earlier sunset concept and the original storefront screenshot. No Studio build or performance test. Keep the signage, warm and cool lighting contrast and clear street. Try a half-empty produce stand, a dead lamp and curb grime to restore the abandoned feel. Verify lighting and material detail at player height before expanding.

## Weathered green market · 2026-12-17

![[Seochon Mart - green abandoned.png]]

User preference — avoid uniform gray buildings. Give the market a green façade, soften blocky details and make the street feel abandoned. This concept pairs faded jade walls with forest green signage, brick café and cream pharmacy. Use empty display bins, a damaged awning and interrupted delivery to keep the road legible. Check the wear decals, foliage, lighting and performance in Studio before committing. Generated preview only.

## Jade façade · Studio playtest · 2026-12-17

![[Seochon Mart - jade playtest 185.jpg]]

Left is the approved visual direction. Right is the Studio client at the existing site under the market canopy. Studio reported version 185 at the start. Unpublished. No changes to the controller or district lighting.

- Updated Pilot_SeochonMart and surface colors and materials on V3_B306346782_Node. Added 210 decorative parts with collision, contact and queries disabled. New ACs are decorative. No truck, road or neighboring shop work in this pass.
- Backups of both originals are in ServerStorage → MartJadeBackup185. Restore corresponding models to their respective parents only if no subsequent changes need preserving.
- All 47 original collision, query or touch parts matched the backup for transforms, sizes, group and flags after testing. Player went in and out through the entry ramp and separately jumped from outside onto the awning deck. Health remained 100. Rooftop continuation, stockroom and district performance untested.
- Existing canopy rails visually cross upper windows. Compare against the softer, more weathered reference before repeating. Check player clearance around the decorative ACs during higher climbs.

[Build source](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/SeochonMartJade.luau)

## Muted jade and crate corrections · December 17

User wants 8.5/10 minimum visual quality. Review at street and interaction distances. Keep the logo and store name in separate areas. Avoid overlapping print and duplicate crate geometry.

![[Mart-Labels.jpg]]
![[Mart-Patina-review.jpg]]

Four visible crates replace six overlapping shells inside the same pallet footprint. The two hidden middle shells have no labels. Updated paint, local sign lights, support brackets and header, worn paving, drains and scattered stock. Shared canopy mesh remains intact. Studio edit only. Backup in ServerStorage → MartBeforePatina185.

Tested entry and exit, landing atop the awning and passing over the pallet with 100 health. After final cosmetic changes, all 47 original interaction parts matched the previous transforms, dimensions and collision flags. Checked the final appearance in Play. No custom PBR maps, rooftop continuation or performance validation. The surrounding gray buildings and pavement boundary remain visible. No visual approval yet.

[Source](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/SeochonMartPatina.luau)

Market roofing replaced separately in [[Tongin Market - supported canopy]].
