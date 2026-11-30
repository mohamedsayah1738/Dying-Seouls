---
tags: [research, dying-light-1]
---
# Dying Light 1: how everything works (reference)

**Only the first Dying Light (2015).** This is a reference for copying DL1's systems into Dying Seouls. See also [[Research]] and [[Research 2]].

How to read it: each section says how DL1 does it, then a short **For us** line on what that means for our game. Everything is summarized in my own words, and the sources are listed at the end of each section.

> [!warning] Gaps
> Exact numbers aren't published anywhere I could find: Crane's run speed, jump height, how fast he slows down, and slide length. The modding numbers online are from Dying Light 2 and The Beast, not DL1, so I left them out.
> To match DL1's feel exactly, the best source is your own reference videos. Record clips of Crane stopping, sliding, crouching and landing, and we copy the timing frame by frame.

---

## 1. Safe zones

**What they are:** places zombies normally can't get into. They're protected by UV lights around the edge and entrances, barbed wire, electric traps, or just being hard to reach. The Tower relies mainly on UV.

**Capturing one (always 3 steps):**
1. **Clear the infected** nearby: Biters, plus Virals, Gas Tanks or a Goon depending on the spot. With tough ones, lure them away or distract them with firecrackers.
2. **Close the entrances.** Lower gates, or push furniture like a bookcase in front of doors and windows. This takes a few seconds, so clear the area first.
3. **Turn the power on.** Either a fuse box (Crane screws in fuses) or a breaker (flip the switches, then the main switch). This lights the UV lamps.

**Other rules:**
- **Map icons:** a red house is not captured yet; a green house is captured. Capturing gives XP.
- **Some can't be captured normally:**
  - some only unlock through side quests;
  - Rais's outposts become safe zones after you clear them;
  - one zone near the Tower gets permanently destroyed by Rais's gang in the story.
- **Indoor zones:** if you can't find the way in, look for a roof hatch or an open window.

**Inside a safe zone:**
- **Bed:** sleep to skip to morning or to night.
- **Stash:** extra storage.
- **Quartermaster** (bigger hubs only): gives a free set of items each day, usually 1–2 weapons plus one-use items like firecrackers or lockpicks.
- **Shop / trader** (some zones).
- **Extras:** NPCs to talk to, a bounty board and challenges (mostly daytime).
- **Crane comments** on some of the beds.
- **Escape point:** chases end when you get inside.

**How UV protects it:**
- Volatiles that step into the UV burn and run.
- They wait outside and only pounce once you leave and they see you.
- You can stand inside some zones and hit zombies below the edge, which players use to farm XP.

**Dying** sends you back to the nearest safe zone with a small XP penalty.

**For us:** our safe zones should look real for Seoul. Ideas: a convenience store with a roller shutter, a PC bang on the second floor, a church on a hill, or a rooftop with a water tank. Each would have UV lamps, a breaker box and a bed. Capturing one keeps DL1's 3 steps: clear, close up, power on.

Sources: https://dyinglight.fandom.com/wiki/Safe_Zone, https://www.gamepressure.com/dyinglight/main-hideouts-and-safe-zones/z2724e, https://www.supercheats.com/dying-light/walkthrough/safe-houses

---

## 2. UV and light

**UV flashlight** (given by Spike early in the story, in "First Assignment"):
- **Battery:** runs out after a while and recharges by itself. The normal flashlight never runs out on Normal.
- **On a Volatile:** it flinches back and covers its face. This can slow a chase or make it back off a roof. It can also push a Volatile back mid-pounce.
- **On Night Walkers:** they stop to shield their eyes.
- **"Backlash" skill (Agility 7):** look back while sprinting and use the UV light on whatever's chasing you.

**Normal flashlight:**
- Only Volatiles react to it, and only a little: it may let them see you from slightly farther.
- Shining one on a **Bomber** can set it off.
- Turning your light off while a Volatile is looking at you is a deliberately tense moment.

**UV flares:**
- Make a mini safe zone for about 15 seconds.
- They keep Volatiles and Night Walkers off you.
- They don't stop normal Biters at night or Gas Tanks, whose hazmat suits block the light.

**UV light traps:** street lamps you switch on from a distance. They daze Volatiles and Night Walkers for a few seconds. In daytime they just make noise to distract zombies.

**For us:** the flashlight goes on F, as already planned. The UV flashlight could be a separate item with a battery bar that refills. Seoul already has lots of street lamps to turn into UV traps.

