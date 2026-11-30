# Plan and Risks

## 1. Test in Roblox early
- About 630 buildings exist in Blender, and none have been in Roblox yet.
- Unknowns: how baked textures look, single-sided walls, collision, phone performance.
- Next: export one small block (one street) to the empty test place and test it on PC and phone.

## 2. Small playable slice
- One street with parkour, one zombie type, one weapon, one night.
- This proves the fun and shows where systems clash.

## 3. Map built for parkour
- Ledges at climbable heights, rooftop routes, things to land on.
- Real edges, with simple collision that matches the visuals.
- Check heights and gaps against the collaborator's parkour system.

## 4. Rules and copyright
- Gore needs the right maturity rating; check the current Roblox rules first.
- Copy Dying Light's feel, not its names, sounds or UI.
- No real Korean brand logos; use made-up shop names.

## 5. Online feel
- The player's computer runs moves and attacks instantly, and the server checks them (this also stops exploiters).

## 6. Collaborator
- Agree who owns what. Use Rojo + Git for scripts and packages for assets.
- Back up before merging.

## 7. Mobile
- Use simple context buttons: one for jump/climb and one for attack.
- Lower quality on mobile:
  - Roblox lowers shadows, draw distance and effects by itself.
  - Our scripts can also turn off extras on phones.
  - But memory is the hard limit: textures and meshes still have to fit, so keep texture sizes and mesh counts sensible from the start.

## 8. Scope
- First version: one district, a few zombie types and a short story. Grow it later.
