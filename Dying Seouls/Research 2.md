---
tags: [research]
---
# Research 2 (Nov 30 2026)

Follow-up to [[Research]]. **Only the first Dying Light (2015) is our reference.** Dying Light 2 and The Beast are left out on purpose.

For this round I read two full GDC talk transcripts, cloned and read the code of 12 GitHub repos, and read the articles and docs linked under each section. Nothing here has been built yet. It's all reference for when we start each system.

> [!note] What I couldn't open
> - The Roblox DevForum was down for maintenance during this research, so a few forum threads are summarized from search results rather than read in full.
> - YouTube blocked the video pages, so I used written transcripts saved in a GitHub repo.

---

## 1. Parkour

### The Dying Light GDC talk (full transcript read)
Talk: "Parkour: How to Improve Freedom of Movement in First-Person Games in 20 Simple Steps", Bartosz Kulon (Techland), GDC 2018. Video: https://www.youtube.com/watch?v=uikbLyi-cug
I read the transcript saved in github.com/DCCStudios/F4-Parkour (docs folder).

**Finding ledges**
- A ledge is just a start point, an end point and a forward direction. That's enough to start a climb.
- They first placed ledges by hand and ended up with 50,000 on one map, which still wasn't enough. It was unmanageable and used too much memory on old consoles.
- What replaced it was runtime detection, in four steps:
  1. Fire several forward traces at the obstacle in front.
  2. For each hit, check there's room above and below for the body.
  3. Fire a vertical trace to find the exact edge.
  4. Do the same to the left and right, pair the points (with angle limits), sort by distance and look angle, then do a final space check.
- They used traces instead of collision queries because their physics engine only returned query results a frame late, which was too slow.
- Side effect: level designers now had to make every rooftop and backyard look good and play well, because players could reach all of it.
- To keep it fast, they batched geometry around the player and optimized for many traces that share the same direction and length (their "carpet of traces").

**Hanging**
- If there's no room to stand on a ledge, the player hangs instead. They added this late because they wanted as few stops as possible.
- Hang detection allows about 10 cm above for the hand but needs more space below for the hanging body. Shimmying sideways needed extra detection work.

**Jump assist (3 rules)**
1. If the player presses jump a bit early, wait for a better moment: when a wall or ledge is right ahead, or they've just started to fall. This gave about 1 extra metre of jump range at full speed.
2. Allow a jump a moment after walking off an edge (coyote time). Be careful, because it can look wrong to other players in co-op.
3. If the player jumps over an obstacle without quite touching it, still let it count, within about 20 cm.

**Climb animation**
- Pick a start pose from a small set: 4 for a straight ledge, 1 for a ledge you can't climb over, and 2 per side for steep ledges.
- Blend into it with a "begin" state whose length scales with the player's speed, so the player doesn't slow down.
- The first version played a full cutscene-like climb, and taking control away felt terrible. The fixes:
  - shorter climbs;
  - let the player start walking while the camera is still finishing the climb;
  - let the player look around freely during the climb.
- They let the player climb in the direction they're facing instead of the ledge's direction, so the player can stay in a straight line.
- Hands sinking into walls were fixed with IK, giving each hand about 40 cm of room to adjust.

**Controls and feel**
- Air control is 100% because the city geometry is complex.
- They made you hold the button to grab a ledge. Picking a ledge automatically by where you're looking never worked reliably.
- They tested an Assassin's Creed-style automatic free-run and rejected it because it removed skill and satisfaction.

**Motion sickness** (a journalist threw up at a demo)
- Never move the camera backward while the body moves forward.
- A tiny dot in the middle of the screen gives the eyes something to anchor on.
- Players sitting closer to the screen get sicker.

**Hidden assists players never notice**
- Steer the player slightly so they don't fall off narrow beams or rooftop edges.
- Nudge the player sideways while running so they don't clip walls.
- Step up automatically onto obstacles under about 40 cm.

**Ways down**
- Land in dumpsters, on cars or in water.
- Slide down ladders and pipes.
- Ziplines.
- Roll to break a fall.