Sources: https://dyinglight.wiki.gg/wiki/UV_Flashlight_(Dying_Light), https://dyinglight.wiki.gg/wiki/Zaid%27s_Flares, https://dyinglight.fandom.com/wiki/Traps, https://dyinglight.fandom.com/wiki/Night

---

## 3. Traps in the world

Remote traps are triggered from a distance with Spike's device and work once. You reset them by sleeping, with a nearby electric box, or for cars by reconnecting the battery under the hood.

- **Car traps:** the alarm goes off and pulls zombies in, then an electric pulse kills everything close, including you if you're too near. This needs the "Exploding Cars" skill.
- **Electric fences:** across doorways and arches.
- **Generator / switch traps:** a power cord runs into a puddle; flip the switch and the puddle kills whatever's standing in it.
- **Spike traps:** spiked barrels, cars, walls and lamp posts. Kick or throw a zombie into them for an instant kill. Sliding under a spiked wall can make chasers impale themselves.
- **Fire:** gasoline puddles light from fire, molotovs, firecrackers or gunshots.
- **Explosive barrels and gas canisters:** loud, so they attract Virals. Crane can carry small red gas tanks and throw them.
- **Light traps:** see section 2.

**For us:** Seoul versions could be a car alarm on a parked Hyundai, electric poles dropping wires into puddles, rebar sticking out of construction sites, and gas canisters from street food stalls.

Sources: https://dyinglight.fandom.com/wiki/Traps, https://www.gamepressure.com/dyinglight/the-use-of-parkour-and-environment-elements/z37246

---

## 4. Zombies

### General behaviour
- **Grab, don't just hit:**
  - Techland changed Biters from Dead Island's hitting to grabbing and biting.
  - With hits, players could shrug off a blow to the head and keep moving, so nobody feared basic zombies.
  - A grab pins you, which attacks your main tool, movement, and makes crowds a real risk.
  - The game director proposed it.
  https://www.gamedeveloper.com/design/game-design-deep-dive-i-dying-light-i-s-natural-movement-system
- **Agility matches the threat:** tougher zombies move better; weak ones don't.
- **Zombies climb and chase.** They were taught to, so escaping still has risk.
- **Spawning:**
  - Never in view.
  - First they spawned behind the player, which broke in co-op.
  - So they come out of the world instead: houses, doors, vans, sewers, manholes, from under cars.
- **Noise drives everything.** Loud players pull in fast Virals from far away. https://www.gamedeveloper.com/design/game-design-deep-dive-i-dying-light-i-s-natural-movement-system
- **Almost nothing is scripted** outside a few story moments; it's all systems. https://gamingbolt.com/dying-light-interview-developing-the-perfect-open-world-zombie-game
- **Crowd size:** they wanted lots of zombies so the street feels like a place you shouldn't be; five zombies on a street aren't a threat. They prototyped a World War Z-style sea of zombies but the tech couldn't handle it.
- **They're sick people, not corpses.** Virals still talk.

### Physics and hit reactions (what players love about DL1)
- **Hits and knockdowns:**
  - Hits stagger and spin zombies around.
  - Smashing legs drops them, and they fall like ragdolls.
  - Knocked-down zombies can only moan and struggle to get up, which invites kicks and stomps.
- **They follow you blindly:**
  - Zombies flip over waist-high barriers.
  - They stumble off ledges and balconies trying to follow you.
- **Kicking them off roofs:**
  - They often land on their heads and die.
  - Knocking them into deep water drowns them instantly.
- **Blunt vs sharp:**
  - Blunt weapons break bones, with an X-ray flash, and can stun.
  - Sharp weapons cut off limbs. A zombie that's lost an arm can't grab but can still bite and headbutt.
  - One with both arms broken can still get up.
- **Players notice when physics get worse.** When DL2 came out, players complained its physics were weaker, so this is a big part of DL1's feel.

Sources: https://www.pcgamer.com/uk/this-dying-light-2-mod-fixes-the-awkward-physics-and-death-animations/, https://pcgamer.com/dying-light-review, https://dyinglight.wiki.gg/wiki/Biter

### Each type

**Biter** (most common)
- **Movement:**
  - Slow; one body type can lurch forward faster.
  - Climbs small things like car roofs but not high ledges, so rooftops are safe.
  - May walk off a roof trying to reach you.
- **Attacks:** wide flailing swings, or a grab and bite. While grabbed, you mash a button to break free.
- **Sounds:**
  - Quiet from a distance and hard to spot in the dark.
  - Up close: heavy breathing, moaning, gurgling, choking, and a roar.
