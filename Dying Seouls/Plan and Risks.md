# Plan and Risks

## 1. Test in Roblox early
- Seochon is already in the Testing place. See [[Parkour Obstacle Plan]] and [[Fix List]] for imports and map repairs through Dec 12.
- Unknowns: how baked textures look, single-sided walls, collision, phone performance.
- Check a representative street in Testing on PC and phone before expanding the rollout.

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