**Ideas they listed for the future**
- Turning while shimmying.
- Wall runs.
- Hands touching walls when running past them.

### Brink's SMART system (full transcript read)
Talk: "Vault, Slide, Mantle: Building Brink's SMART System", Arne Olav Hallingstad (Splash Damage). The transcript is in the same F4-Parkour repo.
- Their first prototype used live traces only and took a couple of days to build. In the worst case it needed 8 traces per player per frame.
- The shipped version reads ledges from a precomputed navmesh instead, so the AI can use the same moves as players.
- Moves were sized relative to the player's height:
  - vault: about 0.4 to 3.8 times the step height;
  - mantle: about 0.8 to 1.4 times the player's height.
- Look pitch decides between moves: looking up picks the high move (mantle), looking ahead picks the low move (slide).
- Each move is a curved path from start to end with collision turned off. The time is based on incoming speed and distance, and the climb slows down a bit as you pull up.
- After a vault, you keep your momentum and can steer a little, which makes movement flow.
- Lesson: they spent six months prototyping and tuning numbers before full production.

### Dying Light design notes from interviews
- Movement came first; levels, missions and combat were built around it. Zombies were given different climbing abilities so escaping still has risk. Valuable loot is placed in hard-to-reach spots on purpose. https://www.mcvuk.com/development-news/the-vaulting-dead-implementing-first-person-parkour-in-dying-light/
- The parkour button reacts after a tiny delay, tuned in very small steps, because players press too early. (Same article.)
- They worked with traceurs and consultant David Belle (the founder of parkour) to keep moves practical. They also filmed runners with GoPros to study first-person framing. (Same article.)
- DL1 had no wall run; Kulon listed it only as a future idea in the talk.
- **Grappling hook:** unlocked at Survivor level 12. It uses a meter that recharges, and only fully locks for a few seconds if you empty it. https://dyinglight.fandom.com/wiki/Grappling_Hook_(skill)

### Roblox code I read
**Voloknoxxx/tlou_rb ("Last Stand")** is a Roblox stealth-survival game with parkour and zombies. It's the closest match to our game.
- MovementController:
  - Probes forward for a wall, then casts down from above and ahead to find the top.
  - Climb height decides the move: vault up to 3.4 studs, mantle from 2.2 to 6.5 studs.
  - The client predicts the move and the server checks it and makes the climb noise.
- Stamina: a mantle costs 12, a vault half that. At zero you're exhausted until it recovers past a set level.
- WalkSpeed ramps up and down instead of snapping, which gives movement weight.

**meltedlamp/floating-sky-palace** has Assassin's Creed-style free-running in Roblox.
- Config values to borrow:
  - climb speed 9 studs/s;
  - walls count when steeper than a 0.55 normal;
  - mantle 0.5 s;
  - wall run 1.0 s at 30 studs/s with gravity growing during it;
  - roll protects falls up to 65 studs;
  - falls of 120 studs or more are fatal.
- You catch any wall or ledge you touch while falling.

**6Lilith6/PARKOUR** is a PICO-8 game, but its README has a very good move list:
- 3 vault types by speed: climb-over (loses speed), vault, and speed vault (gains a bit).
- Cat leap: a faster pull-up if you arrive fast.
- Wall run length depends on entry speed, gravity grows during it, and you can't run the same wall twice.
- Tic-tac: each wall kick without landing gets weaker.
- Safety roll before landing, and a hard landing with a short stun if you don't roll.
- A "flow" meter: clean moves raise top speed and mistakes reset it.

**Roblox DevForum advice** (from search; the forum was down):
- Build it as a small state machine (Grounded, Falling, Vaulting, WallRunning), one move at a time.
- The client predicts; the server checks cooldowns, stamina, position and whether the target is reachable.
- Run raycasts in one Heartbeat loop, not one loop per player.
- A devlog suggests:
  - two rays, one from the head and one from the root part, for ledges;
  - parallel scripts for raycasts;
  - attributes instead of BoolValues;
  - no BodyVelocity for ledge climbs.

