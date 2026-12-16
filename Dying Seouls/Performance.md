# Performance

Mohamed asked (Dec 15) to keep the game from lagging as districts get added. Seochon is 1 of 11.

## Plan (do this for every district)
- Measure after every district: part count, memory, frame rate, and on a weak phone.
- Keep streaming on. Load interiors and small props only nearby.
- Far-away buildings get simpler versions.
- Reuse shared kit meshes instead of unique copies.
- Clean up test leftovers and old backups.

## Seochon baseline (Dec 15, version 156)
Measured in Studio on Mohamed's PC.

### Workspace
- 47,644 parts (18,376 mesh parts), 54,666 instances.
- 14,549 different meshes. Almost every building piece is its own mesh. This is the biggest memory cost.
- Invisible helper parts: 29,204 (61% of all parts).
  - Seochon_Ledges: 17,577 (ledge hang points, used by ParkourClient).
  - Seochon_WindowBlockers: 11,627.
- Biggest visible folders: TerrainCollision 3,585, Pilot buildings 2,482, Props 2,391, Climb columns 1,550.

### ServerStorage
- 28,788 instances, mostly old leftovers:
  - RBX_ASSISTANT_ANIMGEN 8,564, PreFootingClips 5,937, PreviousLocomotion 4,391, RBX_ANIMSAVES 2,796.
  - Backup_RemovedBuildings 4,197, Backup_StripFix 870, Backup_NuhaB 482.

### Streaming
- On. Target radius 1024 studs, min radius 64, pause outside loaded area.
- Seochon is about 2,400 studs wide, so a player loads 36,000 to 42,000 of the 47,600 parts (75 to 90%). Streaming barely helps with one district.

### Play test (Studio)
- 60 fps at spawn, Pilot middle and Nuha middle (Studio caps at 60).
- Memory: about 3.8 GB, but in Studio the game and Studio share one process, so this number is not the real player number.
- Real numbers need a published test: open the game on a phone and press F9 (Developer Console, Memory tab). Do this once as the true baseline.

## What would cause lag at 11 districts
1. Unique meshes: about 14,500 per district, about 160,000 for 11. Fix: build walls, windows and roofs from shared kit meshes.
2. Helper parts: about 29,000 per district, about 320,000 for 11. Fix: keep ledges and window blockers as data and only create the ones near the player.
3. Streaming radius 1024 is big for phones. Fix: try 512 to 600 and check the view distance still looks good.
4. ServerStorage leftovers. Fix: delete old animation saves and backups once Mohamed OKs it.