- **Odd behaviour:**
  - Rare ones just stand staring at the ground or sky, gurgling, and won't attack unless provoked.
  - Between about 20:30 and 20:40 they all stare at the setting sun.
- **Variants:** toxic, burning, gas tank, worker, police, military, scientist.
- **Groups are the danger.** Fight in narrow spots where only 2–3 can reach you.

https://dyinglight.wiki.gg/wiki/Biter

**Viral** ("runners")
- **Spawning:**
  - Gunfire attracts them, roughly 3–4 fast pistol or rifle shots, or 2–3 shotgun blasts.
  - So do explosions and roofs collapsing.
  - Screamers also bring them.
  - They burst through doors, from under cars, and out of manholes.
  - They can hide in a Biter crowd and wake up when a nearby zombie is attacked.
- **Movement:**
  - About as fast as the player on straight runs.
  - Jump and climb over anything.
  - Moves are jerky and unpredictable.
- **Attacks:** claw and punch, no biting. They dodge your swings and often hang back.
- **Tactics change by who's around:**
  - alone: aggressive;
  - with Biters: wait, dart in, back off;
  - with other Virals or a Goon: surround you.
- **Screams:**
  - They stop to scream before attacking, and can't dodge while screaming.
  - The screams call others and are the main audio warning that you've made too much noise.
- **Begging:**
  - Close to death they beg for mercy in short human phrases, then attack again.
  - Players never know if it's real.
- **How to kill:**
  - fast light weapons;
  - grapple throw then stomp;
  - throw them off a 3+ storey drop;
  - kick or stomp them while they climb up to you.
  - Guns just bring more.

https://dyinglight.wiki.gg/wiki/Viral

**Goon** (about 8 ft tall, with rebar)
- **Movement:** very slow, can't climb.
- **Attacks:**
  - A rebar slam that sends out a shockwave; the radius grows with rank, to nearly 20 ft.
  - A slow overhead swing.
  - An arm backhand.
  - Its hits also hurt other zombies.
- **Gets angrier:** it attacks faster each time you hit it.
- **How to fight it:**
  - Jump the shockwave.
  - Bait a swing, hit a few times, back off, repeat.
  - Can't be vaulted, knocked down by a dropkick, or killed with a takedown.
- **Health:** about 500 the first time, about 2,000 late game.

https://dyinglight.wiki.gg/wiki/Goon

**Demolisher** (biggest)
- **Movement:** slow, but charges when it sees you. A direct charge can kill instantly.
- **Attacks:**
  - Throws cars and chunks of concrete, even at players on rooftops.
  - Arm swings with a long wind-up.
  - Every hit knocks you down.
- **How to fight it:**
  - Weak spots are the head and arms.
  - Dodge the charge so it crashes into something; once its armour is gone it's dazed after crashing.
  - When it stops and pants, hit its head.

https://dyinglight.wiki.gg/wiki/Demolisher

**Toad**
- **Where:** rooftops, waterfronts, chemical spills.
- **Attacks:**
  - Long range: lobs acid blobs that land and burst after a second.
  - Up close: rapid weak spit to push you away.
- **Movement:** leaps across roofs.
- **Weak moment:** sometimes throws up its insides and is helpless for 3–4 seconds while it swallows them back.
- **Toughness:** weak; dies in a few hits.

https://dyinglight.wiki.gg/wiki/Toad

**Bomber**
- **Movement:** jogs like a Biter but speeds up and convulses near humans.
- **Explodes when:**
  - it reaches you;
  - it's shot or hit at all;
  - it sees you but can't reach you.
- **Warnings:**
  - It's quiet until it's about to blow.
  - It doesn't show on the minimap.
  - Its bloated body and shaky jog are the warning.
- **The blast:**
  - Blinds you and covers you in acid.
  - Kills nearby Biters and Toads and knocks down big ones.
  - Then brings Virals.
- **How to deal with it:** throw anything at it, use a firecracker to lure it away, or vault over it.

https://dyinglight.wiki.gg/wiki/Bomber

**Gas Tank** (Biter in a hazmat suit)
- **Defences:** the suit stops it biting and resists cutting.
- **The tank:** hitting the red tank on its back starts a fuse of a few seconds, then it blows up, which also attracts Virals. Use it as a bomb against a crowd.
- **At night:** it can turn into a sprinting suicide bomber.

https://dyinglight.wiki.gg/wiki/Gas_Tank