**Our collaborator's parkour already exists.** Compare it against these before changing anything, and back it up first.

---

## 2. Combat

### How DL1's combat works
- **Stamina is for fighting.**
  - Every swing costs stamina. A big two-handed weapon can take about 2/3 of the bar in one hit.
  - The bar only shows when you attack. The trick is to hit, back off and let it refill.
  - Higher Power level means more stamina for fighting.
  https://steamcommunity.com/sharedfiles/filedetails/?id=2540629480
- **Weapons wear out.**
  - Each weapon has durability, a set number of repairs, and upgrade slots. When durability gets low it shows "Weapon Ineffective" and does less damage, and eventually it breaks.
  - About 120 weapons in total.
  https://www.accelerated-ideas.com/news/dying-light--weapons-upgrades-and-mods.aspx
  - **Rarity colours:**
    - The order runs white, green, blue, purple, orange.
    - The top "Premier" tier has yellow icons and 6 repairs; orange gets 5.
    - Common white and green weapons are throwaway, with only one or two repairs.
    https://dyinglight.fandom.com/wiki/Gold-tier_Weapons
  - **Two kinds of upgrade:** up to 3 stat mods (damage, handling, durability) plus 1 blueprint that adds an effect like fire or shock.
- **Blunt vs sharp:**
  - Sharp weapons cut off limbs.
  - Blunt weapons break bones, shown with an X-ray effect, and can stun. A stunned enemy can then be finished with a skill.
- **Kicks are a weapon:**
  - The kick never wears out, and a kick plus a head stomp is a classic DL1 combo. Kicking zombies off roofs is a tactic.
  - Dropkick unlocks at Agility 4; Stomp at Power 9.
  https://gamerant.com/dying-light-definitive-edition-best-skills/
- **Biter grab:** Biters grab you and you mash a button to break free. This can stop you dead and get you surrounded. A later skill, "Instant Escape", breaks free in one press and stuns the Biter. https://dyinglight.fandom.com/wiki/Instant_Escape
- **Power skills** add:
  - weapon throw;
  - stun kicks;
  - charged power attacks (heavy weapons spin);
  - drop attacks and ground slams from above;
  - takedowns on stunned enemies;
  - neck snaps from behind;
  - curb stomps.
- **Agility skills** add dodge, dropkick, slide kick, a grapple throw and a running tackle.
- What players liked:
  - DL1's combat feels weighty because of the camera movement, animations and squelching sounds, and enemies spin and stagger when hit.
  - Some say early weapons feel weak. Early on, DL1 expects you to stay on rooftops and avoid fights.

### Making hits feel heavy (game-feel research)
- The four core tools: hit-stop (a tiny freeze on contact), screen shake, a flash on the target, and knockback. Each is almost invisible on its own; together they sell the hit.
- Tune hit-stop first, until a light hit and a heavy hit feel different with everything else off. https://gamedesignerx.com/blog/hit-feedback-in-frames-designing-impact-with-hit-stop-shake-and-knockback
- Shake needs a budget, especially in first person, or players get motion sick.
- Rough frame timings as a starting point:
  - light attack: 4–6 frames wind-up, 2–3 active, 6–8 recovery;
  - heavy attack: 14–20 wind-up, 4–6 active, 16+ recovery.
  https://mygamedesign.com/how-do-you-make-melee-combat-feel-crunchy-and-satisfying/
- Classic talks to watch: "Juice It or Lose It" (Jonasson & Purho) and "The Art of Screenshake" (Jan Willem Nijman).
- "Attack pull", a slight tug toward the enemy you're swinging at, helps in first person because depth is hard to judge.

