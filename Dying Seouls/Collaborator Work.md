# Collaborator work

What the co-developer has added, as found in Studio. Roblox doesn't record who changed what, so "new since" means compared with the last check.

## Found 2026-11-28 (new since the evening of 2026-11-27)
- Map > CityDetail: four fully detailed buildings with interiors: old residential, shop storefront, officetel office, commercial shop. About 8,700 parts, built by ServerStorage > CityKit (generator with furniture, doors and windows).
- StarterPlayerScripts > CityLights: lights tagged "CityFlicker" stutter and drop out now and then (2 tagged so far). Runs on each client.
- ServerScriptService > ParkourServer: grew by about 1,000 characters (no older copy to compare against).

## Already in the game (date unknown)
- Doors and windows: E to use, sprint into a door to shoulder it open, doors can be locked, jammed, or need a keycard. Sliding windows too.

## Parkour rewrite (Nov 30)
- Mohamed is redoing the parkour himself; the old version isn't good enough.
- Problems in the old version to avoid:
  - Ledge hanging glitches when looking around.
  - A weird flicking noise at the end of a roll.
  - Vaults automatically over anything. Vaulting should only happen when the player wants it.