**Screamer** (infected child)
- **Where:** stays inside its old home and cries like a scared human child.
- **If startled, it screams:**
  - your vision warps and you can't fight;
  - you take slow damage;
  - Virals keep coming for as long as it screams.
- **How to handle it:** sneak up and calm it with the interact key before it screams.

https://dyinglight.wiki.gg/wiki/Screamer

**Volatile** (night)
- **Look:** a bit taller than a Biter, naked, with exposed muscle and bone, flared ribs, peeling skin and a split jaw. It glows orange in UV.
- **Movement:**
  - Matches the player's agility and climbs everything.
  - **It slows on corners and when climbing**, so sharp turns help you escape.
- **Attacks:**
  - A pounce.
  - Spit when it can't reach you, often while you're climbing to knock you off.
  - Bites and claws.
- **Sounds:** heavy breathing and loud screeches; you hear it before you see it.
- **Toughness:** about 2,000 health, and falls barely hurt it.
- **At sunrise:** it runs for the nearest dark place (tunnels, caves) and ignores you, and can die in the sun before it gets there.
- **Daytime:** dark zones and quarantine buildings hide Volatiles.

https://dyinglight.wiki.gg/wiki/Volatile

**Night Walker** (night)
- **Where it comes from:** a Biter that suddenly transforms, loudly, with yellow mist.
- **What triggers it:**
  - you running past Biters during a chase;
  - loud noises;
  - Biters roaring.
- **Speed:** faster than you on a straight run.
- **Attacks:** charges straight in; doesn't dodge or pounce.
- **Role:** acts as a scout that calls in Volatiles.
- **Killing it:** a takedown kills it without alerting others.

https://dyinglight.wiki.gg/wiki/Night_Walker

**Bolter** (night): rare. It feeds on bodies and runs when it sees you. Killing one in a single hit is rewarded, but killing it any other way always starts a chase. https://dyinglight.fandom.com/wiki/Night

**For us:** Train to Busan / Kingdom-style jerky movement suits our Virals (see [[Research 2]]). Our "runners" should copy DL1's Viral behaviour: scream first, dodge, hang back with Biters, and beg near death, in Korean.

---

## 5. Night (DL1)
- **Timing:** 21:00–06:00, with screams at 20:57 as a warning.
  - On Normal, a full day lasts 64 real minutes and night lasts 7.
  - Crane's watch beeps and the screen says night is coming.
- **Sight cones:**
  - Volatiles and Night Walkers show their sight cones on the minimap.
  - A chase starts when their meter fills, when you attack one, or when you kill a Bolter.
  - After you break line of sight, the cones grow a little while they search.
- **4 chase levels:** red markers by the minimap; each level means more pursuers who give up more slowly.
- **Ending a chase:** reach a safe zone, break line of sight long enough, or survive to 06:00.
- **Rewards:**
  - double Power and Agility XP;
  - Agility XP for breaking a chase;
  - a dawn bonus only if you stay out and watch the sunrise.
- **Audio** (from the audio director):
  - Night is built on **silence**, not constant scares, because players get numb to non-stop effects.
  - A constant faint wheezing or whistling plays all night; you feel it more than hear it.
  - Because it's so quiet, the Volatile's roar hits harder.

Sources: https://dyinglight.fandom.com/wiki/Night, https://www.thesoundarchitect.co.uk/pawelblaszczak/

---

## 6. How Crane moves

### What's confirmed
- **Movement first:**
  - The game was built around a player with weight and momentum, not a "camera on a balloon".
  - They added arm animations and studied the camera in Mirror's Edge, Brink and Battlefield 3's vaulting.
  https://www.thesixthaxis.com/2014/12/04/techlands-maciej-binkowski-on-dying-lights-zombies-survival-parkour/
- **Camera:**
  - They went through at least a dozen versions of the camera wobble, with smoothing so it moves like real eyes.
  - They tuned field of view and colour saturation against motion sickness.
  https://www.worthplaying.com/article/2014/12/4/news/94307-dying-light-all-open-world-details-system-requirements-screens/
- **What you see:** only Crane's arms and sometimes his feet. The watch is on his left wrist.
- **Movement system (from the GDC talk):**
  - ledges are detected live;
  - 3 jump-assist rules;
  - a short "reach" phase before a climb, scaled to your speed;
  - you can look around while climbing;
  - hidden help on narrow beams and edges;
  - an automatic step-up onto obstacles under about 40 cm.
  (Full details in [[Research 2]].)