### Roblox melee code
- **RaycastHitbox 4.01** (TeamSwordphin). Free with no credit needed. It casts rays between attachment points on the weapon every frame while the swing is active. Code: github.com/TeamSwordphin/raycastHitboxRbxl (cloned and read).
- **ShapecastHitbox**, same author: the newer version using block and sphere casts. Tip: use several small casts per weapon, not one large one.
- **StrawhatJayy/roblox-combat-framework**: a clean structure to copy.
  - Each attack goes Idle → Windup → Active → Recovery, and can be interrupted by Stunned.
  - The server owns the hitbox and damage, and the client only sends which attack it wants.
  - Requests are rate-limited.
  - The README says the code isn't verified in Studio, so use it for the structure only.
- **tlou_rb CombatService**: server-side damage, a shove melee, and headshot multipliers.
- All of these need checking for hidden scripts before going in our game.

---

## 3. Zombies, AI and night

### Dying Light's infected (for our roster)
- **Biter**: slow and the most common. Weak alone, dangerous in groups. Easy to escape by climbing. At night they become faster and stronger.
- **Viral**: recently turned, fast, and climbs. Drawn to loud noise like gunshots and explosions.
- **Goon**: a giant with a rebar that slams the ground.
- **Toad**: spits acid from rooftops and car roofs.
- **Bomber**: explodes up close.
- **Demolisher**: the "tank", throws cars and debris.
- **Screamer**: an infected child that stuns you and calls others.
- **Volatile**: night only.
  - Climbs as fast as the player.
  - Pounces up close and spits from range.
  - Burns in UV light and runs for the dark at sunrise.

Sources: https://dyinglight.wiki.gg/wiki/Dying_Light, https://twinfinite.net/2015/02/dying-light-combat-guide, https://segmentnext.com/dying-light/volatiles

### How DL1's night works
- **Timing:** night runs 21:00–06:00, with screams at 20:57 as a warning. On Normal, a full day is 64 minutes of real time and night is 7 minutes. https://dyinglight.fandom.com/wiki/Night
- **The warning:**
  - Crane's watch beeps and the screen says "Night is coming."
  - Howls fill the sky.
  - A radio warning says, "The nightmares are walking. Don't let them see you."
  - The beeps become a fear trigger on their own.
  https://gamesradar.com/games/horror/ten-years-later-dying-lights-night-time-psychological-warfare-is-still-one-of-the-strongest-hooks-in-horror-gaming-history
- **Getting spotted:**
  - Volatiles and Night Walkers show their sight cones on the minimap.
  - A chase starts when their alert meter fills, when you hit one, or when you kill a Bolter.
  - After you break line of sight, their cones grow a little while they search.
  - Goons and Toads have bigger, hidden cones, but being seen by them doesn't start a chase.
- **4 chase levels**, shown as red markers by the minimap. Higher levels mean more and angrier pursuers who give up more slowly.
- **Ending a chase:**
  - reach a safe zone (UV lamps at the entrance);
  - break line of sight long enough;
  - survive to 06:00 (Volatiles run for dark areas).
  UV flashlight and UV flares make a short-lived safe spot and can blind Volatiles.
- **Night Walkers:** a Biter can suddenly turn into one, loudly. Kill it during the change to avoid a chase. They can call Volatiles.
- **Bolters:** rare, they feed on bodies and run when they see you. Killing one in a single hit (from behind or at range) is rewarded.
- **Rewards:**
  - double Power and Agility XP at night;
  - breaking a chase gives Agility XP based on its length and level;
  - a dawn bonus only if you stay out and watch the sunrise.
  Sleeping in a safe zone skips to about 07:00 and forfeits the bonus.
- **Flashlight:** only Volatiles react to it, and only slightly. Detection is mostly about their sight cone and how you move. Survivor Sense shows Volatiles, Night Walkers and Virals through walls.
- **Why it works:**
  - Most night content is optional, so going out is the player's choice.
  - Darkness itself makes you nervous ("do I have time for one more mission?").
  - Day makes you feel strong; night makes you feel weak.

### Korean zombie flavour (fits our Seoul setting)
- Jeon Young choreographed the zombies in Train to Busan, Kingdom and Peninsula. Train to Busan's movement was based on rabies and Kingdom's on sleepwalking. The zombies move bizarrely, bump into things and sprint, all without CGI. https://www.korea.net/NewsFocus/Culture/view?articleId=188470
- Korean zombie stories focus on the sadness of watching people you know turn (All of Us Are Dead) and on criticizing society (Kingdom, Train to Busan).
- Train to Busan works because everything that isn't a zombie is realistic and mundane. That's a good match for our real-Seoul map.

### Roblox zombie code I read
**tlou_rb ZombieService + NoiseBus** is the best example I found.
- One shared noise system: every sound (footstep, gunshot, glass, door, scream) is sent out with a position and range, and zombies listen for it.
- Noise ranges:
  - walk 16 studs, sprint 44, crouch 5, prone 2;
  - in grass it's 0.4×.
- Three zombie kinds:
  - **Walker**: chase speed 13.5, sight 90 studs with a 105° cone, hearing 46, smell 34. It must see you for 1 s before it locks on.
  - **Runner**: chase speed 25 and spots you in 0.45 s.
  - **Clicker**: blind, hears up to 120 studs, does 34 damage.
- States: Idle → Investigate → Chase → Attack.
  - Each zombie remembers your last position for a few seconds, then goes to check it.
  - When one starts chasing, it screams (a noise with a 55-stud range) that pulls in others.
  - If it's stuck for 1.4 s, it shuffles sideways.
- Crouching makes zombies take 1.5× longer to notice you; going prone, 2×.

**mendezingridvanessa85-blip/roblox-IA-Zombie**:
- The server controls everything.
- States: Idle, Patrol, Chase, Attack, Stunned and Dead.
- It plans several candidate routes and scores them by distance, turns, climbs and jumps.
- It predicts where the target is heading, remembers the last known position, and recovers from getting stuck.
- Debug lines draw the routes.

**SimplePath** (Zeref-Z/RBLX-SimplePath) is a popular wrapper around Roblox pathfinding. Read it.

### Running lots of zombies on Roblox
- **Parallel Luau:** NPC logic and raycasts can run on several CPU cores, but only if they're split across separate Actors. Scripts under the same Actor still run one after another. https://create.roblox.com/docs/scripting/multithreading
- **Pathfinding costs:**
  - Make materials or zones cost more for the pathfinder (water, a crosswalk, rubble).
  - math.huge makes something impassable.
  - Turning on "Navigation mesh" in Studio shows where agents can walk.
  https://create.roblox.com/docs/characters/pathfinding
- **DevForum tricks** (from search):
  - Despawn zombies nobody can see.
  - Scan for targets less often when no player is near.
  - Don't use .Touched for damage.
  - Keep a simple invisible body on the server and draw the full zombie on each player's computer.
  - BulkMoveTo for moving many at once.
  - One dev reported 100 zombies with no slowdown on a weak PC.
  - Another moved 1,000 bodies more cheaply with Motor6D.
- **Flow field:** a grid that tells every zombie which way to step toward the player, computed once for the whole horde instead of once per zombie. Good for hordes; example in github.com/jdseo921/zombie-nav-demo.

---

## 4. Quests and story

- **DL1's story is linear:**
  - The story quests run through two areas, the Slums and then Old Town (reached through the sewers), plus a short section at the Antenna.
  - Story quests give large Survivor XP rewards, for example 15,000 for "The Saviors".
  https://dyinglight.fandom.com/wiki/Quests_(Dying_Light)
- **Plot setup:**
  - Crane is an undercover GRE agent sent into quarantined Harran to find Rais, who holds a file.
  - The Tower survivors depend on GRE airdrops. Rais's gang steals them, including Antizin, the drug that slows infection.
  - Crane is ordered to lie to the Tower, saying the supplies were looted.
  https://en.wikipedia.org/wiki/Dying_Light
- **DL1's story was criticized:**
  - The GRE keeps telling him to remember "what's at stake" without explaining it.
  - The hero's motives are unclear.
  - The side quests were praised as clever, even the fetch ones.
  Lesson: give the player a clear, personal reason.