- **Sprint:** you get tired after a while early in the game. "Freerunning Adept" (Agility 5) and "Expert" (Agility 12) let you run longer and climb faster, and "Ultimate Runner" (Agility 24) removes tiredness.
- **Jump:**
  - Hold jump to cling to whatever you land on.
  - Looking up tells the game you want to go up.
  - You can jump from a hang to another handhold.
- **Slide:** an unlock (Agility 3), done by pressing crouch while sprinting. It goes under low gaps. "Leg Breaker" (Agility 6) adds a kick during the slide that breaks legs.
- **Crouch:** the tutorial teaches crouching under obstacles. Crouch also matters for stealth, and takedowns from behind come later.
- **Landing:**
  - Trash piles, tents and car roofs soften a fall, but you still take some damage; the ground can kill you.
  - "Light Drop" (Agility 6) halves fall damage.
  - "Forward Roll" (Agility 9): press crouch just before landing.
- **Other moves:**
  - dodge (Agility 2);
  - vault over zombies (Agility 4), which "Vault Stun" (Agility 8) turns into a 5-second stun;
  - tic-tac, running up walls (Agility 13);
  - tackle (Agility 10).
- **Ways down:** ziplines, sliding down ladders and pipes, jumping into dumpsters and onto cars, water. **Grappling hook** at Survivor 12.
- **Hearing:** zombies hear you, and firearms are loud. On new consoles you could even shout into a mic to draw zombies.

Sources: https://dyinglight.wiki.gg/wiki/Agility_Skills, https://dyinglight.wiki.gg/wiki/Freerunning, https://gamingbolt.com/dying-light-interview-developing-the-perfect-open-world-zombie-game

### What I couldn't find (we need your videos)
- How far Crane coasts when he stops sprinting, and how the camera dips.
- Slide length and how much speed it keeps.
- Crouch speed and camera height.
- Exact run speed and jump height. Public files with these numbers are for DL2 and The Beast, not DL1.

---

## 7. Crane's sounds and voice
- **Voice actor:** Roger Craig Smith (also Chris Redfield and Ezio). The recording sessions lasted months.
- **Physical sounds:** he recorded strained breathing, grunts and shouts timed to the parkour and fight animations.
- **Personality:**
  - A dry, sarcastic joker who gets more fed up as the story goes on.
  - He swears a lot.
  - Most people call him "Crane".
- **Small moments:**
  - He comments on some beds.
  - At sunset he says something like "oh, crap", which became a recurring beat.

Sources: https://comicvine.gamespot.com/articles/interview-roger-craig-smith-discusses-the-zombie-v/1100-150896/, https://tvtropes.org/pmwiki/pmwiki.php/VideoGame/DyingLight

**For us:** a set of Crane-style sounds, recorded in Korean or English (we need to decide):
- breathing that gets heavier the longer you sprint;
- a grunt when grabbing a ledge;
- a hard exhale on landing;
- effort sounds on light vs heavy swings;
- a pained sound when grabbed;
- short dry comments at key moments (night falling, a weapon breaking, a safe zone captured).

---

## 8. Dialogue and story presentation
- **Setting:** Harran, a fictional Turkish city. The infection is a mutated rabies.
- **Characters:**
  - Jade (rescues Crane) and her younger brother Rahim, who teaches parkour.
  - Brecken, the Tower's leader.
  - Spike, the runners' quartermaster, who knows traps.
  - Rais, the warlord villain.
  - The GRE, who talk to Crane over the radio.
- **Radio:**
  - Mission control gives orders over the radio, sometimes morally ugly ones.
  - Survivors call in on the radio too; one father begs for someone to save his son.
- **Random survivors:**
  - They appear anywhere: hidden, trapped, or surrounded, calling for help.
  - Helping is risky and optional. Saving one gives XP, then they run off, sometimes straight into another horde.
  - Some are being beaten by Rais's men.
- **TV in the Tower:** GRE public service ads loop, with a cartoon elephant mascot.
- **Loading screens:** short voiced recaps of the latest story beat.
- **Crane's room:** gains items from finished quests (paint cans, DVDs, photos).
- **Streets:** graffiti, bloody handprints, bodies in hazmat suits, explosive barrels, abandoned traffic jams.
- **Tone:** the infected were ordinary people. You might have to kill a former doctor, coworker or friend, and there are "no safe choices".
- **Writing:** the team worked with Dan Jolley to suit American players. Players praised the side quests but called the main story weak.