- **Things to do in DL1's world:**
  - 44 side quests.
  - Safe zones you capture by clearing them and turning the power back on.
  - Airdrops to race the bandits for.
  - Random encounters with survivors.
  - Light traps you trigger with a remote to distract zombies.
  - 8 Quarantine Zones: sealed buildings full of tough enemies and loot that only appear on the map when you get close.
  - Zombie statue collectibles and easter eggs (a hidden machete that only opens after you kick its box 75 times).
  https://almarsguides.com/Computer/Games/DyingLight/Sidequests/QuarantineZones/, https://mapmaster.io/games/dying-light
- **XP / progression:**
  - Three separate XP bars:
    - Survivor, from quests, airdrops and surviving nights;
    - Agility, from running and parkour;
    - Power, from fighting.
  - Survivor rank also unlocks better items in shops.
  - Dying loses Survivor points.
  - A Legend tree opens after all three are maxed.
  https://readygamesurvive.com/dying-light-getting-started/
  - This matches your planned parkour / fighting / quest XP.
- **Urgency vs open world:**
  - Dead Rising puts a timer on every mission, and side quests vanish if you miss them.
  - The map is small, so every spot matters, and the story is short, so you replay it.
  - Lesson: a small, dense map like Seochon is a strength.
  https://www.gamedeveloper.com/design/what-s-the-urgency-zombies-and-narrative-design-for-open-worlds
- **Environmental storytelling** (GDC 2010, Smith & Worch), https://www.worch.com/files/gdc/What_Happened_Here_Web_Notes.pdf:
  - Plan each scene as a chain of cause and effect.
  - One knocked-over chair or a half-eaten meal can tell what happened.
  - Use objects that already mean something: an ATM, a police car, a school bag.
  - Warn about danger ahead (a blood trail leading into a room).
  - Leave gaps so players fill them in.
  - Let player actions leave traces: blood, broken glass, opened doors.
  - Pitfall: don't show NPCs doing things the player can't do.
- **Roblox reality:**
  - Story and horror games lose players fastest once they've seen everything.
  - Doors keeps players with procedural rooms, achievements and badges, hidden secrets, co-op and update events.
  - Lesson for our quests: add replay reasons (night runs, rare events, collectibles, co-op).
  https://rowatcher.com/news/roblox-retention-by-genre-which-games-keep-players-longest
- **Roblox quest and dialogue code:**
  - Crabzzai/SimpleDialogue: dialogue trees with quests and shops, typed Luau.
  - The tlou_rb interaction system (pick up items, open drawers and cabinets) is worth copying for looting.

---

## 5. Seochon lore (for story, quests and landmarks)

- **Setting:**
  - Seochon is west of Gyeongbokgung at the foot of Inwangsan.
  - It's bounded by the Seoul fortress wall and made of about 15 dong.
  - In Joseon times it was more open and mixed than aristocratic Bukchon. In the colonial era, poor artists gathered here.
  https://en.wikipedia.org/wiki/Seochon, https://v.daum.net/v/20260227082103492
- **People:**
  - King Sejong was born here.
  - Poets Yun Dong-ju and Yi Sang and painters Lee Jung-seop, Lee Sang-beom and Park No-soo lived here.
  - Painter Jeong Seon painted the Suseongdong valley.
- **Landmarks we can build or use:**
  - **Tongin Market** (Hyoja-dong): opened 1941, 70+ stores. Pay with old-style brass coins (yeopjeon).
  - **Daeo Bookstore** (Nuha-dong): Seoul's oldest used bookstore, opened 1951 by a couple who named it after themselves. It was also their home.
  - **Suseongdong Valley + Girin Bridge** (Okin-dong):
    - The 4 m Girin Bridge is the only Joseon stone bridge in central Seoul still in its original place.
    - An old apartment block covered the valley until it was torn down (2008–2012), and the bridge was found underneath.
    - Story hook: something hidden under the ruins.
  - **Lee Sang-beom's house** (Nuha-dong): an L-shaped hanok with a studio and a jangdokdae (terrace of fermentation jars). A great small interior.
  - **Park No-soo's house** (Okin-dong): a 1930s two-storey brick house mixing Korean, Western and Chinese styles.
  - **Mumudae lookout**: a hilltop view over the neighbourhood. Could be a Dying Light-style radio tower or viewpoint.
  - **Yeonghwaru**: a 60-year-old Korean-Chinese restaurant. Yeonggwang Tongdak: a 40-year-old fried chicken shop. Small real shops to fill streets.