Sources: https://en.wikipedia.org/wiki/Dying_Light, https://tvtropes.org/pmwiki/pmwiki.php/VideoGame/DyingLight, https://blog.playstation.com/?p=124682

**For us:** Seoul versions:
- The emergency alert texts every Korean phone gets (재난문자) instead of radio PSAs.
- KBS emergency broadcasts looping on TVs.
- Neighbourhood loudspeaker announcements.
- Survivors trapped in villas and rooftop rooms (옥탑방) calling for help.
- A cartoon-mascot disaster ad, like the GRE elephant.

---

## 9. Music and sound
- **The audio team:** composer and audio director Paweł Błaszczak; sound design directed by Tomasz Gruszka.
- **Recording:** DPA mics with IGS preamps, for clear, readable sound.
- **Music inspiration:**
  - Mainly 70s and 80s zombie films, whose music was sadder.
  - Melodies, but not depressing ones.
  - He avoided dubstep-style zombie game music.
- **Rhythm:**
  - Synth arpeggios give the rhythm because Crane is a runner.
  - Drums mostly come in for fights and intense escapes.
  - Chase music kicks in when you're spotted at night.
- **The dead city:**
  - Long held notes give a feeling of emptiness and sadness.
  - Synths sound "tired and dead".
  - The orchestra isn't the only voice.
- **His favourite moment:** after you fire a gun, zombie cries echo across the city.
- **Voice acting** was treated as one of the most important parts.
- **Players** describe the soundtrack as 80s John Carpenter-style synth.

Sources: https://www.thesoundarchitect.co.uk/pawelblaszczak/, https://bloody-disgusting.com/news/3339100/exploring-sounds-music-dying-light/

**For us:** this matches your plan for original music with a Dying Light feel:
- synth arpeggios while running;
- drums only in fights and chases;
- near-silence at night;
- echoing screams after loud noises.

---

## 10. Skills (full DL1 lists, for later)

**Agility**
| Lv | Skill |
|---|---|
| 2 | Dodge |
| 3 | Grapple (throw a charging enemy), Slide |
| 4 | Dropkick, Vault (over enemies) |
| 5 | Health Regen, Freerunning Adept |
| 6 | Light Drop (half fall damage), Leg Breaker |
| 7 | Dropkick Bomb, Backlash |
| 8 | Vault Stun |
| 9 | Escape and Instant Escape (from a grab), Forward Roll, Brutal Grapple |
| 10 | Tackle |
| 11 | Ram |
| 12 | Freerunning Expert |
| 13 | Tic Tac, Health Regen II |
| 14 | Reversal |
| 24 | Ultimate Runner |

**Power**
| Lv | Skill |
|---|---|
| 2 | Stun |
| 3 | Kick Stun, Multi-Throw |
| 4 | Melee Throw, Sturdiness |
| 5 | Combat Adept |
| 6 | Power Attack (one-handed), Conserve Weapons |
| 7 | Ground Pound (two-handed), Sturdiness II |
| 8 | Focus, Windmill (two-handed spin) |
| 9 | Blast, Stomp |
| 10 | Drop Attack |
| 11 | Kill Frenzy, Whirlwind |
| 12 | Stun Kill, Combat Expert, Slam |
| 13 | Sturdiness III, Takedown |
| 24 | Ultimate Combatant |

**Survivor**
| Lv | Skill |
|---|---|
| 2 | Starter Kit (lockpicks, firecrackers, molotovs) |
| 3 | Backpacker, Boosters |
| 4 | Barter, Elemental Stars |
| 5 | Crafting Expertise |
| 6 | Booster XL, Master Backpacker |
| 7 | Electric Fences, Lucky Repair |
| 8 | Haggle, DIY Grenades, Shield Mastery |
| 9 | Camouflage (hide using zombie guts) |
| 10 | Exploding Cars, Nimble Hands |
| 11 | Hard Bargain, Shield Crafting, Trap Bombs |
| 12 | Camouflage Attack, **Grappling Hook** |
| 13 | Specialist |
| 14 | Craftsman |
| 25 | Ultimate Survivor |

**Survivor Sense** is a sonar pulse you can use as often as you like. It shows loot inside containers and shows enemies as an orange skeleton through walls for a few seconds.

Sources: https://dyinglight.wiki.gg/wiki/Agility_Skills, https://dyinglight.wiki.gg/wiki/Power_Skills, https://dyinglight.wiki.gg/wiki/Survivor_Skills, https://dyinglight.wiki.gg/wiki/Survivor_Sense