- **Street feel:**
  - Low-rise buildings with weathered roofs, quiet alleys and creaking wooden floors.
  - The areas nearest the station are full of chain stores (Paris Baguette, Olive Young, Subway); it gets quieter and older toward the mountain.
  - Good for a gradient from a safer commercial strip to a dangerous edge.

---

## 6. Blender and Roblox tools

### Getting models into Roblox
- **Roblox Blender plugin** (official, MIT), github.com/Roblox/roblox-blender-plugin (cloned and read):
  - Uploads straight from Blender to Roblox.
  - Each selected object becomes its own asset; select a Collection to upload it as one package.
  - Packages can auto-update in Studio when re-uploaded, but this overwrites changes made in Studio.
  - The package ID is stored in the Blender object's custom properties.
  - Roblox calls it sample code, not an official product.
- **Mesh limit:** Roblox's spec page says 20,000 triangles per mesh. Meshes must be watertight with no zero-thickness faces. https://create.roblox.com/docs/art/modeling/specifications
  - Our buildings (about 1,300 each) are fine.
  - Ground and terrain need cutting into tiles.
  - We'll need to check that our single-sided walls are OK.
- **SLIM:**
  - Merges a model's parts, makes levels of detail and removes hidden inside geometry.
  - Needs StreamingEnabled, a published place and Team Create.
  - It's for static models only: anything that moves, animates or has a Humanoid can't use it.
  - So: SLIM for buildings and props, not zombies.
  https://create.roblox.com/docs/workspace/streaming/slim
- **Known problem:** some devs report meshes on big Blender-made maps breaking or losing textures during play. Test a small chunk early.

### Blender add-ons that would help me build better
- **Modular Tree (MTree)**, GoodPie fork, GPL:
  - Works in Blender 4.5+.
  - Presets (Oak, Pine, Willow), 8 crown shapes and L-system growth.
  - Places leaves automatically.
  - Could replace my hand-built ginkgo and street trees.
  - Cloned and read.
- **Improved Sapling Tree Gen**: 29 presets, including bamboo.
- **Blosm (blender-osm)**, github.com/vvoovv/blosm:
  - Imports OSM and terrain.
  - We already have our own OSM pipeline, so this is only for cross-checking.
- **BlenderGIS** (domlysz): OSM and terrain import with proper map projection.
- **cityWire**:
  - Power poles and hanging wire bundles for Asian streets.
  - I read the code; its wire sag is the same simple curve mine uses.
  - Its license forbids modifying the code, so it's reference only.
- **Atlas Bake / PolyBake**: bake detail from a high-detail model onto a low-detail one. This keeps detail while staying under Roblox's triangle limit, which is key for "must not look made in Roblox".
- **AssetBake Lite**: turns AI-generated models into game-ready low-poly ones. Useful if we try AI-made cars later.

---

## Decisions for you (when we get to each system)
1. **Night:** copy DL1 exactly (minimap sight cones, 4 chase levels, Night Walkers, Bolters, a watch alarm)?
2. **Money:** Tongin brass coins (yeopjeon)?
3. **Melee:** RaycastHitbox or ShapecastHitbox?
4. **Weapons:** wear-out with a set number of repairs and DL1 rarity colours? (Your HUD plan already gives rarities their own colours.)
5. **Zombie roster:** which of Biter, Viral, Goon, Toad, Bomber, Demolisher, Screamer, Volatile, Night Walker and Bolter? Should any be Korean-specific?
6. **World activities:** which DL1 activities do we want: safe zones to capture, airdrops, quarantine zones, light traps, random encounters?
7. **Trees:** should I switch to Modular Tree?
