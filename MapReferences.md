![[Pasted image 20261128022109.png]]
![[Pasted image 20261128022138.png]]
![[Pasted image 20261128022238.png]]

|   |   |   |
|---|---|---|
|Archetype|What it is|Seoul examples|
|**Dense Tower**|Tall (60–140), tight spacing, glass/concrete, commercial|Gangnam, Yeouido, Seongsu|
|**Mid-rise Mixed**|Medium (20–50), moderate spacing, mixed use|Itaewon, Hongdae, Sinchon|
|**Low Residential**|Short (8–25), tight, warm colors, walkable|Mapo, Yongsan (parts)|
|**Industrial/Transit**|Wide open, low buildings, warehouses, rail lines|Mapo (industrial), Guro, Hangang riverside|
|**Riverside/Open**|Very open, low density, parks, water|Hangang riverfront, Olympic Park|

So your 11 districts map to something like:

```
Gangnam        → Dense Tower (glass, cool palette)
Yeouido        → Dense Tower (darker, more corporate)
Seongsu        → Dense Tower (mixed with some low)
Itaewon        → Mid-rise Mixed (warm, narrow streets)
Hongdae        → Mid-rise Mixed (youthful, colorful)
Sinchon        → Mid-rise Mixed (student, cluttered)
Mapo           → Low Residential (warm, dense)
Yongsan        → Low Residential (military, grey)
Guro           → Industrial (wide, utilitarian)
Hangang        → Riverside (open, park-like)
Olympic Park   → Riverside (green, monuments)
```


local archetypes = {
    DenseTower = {
        heightRange = {60, 140},
        spacing = 8,
        density = 0.7,
        buildingTypes = {"glass_tower", "office_block", "luxury_apartment"},
        palette = {"cool_grey", "blue_glass", "dark_concrete"},
        streetLevel = {"cafe", "boutique", "convenience_store"},
        apocalypse = {
            vegetationChance = 0.15,  -- Less vegetation (tall buildings, less ground contact)
            scorchChance = 0.2,
            fireChance = 0.1,
            bloodChance = 0.05,
        }
    },
    MidRiseMixed = {
        heightRange = {20, 50},
        spacing = 5,
        density = 0.8,
        buildingTypes = {"apartment", "small_office", "restaurant", "bar"},
        palette = {"warm_beige", "muted_brown", "faded_red"},
        streetLevel = {"noodle_shop", "bar", "record_store", "market_stall"},
        apocalypse = {
            vegetationChance = 0.35,  -- More vegetation (closer to ground)
            scorchChance = 0.15,
            fireChance = 0.15,
            bloodChance = 0.1,
        }
    },
    LowResidential = {
        heightRange = {8, 25},
        spacing = 4,
        density = 0.85,
        buildingTypes = {"residential_block", "small_shop", "garage"},
        palette = {"warm_ochre", "muted_red", "grey_concrete"},
        streetLevel = {"laundry", "pharmacy", "food_stand"},
        apocalypse = {
            vegetationChance = 0.4,   -- Highest (most ground contact)
            scorchChance = 0.1,
            fireChance = 0.1,
            bloodChance = 0.15,
        }
    },
    Industrial = {
        heightRange = {5, 30},
        spacing = 15,
        density = 0.4,
        buildingTypes = {"warehouse", "factory", "parking_lot", "rail_yard"},
        palette = {"rust_orange", "dark_grey", "concrete"},
        streetLevel = {"dumpster", "pallet_stack", "fence"},
        apocalypse = {
            vegetationChance = 0.2,
            scorchChance = 0.3,       -- Most fire (fuel, chemicals)
            fireChance = 0.25,
            bloodChance = 0.05,
        }
    },
    Riverside = {
        heightRange = {3, 15},
        spacing = 25,
        density = 0.2,
        buildingTypes = {"park", "monument", "low_pavilion", "fishing_hut"},
        palette = {"green", "water_blue", "sand"},
        streetLevel = {"bench", "fishing_spot", "fire_pit"},
        apocalypse = {
            vegetationChance = 0.6,   -- Everything overgrown
            scorchChance = 0.05,
            fireChance = 0.05,
            bloodChance = 0.05,
        }
    },
}

local districts = {
    { name = "Gangnam", archetype = "DenseTower", twist = "glass_heavy" },
    { name = "Yeouido", archetype = "DenseTower", twist = "dark_corporate" },
    { name = "Seongsu", archetype = "DenseTower", twist = "mixed_low" },
    { name = "Itaewon", archetype = "MidRiseMixed", twist = "warm_narrow" },
    { name = "Hongdae", archetype = "MidRiseMixed", twist = "colorful" },
    { name = "Sinchon", archetype = "MidRiseMixed", twist = "cluttered" },
    { name = "Mapo", archetype = "LowResidential", twist = "dense_warm" },
    { name = "Yongsan", archetype = "LowResidential", twist = "military_grey" },
    { name = "Guro", archetype = "Industrial", twist = "rail_yard" },
    { name = "Hangang", archetype = "Riverside", twist = "water" },
    { name = "OlympicPark", archetype = "Riverside", twist = "green_monument" },
}   

You are building a post-apocalyptic Seoul map in Roblox for a Dying Light-style parkour/combat game. The map has 11 districts. Each district uses one of 5 archetypes (DenseTower, MidRiseMixed, LowResidential, Industrial, Riverside) with a unique twist that makes it visually distinct from the others sharing that archetype. Write a Lua generation script that: 1. Places buildings per district based on the specs below 2. Applies apocalypse decoration randomly (vegetation, scorch marks, fire, blood, rubble) 3. Ensures no two adjacent buildings share the same height within ±5 studs 4. Randomizes rotation (±15°) and footprint (±20% width/depth) to avoid grid-stamping 5. Places one "hero set piece" per district (described below) Here are the 11 districts: --- GANGNAM (DenseTower, twist: "glass corporate") The wealthiest district. Very tall glass towers (90-140 studs), wide avenues (12+ studs), cool blue-grey palette. Buildings are mostly intact but abandoned — lights still flickering in some windows, cars parked in perfect rows but rusted. The apocalypse hit here quietly: no fighting, just people leaving. Vegetation is minimal (10%) — maybe a tree through a cracked sidewalk. Scorch marks are rare (5%). The streets are eerily clean compared to other districts. Hero set piece: A massive glass tower with one entire floor blown out, the elevator shaft visible, a single car still on the rooftop parking lot. --- YEOUIDO (DenseTower, twist: "dark uniform") Financial district. Darker concrete and steel (50-100 studs), narrow streets (8 studs), very uniform building shapes — rows of identical office blocks. Feels like a corporate prison. The apocalypse made it worse: barricaded ground floors, sandbags, military-style fortifications on some buildings. More scorch marks (20%) — there was a fight here. Vegetation is low (10%). Palette is dark grey, black, cold blue. Hero set piece: A street completely blocked by overturned buses and military vehicles, forming a "last stand" line. Blood on the ground behind it. --- SEONGSU (DenseTower, twist: "mixed lived-in") Older, more mixed. Mix of tall (60-100) and medium (20-40) buildings, warmer palette (beige, faded brick). Feels like people actually lived here — laundry lines, small balconies, ground-floor shops. The apocalypse left it "frozen mid-life": half-eaten meals on tables, a TV still on in a window, a child's bike in the street. Vegetation is moderate (25%) — plants growing out of balconies. Scorch marks moderate (15%). Hero set piece: A building where the ground floor is a noodle shop, still set up, bowls on the table, but the upper floors are completely collapsed inward. --- ITAEWON (MidRiseMixed, twist: "warm narrow") Narrow winding streets (4-5 studs), mixed heights (15-45), warm palette (terracotta, faded red, cream). Lots of restaurants and bars at street level. The apocalypse made it a maze — dead ends, collapsed buildings blocking routes, forcing parkour around. Vegetation is high (35%) — ivy on every wall, trees through broken floors. Fire is moderate (15%) — a few burning cars, a restaurant kitchen still "on." Blood is moderate (10%) — this was a fight zone. Hero set piece: A narrow alley where the building on one side has collapsed halfway, creating a natural "tunnel" you have to parkour through, with a Volatile waiting at the end. --- HONGDAE (MidRiseMixed, twist: "colorful chaotic") Youth district. Shorter (10-35), very dense (85% fill), cluttered with signs, posters, street stalls. Colorful even in the apocalypse — faded neon signs still glowing, graffiti everywhere, a record store with vinyl scattered on the sidewalk. Feels chaotic and layered. Vegetation is high (40%) — overgrown street trees, bushes breaking through pavement. Scorch marks moderate (15%). Fire is high (20%) — more burning here (crowded, flammable). Hero set piece: A street completely covered in fallen power lines and sparking transformers, with a crowd of zombies frozen mid-charge under the glow. --- SINCHON (MidRiseMixed, twist: "student cluttered") Student district. Similar height to Hongdae (10-40) but denser and more cramped. Bookstores, internet cafes, tiny apartments stacked high. The apocalypse froze it mid-semester: textbooks scattered, a university building with the lecture hall door open, a bus still at the stop with seats empty. Vegetation is high (35%). Scorch marks low (10%) — less fighting, more fleeing. Blood is low (5%). Hero set piece: A university building where the main lecture hall is full of zombie students, frozen at their desks, and you have to parkour across the desks to escape. --- MAPO (LowResidential, twist: "dense warm") Old residential neighborhood. Short (8-20), very tight (90% fill), warm ochre and muted red palette. Narrow alleys (3-4 studs), lots of small shops and laundromats. Feels like a real neighborhood that just... stopped. Vegetation is highest in the city (45%) — everything is overgrown, trees through walls, moss on roofs. Scorch marks low (10%). Fire is low (5%). Blood is moderate (10%). Hero set piece: A dead-end alley where every wall is covered in handprints (blood), leading to a single open door. --- YONGSAN (LowResidential, twist: "military grey") Military district. Short to medium (10-30), grey and concrete, very structured (grid-like but with wide "military" spacing of 10 studs). Barracks, checkpoints, watchtowers. The apocalypse made it a fortress — some areas are heavily barricaded, others are completely abandoned. Vegetation is low (15%) — maintained grounds, even now. Scorch marks high (25%) — there was a military operation here. Fire is moderate (15%). Hero set piece: A military checkpoint that's been overrun — the soldiers are dead, the guns are empty, and a Blue zombie is standing in the middle of the road. --- GURO (Industrial, twist: "rust rail") Industrial zone. Low (5-25), wide open (40% fill), rust and concrete palette. Warehouses, a rail yard, parking lots full of abandoned trucks. Feels dead and cold. Vegetation is low (20%) but aggressive — weeds cracking through concrete, a single tree growing out of a warehouse roof. Scorch marks high (30%) — chemical fires, fuel spills. Fire is high (25%) — this is where things are still burning. Blood is low (5%). Hero set piece: A rail yard where a train is still on the tracks, cars are piled on top of it, and the engine is still running (sparks, steam). --- HANGANG (Riverside, twist: "water park") The riverfront. Very open (20% fill), low structures (3-15), green and water palette. Walking paths, benches, a few low pavilions. The river is the main feature — it's a natural boundary and a parkour challenge (rope bridges, jumping between boats). Vegetation is extreme (60%) — everything is overgrown, the path is barely visible. Scorch marks very low (5%). Fire is low (5%). Blood is very low (5%). Hero set piece: A rope bridge over the river that's half-burned, swaying, with a Volatile on the other side. --- OLYMPIC PARK (Riverside, twist: "green monument") The park from the 1988 Olympics. Very open (15% fill), green, with a few monuments and a large open field. The apocalypse turned it into a nature reserve — the maintenance stopped, and the park swallowed itself. Vegetation is extreme (70%) — the monuments are half-buried in vines, the running track is a river of grass. Scorch marks very low (5%). Fire is very low (5%). Blood is very low (5%). This is the "safe" district — fewer zombies, more parkour. Hero set piece: The Olympic cauldron monument, overgrown, with a single flame still burning in it (the only fire in the district). A safe zone. --- General apocalypse rules: - Vegetation: use vine meshes, bush parts, and tree models growing out of buildings. Scale varies by district (see percentages above). - Scorch marks: use dark decal textures on building faces. Apply to 1-3 random faces per building. - Fire: use particle emitters (orange/red) on cars, buildings, or the ground. Sparse — not everywhere. - Blood: use red decal textures on walls and ground. Only near "hero" locations or fight zones. - Rubble: use broken concrete parts, rebar, and debris scattered at building bases and in streets. - Barricades: use wooden planks, sandbags, and metal sheets blocking doorways (mainly Yeouido and Yongsan). Anti-repetition rules: - No two adjacent buildings can have the same height (±5 studs) - Each building gets a random rotation of ±15° - Each building gets a random footprint variation of ±20% - No two buildings in the same district can share the exact same mesh + rotation + scale combination - Street props (cars, dumpsters, stalls) are placed with minimum 10-stud spacing between identical types


## 1. Lighting (the single biggest upgrade)

The default "Soft" lighting is why everything looks flat. Switch it:

```
-- In your StarterPack or a Script that runs on ServerStorage
local Lighting = game:GetService("Lighting")

-- THE most important change:
Lighting.Technology = Enum.Technology.Future  -- "Future" lighting (PBR-aware)
Lighting.LightinguStyle = Enum.LightingStyle.Realistic  -- Precise shadows, specular highlights

-- Environment reflections (makes metal look like metal, not grey plastic):
Lighting.EnvironmentDiffuseScale = 1
Lighting.EnvironmentSpecularScale = 1

-- Shadows:
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.3  -- Only works under Realistic

-- For a post-apocalyptic Seoul, the mood:
Lighting.Brightness = 1
Lighting.Ambient = Color3.fromRGB(30, 25, 40)        -- Dark, cold
Lighting.OutdoorAmbient = Color3.fromRGB(50, 40, 60)  -- Slight blue tint
Lighting.ClockTime = 17.5  -- Golden hour (most cinematic)
Lighting.ColorShift_Top = Color3.fromRGB(80, 60, 100)   -- Purple sky
Lighting.ColorShift_Bottom = Color3.fromRGB(180, 100, 50) -- Orange horizon
```

**Why this matters:** "Future" + "Realistic" is what makes PBR textures actually react to light. Without it, your normal maps and roughness maps do nothing. This is the #1 reason people's games look "bland" — they're using Soft lighting and wondering why their textures look flat. ⁠

## 2. Atmosphere (depth + haze)

This is the "fog that isn't fog" — it adds depth, makes distant buildings fade, and gives the air a color:

```
local atmosphere = Instance.new("Atmosphere")
atmosphere.Density = 0.35      -- How thick the haze is (0-1)
atmosphere.Offset = 0.1        -- Where the haze starts (0 = at camera, 1 = at horizon)
atmosphere.Color = Color3.fromRGB(180, 160, 140)       -- Haze color (warm grey for apocalypse)
atmosphere.Decay = Color3.fromRGB(40, 30, 50)          -- What colors fade to at distance
atmosphere.Haze = 1.5        -- Sharpness of the haze
atmosphere.Glare = 0.3       -- Sun glare (needs Haze > 0)
atmosphere.Parent = Lighting
```

**For your game:** Adjust `Density` and `Color` per district. Industrial Guro gets more haze (0.5, grey). Riverside Hangang gets less (0.2, blue-green). The day/night cycle can tween these values.

## 3. Post-Processing Effects (the "final coat")

These are inserted as children of `Lighting` (affects all players) or `Camera` (affects one player, e.g., damage tint):

```
-- Insert under Lighting:

-- 1. ColorCorrection (the workhorse)
local cc = Instance.new("ColorCorrectionEffect")
cc.Brightness = -0.05       -- Slightly darker
cc.Contrast = 0.15          -- Punchier shadows/highlights
cc.Saturation = -0.15       -- Desaturated (apocalyptic, not neon)
cc.TintColor = Color3.fromRGB(200, 190, 180)  -- Slight warm grey
cc.Parent = Lighting

-- 2. Bloom (makes bright things glow)
local bloom = Instance.new("BloomEffect")
bloom.Intensity = 0.8       -- Keep between 0.5-1.5
bloom.Size = 24             -- How far the glow spreads
bloom.Threshold = 0.95      -- Only truly bright things bloom (sun, neon, fire)
bloom.Parent = Lighting

-- 3. SunRays (volumetric light from the sun)
local sunRays = Instance.new("SunRaysEffect")
sunRays.Intensity = 0.15    -- Subtle (0.1-0.25 for gameplay)
sunRays.Spread = 0.8
sunRays.Parent = Lighting

-- 4. ColorGrading (tonemapping)
local grading = Instance.new("ColorGradingEffect")
grading.TonemapperPreset = Enum.TonemapperPreset.Default  -- Modern look
grading.Parent = Lighting

-- 5. DepthOfField (OPTIONAL — use sparingly in gameplay)
local dof = Instance.new("DepthOfFieldEffect")
dof.FarIntensity = 0.3      -- Slight background blur
dof.NearIntensity = 0       -- No foreground blur
dof.FocusDistance = 20
dof.InFocusRadius = 15
dof.Parent = Lighting
```

**Order matters:** ColorCorrection → Bloom → SunRays → ColorGrading. Test each one individually before stacking. ⁠

**Gameplay uses:**

- Low health: tween `cc.TintColor` toward red, `cc.Saturation` toward -0.5
    
- Death: `cc.Saturation = -1` (full greyscale), `cc.Brightness = -0.5`
    
- Night: increase `bloom.Intensity` to 1.2 (neon signs glow more)
    

## 4. Textures (PBR)

This is where "bland" really dies. Roblox supports **5 texture maps** via `SurfaceAppearance` on `MeshPart`:

|   |   |   |
|---|---|---|
|Map|What it does|Source|
|**ColorMap**|Base color/pattern (no lighting baked in)|Any image|
|**NormalMap**|Fakes surface relief (brick mortar, panel lines, rust)|OpenGL tangent-space normals|
|**RoughnessMap**|How rough vs smooth (black = smooth, white = rough)|Greyscale|
|**MetalnessMap**|How metallic (black = non-metal, white = metal)|Greyscale|
|**EmissiveMap**|Self-illuminating areas (neon signs, lit windows, fire)|Any image|

**The critical rule:** `SurfaceAppearance` only works on **MeshPart**, not regular `Part`. ⁠ You need to convert your buildings to MeshParts or use meshes from the Toolbox.

```
-- Example: Apply PBR to a building MeshPart
local building = workspace:FindFirstChild("Building_01")  -- Must be a MeshPart
local sa = Instance.new("SurfaceAppearance")
sa.ColorMap = "rbxassetid://YOUR_COLOR_MAP_ID"
sa.NormalMap = "rbxassetid://YOUR_NORMAL_MAP_ID"
sa.RoughnessMap = "rbxassetid://YOUR_ROUGHNESS_MAP_ID"
sa.MetalnessMap = "rbxassetid://YOUR_METALNESS_MAP_ID"
sa.EmissiveMap = "rbxassetid://YOUR_EMISSIVE_MAP_ID"  -- For lit windows
sa.EmissiveStrength = 2  -- How bright the emissive areas are
sa.EmissiveTint = Color3.fromRGB(255, 200, 100)  -- Warm window light
sa.Parent = building
```

**Where to get textures:**

- **Poly Haven** (polyhaven.com) — Free, CC0, PBR-ready (color + normal + roughness + metalness). Search "concrete," "brick," "metal," "rust."
    
- **AmbientCG** (ambientcg.com) — Similar, free PBR sets
    
- **Quixel Megascans** — Higher quality, free with Epic Games account
    
- **Roblox Toolbox** — Some creators upload PBR-ready meshes, but quality is hit or miss
    

**The #1 mistake:** Using only a ColorMap. Without a NormalMap, the surface looks "painted on." Without a RoughnessMap, everything looks uniformly glossy or matte. You need at minimum **Color + Normal + Roughness** for it to look good. ⁠

## 5. What "shaders" actually means in Roblox

You **cannot** write custom GLSL/HLSL shaders in Roblox. There's no shader editor, no material graph, no node-based system. What people mean by "Roblox shaders" (RoShade, Bloxshade) are external injectors that are now **blocked/banned**. ⁠

What you _can_ do for "shader-like" effects:

|   |   |
|---|---|
|Effect|How to achieve it|
|Glow/neon|`EmissiveMap` on SurfaceAppearance + BloomEffect|
|Fire|`ParticleEmitter` (orange/red, fast decay) + PointLight|
|Water|`Water` part type + `WaterWave` (built-in)|
|Screen shake|Tween `Camera.CFrame`|
|Damage flash|Tween `ColorCorrectionEffect.TintColor`|
|Vignette|Not possible natively (no custom post-process). Fake it with a transparent UI Image overlay|
|Chromatic aberration|Not possible natively|
|Film grain|Not possible natively|
|SSAO (ambient occlusion)|Not exposed as a property. "Future" lighting does some of this internally|

**The honest answer:** Roblox's rendering pipeline is fixed. You can't add SSAO, bloom LUTs, or custom tone curves. But the combination of **Future lighting + PBR textures + Atmosphere + post-processing** gets you 80% of the way to a "cinematic" look. The remaining 20% is just good art direction (texture choice, color palette, prop placement).

## 6. Per-District Lighting Script

Since you have 11 districts, you can shift the lighting as the player moves:

```
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local districtLighting = {
    Gangnam = {
        ambient = Color3.fromRGB(40, 45, 60),
        outdoorAmbient = Color3.fromRGB(60, 65, 80),
        colorShiftTop = Color3.fromRGB(100, 110, 140),
        colorShiftBottom = Color3.fromRGB(140, 130, 120),
        atmosphereDensity = 0.2,
        atmosphereColor = Color3.fromRGB(200, 200, 210),
    },
    Guro = {
        ambient = Color3.fromRGB(30, 25, 20),
        outdoorAmbient = Color3.fromRGB(50, 40, 30),
        colorShiftTop = Color3.fromRGB(80, 60, 40),
        colorShiftBottom = Color3.fromRGB(180, 80, 30),
        atmosphereDensity = 0.5,
        atmosphereColor = Color3.fromRGB(150, 120, 100),
    },
    Hangang = {
        ambient = Color3.fromRGB(30, 40, 50),
        outdoorAmbient = Color3.fromRGB(50, 60, 70),
        colorShiftTop = Color3.fromRGB(100, 130, 160),
        colorShiftBottom = Color3.fromRGB(160, 180, 200),
        atmosphereDensity = 0.15,
        atmosphereColor = Color3.fromRGB(180, 200, 220),
    },
    -- ... fill in the rest
}

local currentDistrict = nil

local function updateLighting()
    local player = game.Players.LocalPlayer
    local pos = player.Character and player.Character.HumanoidRootPart.Position
    if not pos then return end

    local newDistrict = getDistrictAtPosition(pos)  -- Your district detection
    if newDistrict ~= currentDistrict then
        currentDistrict = newDistrict
        local target = districtLighting[newDistrict]
        if target then
            -- Tween the lighting properties
            local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Quad)
            -- (Tween each Color3 property individually)
        end
    end
end

RunService.Heartbeat:Connect(updateLighting)
```

This gives each district its own "feel" without the player noticing a hard cut.

## 7. The Checklist (in order of impact)

1. **Set `Technology = Future` and `LightingStyle = Realistic`** → Instant 50% improvement
    
2. **Set `EnvironmentDiffuseScale = 1` and `EnvironmentSpecularScale = 1`** → Metal reflects, surfaces look 3D
    
3. **Add an `Atmosphere` object** → Depth, haze, color
    
4. **Add `ColorCorrectionEffect`** (contrast +0.15, saturation -0.15) → Cinematic grade
    
5. **Add `BloomEffect`** (threshold 0.95) → Fire and neon glow
    
6. **Use PBR textures** (at minimum Color + Normal + Roughness) → Surfaces stop looking flat
    
7. **Add `SunRaysEffect`** (intensity 0.15) → Volumetric light
    
8. **Per-district lighting shifts** → Each area feels different
    
9. **Particle emitters** for fire, smoke, dust → Life and motion
    
10. **PointLights** inside buildings (warm, low intensity) → Windows glow at night ⁠
    

Do steps 1-5 and your game will look dramatically different from "default Roblox." Steps 6-10 are where you get from "looks decent" to "looks like a real game."


## 1. You're applying them to Parts, not MeshParts

This is the #1 killer. `SurfaceAppearance` **only works on MeshPart.** If your buildings are regular `Part` objects (which they are by default in Roblox), the PBR maps do nothing. ⁠ You're just seeing the flat color + material.

**Fix:** Convert your buildings to MeshParts, or use MeshParts from the start. In Studio: select a Part → right-click → "Convert to MeshPart" (or use a script). Then add the `SurfaceAppearance` child.

## 2. You're only using the ColorMap

Fab gives you a whole set (albedo, normal, roughness, metalness, sometimes AO). If you're only pasting the color/albedo image in, you're getting a flat painted look. The normal map is what makes it look 3D. The roughness map is what makes metal look like metal vs. concrete look like concrete.

**Fix:** Use all four maps minimum:

```
SurfaceAppearance
├── ColorMap = albedo (the "color" image)
├── NormalMap = normal (the purple/blue image)
├── RoughnessMap = roughness (the greyscale image)
└── MetalnessMap = metalness (the greyscale image)
```

## 3. Normal map format is wrong

**Fab/Unity uses DirectX normals. Roblox requires OpenGL normals.** They're the same image but the green channel is inverted. ⁠ If your normal map is DirectX format, your surfaces will look _worse_ than no normal map — bumps become dents.

**Fix:** Open each normal map in any image editor (Photoshop, GIMP, even online) and **invert the green channel** (G = 255 - G). Or use a tool like NormalMap Online to convert DirectX → OpenGL.

## 4. Lighting isn't set to Future + Realistic

Without this, PBR maps are basically ignored. The engine uses a simpler shading model.

**Fix (in Studio, select the Lighting service in Explorer):**

- `Technology` = **Future**
    
- `LightingStyle` = **Realistic**
    
- `EnvironmentDiffuseScale` = 1
    
- `EnvironmentSpecularScale` = 1
    

**Also check:** Go to File → Beta Features → **disable "Unified Lighting"** and restart Studio. ⁠ This beta has been known to override your lighting settings and make everything look flat.

## 5. UV mapping mismatch

Fab textures are designed for _specific 3D models_. If you download a "concrete wall" texture set and slap it on a generic box, the UVs won't match. The texture will look stretched, seams will be in wrong places, and the scale will be off.

**This is the big one for your situation.** You have 200 textures but they're made for meshes that don't exist in your game.

**Fix options:**

- **Option A (best):** Use the actual 3D models from Fab that come with the textures. Import them into Roblox (via Blender → FBX → Roblox). The UVs will already be correct.
    
- **Option B:** Use a texture generator (like Poly Haven or AmbientCG) that provides **seamless, tileable** textures. These are designed to repeat on any surface. Apply them via `MaterialVariant` (which tiles) instead of `SurfaceAppearance` (which uses UVs).
    
- **Option C:** For simple buildings (boxes), use `MaterialVariant` with tiling instead of `SurfaceAppearance`. This bypasses the UV problem entirely. ⁠
    

## 6. No post-processing

Even with perfect PBR textures, without the post-processing stack it looks "Roblox."

**Fix:** Add these as children of `Lighting`:

- `ColorCorrectionEffect` (Contrast: 0.15, Saturation: -0.15)
    
- `BloomEffect` (Intensity: 0.8, Threshold: 0.95)
    
- `Atmosphere` (Density: 0.3, Color: warm grey)
    

## 7. Studio quality is low

You might be looking at a low-quality preview. ⁠

**Fix:** File → Studio Settings → Rendering → set both "Editor Quality Level" and "Quality Level" to **21** (max). ⁠ Also check View → Render to confirm it's actually showing Future lighting, not falling back to ShadowMap. ⁠

### Step 1: Get the right textures

You need **seamless, tileable** PBR sets. Not "concrete wall for a specific building" — but "concrete that repeats infinitely." Sources:

- **Poly Haven** (polyhaven.com) — Free, CC0, explicitly tileable. Search "concrete," "brick," "metal," "glass." Each set comes with albedo + normal + roughness + metalness, all in the correct format
    
- **AmbientCG** (ambientcg.com) — Same deal
    
- **Your Fab textures:** Only use the ones that are explicitly marked "seamless" or "tileable." Most aren't. You can test by setting them in a MaterialVariant and checking if you see a grid of seams
    

### Step 2: Convert normal maps (if needed)

Fab/Unity/Unreal use **DirectX** normal maps. Roblox requires **OpenGL**. The difference: the green channel is inverted. If your normal maps make surfaces look _worse_ (bumps become dents), that's your problem.

**Fix:** Open the normal map in any editor → Image → Adjustments → Invert → but only the green channel. Or use an online converter. Poly Haven and AmbientCG already provide OpenGL normals, so if you use those, skip this step.

### Step 3: Create MaterialVariants in Studio

This is the actual in-Studio workflow (no code needed):

1. **Window → 3D → Material** (opens the Material Manager)
    
2. Click the **+** to create a new MaterialVariant
    
3. **Pick a base material** — this matters. ⁠ It determines the physical properties (friction, density) AND it must match the `Material` property of the parts you apply it to:
    
    - Concrete buildings → base material: **Concrete**
        
    - Metal/rust → base material: **Metal**
        
    - Brick → base material: **Brick**
        
    - Glass → base material: **Glass**
        
4. **Name it** clearly: `PostApoc_Concrete`, `Rusted_Metal`, `Mossy_Brick`
    
5. **Assign the texture maps:**
    
    - ColorMap → the albedo (the "color" image)
        
    - NormalMap → the normal (the purple/blue image)
        
    - RoughnessMap → the roughness (greyscale)
        
    - MetalnessMap → the metalness (greyscale)
        
6. **Set `StudsPerTile`:** This controls how big one repeat of the texture is in-world. For a concrete wall, try **4–6**. For brick, try **2–3**. For metal panels, try **3–4**. Test on a large wall — wrong scale is immediately obvious
    
7. **Set `Pattern` to `Organic`:** This randomizes the tiling layout and **hides the repeating grid**. ⁠ This is the single most important setting for making it not look "Roblox." Standard = visible grid. Organic = looks natural
    

### Step 4: Apply to your parts

Select your building parts → in Properties:

- Set `Material` to match the base material of your variant (e.g., Concrete)
    
- Set `MaterialVariant` to the name of your variant (e.g., `PostApoc_Concrete`) ⁠
    

**That's it.** The texture tiles across the surface at the specified scale, with the organic pattern breaking up the grid.

### Step 5: Create 6–8 variants for your city

You don't need 200. You need:

|   |   |   |
|---|---|---|
|Variant|Base Material|Use|
|`Concrete_Clean`|Concrete|Gangnam, Yeouido buildings|
|`Concrete_Dirty`|Concrete|Seongsu, Mapo, older buildings|
|`Brick_Mossy`|Brick|Low residential, overgrown areas|
|`Metal_Rusted`|Metal|Industrial, Guro, rail yard|
|`Metal_Clean`|Metal|Gangnam glass towers (frames)|
|`Glass_Dark`|Glass|Tower windows|
|`Asphalt_Cracked`|Slate|Streets, roads|
|`Wood_Weathered`|Wood|Barricades, old structures|

That's your entire material library. Every building in the city uses one of these 8. The _variation_ comes from:

- Different `StudsPerTile` values (makes the same texture look different on different buildings)
    
- The `Color` property on the part (tints the material slightly)
    
- The apocalypse decoration (scorch decals, vegetation meshes, rubble) layered on top
    

---

## What to do with your 200 Fab textures

|   |   |   |
|---|---|---|
|Texture type|Use it?|How|
|Seamless/tileable (marked as such)|✅ Yes|Put in a MaterialVariant, set Pattern to Organic|
|Specific-mesh textures (designed for one model)|⚠️ Only if you also have the model|Import the model from Fab → Blender → FBX → Roblox. The UVs will match. Apply via SurfaceAppearance on the MeshPart|
|Decals (blood, scorch marks, graffiti)|✅ Yes|Use as `Decal` objects (flat images on a face). These are perfect for the apocalypse layer|
|"HD 8K" textures for specific props|❌ Waste|They're for one specific object. You don't have that object in your game|

**The decals are actually your best asset.** The blood stains, scorch marks, and graffiti from Fab are _exactly_ what you want for the apocalypse layer. Those don't need to tile — they're one-off images you place on specific walls. Use them as `Decal` instances:

```
local decal = Instance.new("Decal")
decal.Face = Enum.NormalId.Top  -- Which face of the wall
decal.Texture = "rbxassetid://YOUR_BLOOD_TEXTURE_ID"
decal.Transparency = 0.3  -- Slightly transparent so the wall shows through
decal.Parent = wallPart
```

---

## The complete "make it not look like 2011" checklist

Do these in order. Each one is a visible improvement:

1. **Set `LightingStyle = Realistic`** in Lighting properties → Instant 50% improvement
    
2. **Set `EnvironmentDiffuseScale = 1` and `EnvironmentSpecularScale = 1`** → Surfaces reflect the sky, metal looks like metal
    
3. **Create 6–8 MaterialVariants** from Poly Haven tileable sets (concrete, brick, metal, glass, asphalt, wood) → Buildings stop looking like colored bricks
    
4. **Set `Pattern = Organic`** on every MaterialVariant → Kills the visible tiling grid
    
5. **Set `StudsPerTile`** per variant → Correct real-world scale
    
6. **Add `Atmosphere`** (Density 0.3, warm grey color) → Depth, haze, distance fade
    
7. **Add `ColorCorrectionEffect`** (Contrast +0.15, Saturation -0.15) → Cinematic grade
    
8. **Add `BloomEffect`** (Threshold 0.95) → Fire and neon glow
    
9. **Place your Fab decals** (blood, scorch, graffiti) on specific walls → The "apocalypse" layer
    
10. **Add `PointLight`** inside a few buildings (warm, low intensity, Shadows = false) → Windows glow at night ⁠
    

Steps 1–2 take 30 seconds. Steps 3–5 take an hour. Steps 6–10 take another hour. After all 10, your game will not look like 2011.

---

## Performance warning

`LightingStyle = Realistic` is GPU-intensive. For a map with 11 districts:

- **Limit shadow-casting lights to under 50 per visible area.** If a PointLight is just adding a warm glow to a corner, set its `Shadows` property to **false**
    
- **Disable `CastShadow` on small props** (rubble, vegetation, street props). ⁠ Only buildings and large structures need to cast shadows
    
- **Test at quality level 15** (not 21) to see what most players will actually see. If it looks bad at 15, it's too heavy
    

Use **Ctrl+F6** (MicroProfiler) in Studio to check your lighting frame time. ⁠ If it's over 8ms, you have too many lights.

````
# Dying Light Seoul — Missing Systems (Complete Reference)

---

## 1. Game Feel / Juice

The single biggest difference between "tech demo" and "game." Every hit, every landing, every death needs feedback.

### 1.1 Hit Stop (freeze frame on impact)

```lua
-- Client-side (LocalScript)
local hitStopDuration = 0
local originalTimeScale = 1

local function triggerHitStop(duration)
    hitStopDuration = duration
    -- Don't use Workspace.TimeScale (affects everything including UI)
    -- Instead: briefly pause the target's animations and physics
end

-- In your combat code, call this when a hit connects:
-- Light hit: triggerHitStop(0.03)
-- Heavy hit: triggerHitStop(0.06)
-- Finisher:  triggerHitStop(0.10)

-- Implementation: pause the zombie's Animator for the duration
local function applyHitStopToTarget(zombie, duration)
    local animator = zombie:FindFirstChildOfClass("Animator")
    if not animator then return end

    -- Stop all tracks
    for _, track in ipairs(animator:GetPlayingTracks()) do
        track:Pause()
    end

    task.delay(duration, function()
        for _, track in ipairs(animator:GetPlayingTracks()) do
            track:Play(0, 1, 1)
        end
    end)
end
````

### 1.2 Screen Shake (trauma-based)

```
-- Client-side (LocalScript)
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera

local trauma = 0
local MAX_TRAUMA = 1

local function addTrauma(amount)
    trauma = math.min(MAX_TRAUMA, trauma + amount)
end

-- Shake amounts:
-- Light hit: addTrauma(0.2)
-- Heavy hit: addTrauma(0.4)
-- Finisher: addTrauma(0.7)
-- Taking damage: addTrauma(0.5)
-- Landing from height: addTrauma(0.3)
-- Volatile pounce nearby: addTrauma(0.6)

RunService.RenderStepped:Connect(function()
    if trauma > 0.01 then
        local magnitude = trauma * 0.4  -- Max offset in studs
        local offset = Vector3.new(
            (math.random() * 2 - 1) * magnitude,
            (math.random() * 2 - 1) * magnitude,
            0
        )
        camera.CFrame = camera.CFrame + CFrame.fromMatrix(offset)
        trauma = trauma * 0.88  -- Decay per frame
    end
end)
```

### 1.3 Hit Flash (target flashes white)

```
-- Server-side (applied to the zombie that was hit)
local function flashTarget(zombie)
    local parts = zombie:GetChildren()
    local originalColors = {}

    for _, part in ipairs(parts) do
        if part:IsA("BasePart") then
            originalColors[part] = part.Color
            part.Color = Color3.new(1, 1, 1)
        end
    end

    task.delay(0.08, function()
        for part, color in pairs(originalColors) do
            if part and part.Parent then
                part.Color = color
            end
        end
    end)
end
```

### 1.4 Particles (blood, debris, sparks)

```
-- Pre-create these as templates in ServerStorage
-- Clone them on hit, parent to the hit location, destroy after 1s

local function spawnBlood(location, direction)
    local blood = ServerStorage:FindFirstChild("BloodParticle"):Clone()
    blood.PrimaryPart = workspace:FindFirstChild("TempPart")  -- Or use a Part at location
    blood:Emit(8)  -- 8 particles
    blood.Parent = workspace
    task.delay(1, function() blood:Destroy() end)
end

local function spawnDebris(location)
    local debris = ServerStorage:FindFirstChild("DebrisParticle"):Clone()
    debris:Emit(5)
    debris.Parent = workspace
    task.delay(1.5, function() debris:Destroy() end)
end

-- Particle settings for blood:
-- Color: ColorSequence.new(Color3.fromRGB(120, 10, 10))
-- Size: NumberSequence.new({0, 0.3, 0.1})
-- Speed: NumberSequence.new({0, 5, 10})
-- Lifetime: NumberSequence.new({0, 0.5, 1.0})
-- EmissionDirection: Enum.NormalId.Top
-- SpreadAngle: Vector2.new(30, 30)
```

### 1.5 Damage Numbers (floating text)

```
-- Client-side (LocalScript) — UI overlay
local playerGui = player:WaitForChild("PlayerGui")
local damageFolder = Instance.new("Folder")
damageFolder.Name = "DamageNumbers"
damageFolder.Parent = playerGui

local function showDamageNumber(worldPosition, amount, isCritical)
    local label = Instance.new("BillboardGui")
    label.Size = UDim2.new(0, 100, 0, 50)
    label.StudsOffset = Vector3.new(0, 2, 0)
    label.AlwaysOnTop = true
    label.Adornee = workspace.CurrentCamera  -- Anchor to camera
    label.MaxDistance = 50
    label.Parent = damageFolder

    local text = Instance.new("TextLabel")
    text.BackgroundTransparency = 1
    text.Text = tostring(amount)
    text.TextColor3 = isCritical and Color3.fromRGB(255, 200, 0) or Color3.new(1, 1, 1)
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Size = UDim2.new(1, 0, 1, 0)
    text.Parent = label

    -- Animate: float up + fade out
    local tween = TweenService:Create(text, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, -30),
        TextTransparency = 1,
    })
    tween:Play()
    task.delay(0.9, function() label:Destroy() end)
end
```

### 1.6 Landing Feedback

```
-- When the player lands (transition from Airborne → Grounded):
local function onLand(impactVelocity)
    local fallSpeed = -impactVelocity.Y  -- Positive number

    if fallSpeed > 15 then
        -- Hard landing
        addTrauma(0.3)
        playSound("land_hard")
        spawnDustParticles(root.Position)
    elseif fallSpeed > 8 then
        -- Normal landing
        addTrauma(0.1)
        playSound("land_soft")
    end

    -- Footstep sound
    playSound("footstep_" .. currentSurface)
end
```

---

## 2. The Night Event (The Core Game Loop)

This is what makes the game a _game_ instead of a tech demo. The tension is: **you want to be out at night (2× XP) but you're scared.**

### 2.1 Phase System

```
-- Server-side
local PHASES = {
    Day = {
        duration = 30 * 60,  -- 30 minutes
        zombieSpeedMult = 1.0,
        zombieDamageMult = 1.0,
        xpMult = 1.0,
        spawnTypes = {"Biter", "Runner"},
        maxZombies = 30,
        ambient = "day_calm",
    },
    Dusk = {
        duration = 5 * 60,  -- 5 minutes
        zombieSpeedMult = 1.3,
        zombieDamageMult = 1.5,
        xpMult = 1.5,
        spawnTypes = {"Biter", "Runner", "Volatile"},
        maxZombies = 40,
        ambient = "dusk_warning",
        events = {
            atStart = {
                function()
                    -- Sky darkens (tween Lighting.ClockTime)
                    -- Siren plays (3D sound from a fixed location)
                    -- UI shows: "NIGHT IS COMING — FIND SHELTER"
                    -- All safe zone doors lock
                end
            }
        }
    },
    Night = {
        duration = 15 * 60,  -- 15 minutes
        zombieSpeedMult = 1.5,
        zombieDamageMult = 2.0,
        xpMult = 2.0,
        spawnTypes = {"Biter", "Runner", "Volatile", "Blue"},
        maxZombies = 60,
        ambient = "night_tense",
        events = {
            atStart = function()
                -- UV lights activate (safe zones glow)
                -- Volatile shrieks begin (random, panned 3D)
                -- Low drone audio starts
            end
        }
    },
    Dawn = {
        duration = 5 * 60,  -- 5 minutes
        zombieSpeedMult = 0.5,
        zombieDamageMult = 0.5,
        xpMult = 1.0,
        spawnTypes = {},
        maxZombies = 0,  -- All zombies die/flee
        ambient = "dawn_relief",
        events = {
            atStart = function()
                -- Zombies die in light (play death anim, fade out)
                -- Relief music
                -- "You survived the night" + Survivor XP bonus
                -- Safe zone doors unlock
            end
        }
    },
}

local currentPhase = "Day"
local phaseTimer = 0

local function updatePhase(dt)
    phaseTimer = phaseTimer + dt
    local phaseData = PHASES[currentPhase]

    if phaseTimer >= phaseData.duration then
        phaseTimer = 0
        currentPhase = getNextPhase(currentPhase)
        local newPhase = PHASES[currentPhase]
        if newPhase.events and newPhase.events.atStart then
            newPhase.events.atStart()
        end
    end
end
```

### 2.2 Safe Zones

```
-- Safe zones are areas with UV lights where zombies can't enter
-- (or are killed on contact)

local safeZones = {
    { name = "Gangnam_Safe", position = Vector3.new(...), radius = 30 },
    { name = "Hongdae_Safe", position = Vector3.new(...), radius = 25 },
    -- One per district minimum
}

-- UV light mechanic:
-- - PointLight (blue/purple) at the safe zone center
-- - Any zombie that enters the radius takes 50 damage/sec
-- - Player is immune
-- - At night, the light radius shrinks to 70% (less protection)

local function updateSafeZones(dt)
    for _, zone in ipairs(safeZones) do
        local effectiveRadius = isNight() and zone.radius * 0.7 or zone.radius

        for _, zombie in ipairs(allZombies) do
            local dist = (zombie.HumanoidRootPart.Position - zone.position).Magnitude
            if dist < effectiveRadius then
                zombie.Humanoid:TakeDamage(50 * dt)
                -- Play UV burn sound
            end
        end
    end
end
```

### 2.3 Night Missions (the reason to go out)

```
local nightMissions = {
    {
        name = "Volatile Hunt",
        description = "Kill 3 Volatiles before dawn",
        reward = { survivorXP = 5000, powerXP = 2000 },
        spawn: = { type = "Volatile", count = 3, location = "random_district" },
    },
    {
        name = "The Delivery",
        description = "Bring this package to the Yeouido safe zone",
        reward = { survivorXP = 8000, item = "crowbar" },
        -- Package is a physical object you carry. Zombies target it.
        -- If it breaks, mission fails.
    },
    {
        name = "Last Stand",
        description = "Defend this position for 5 minutes",
        reward = { survivorXP = 10000, powerXP = 3000 },
        -- Waves of zombies attack a fixed point. You have limited ammo/health.
    },
}
```

---

## 3. Stamina System

```
-- Server-side (authoritative)
local STAMINA = {
    max = 100,
    regenRate = 15,          -- Per second
    regenDelay = 1.0,        -- Seconds after last use before regen starts
    sprintDrain = 20,        -- Per second while sprinting
    attackCost = 10,         -- Per light attack
    heavyCost = 20,          -- Per heavy attack
    dodgeCost = 20,          -- Per dodge
    vaultCost = 15,          -- Per vault
    slideCost = 10,          -- Per slide
    grappleZipCost = 30,     -- Per zip
    grappleSwingCost = 15,   -- Per swing start
    wallRunDrain = 10,       -- Per second while wall running
}

local playerStamina = {}  -- [player] = { current, lastUsed }

local function useStamina(player, amount)
    local s = playerStamina[player]
    if not s then return false end
    if s.current < amount then return false end
    s.current = s.current - amount
    s.lastUsed = tick()
    return true
end

local function regenStamina(player, dt)
    local s = playerStamina[player]
    if not s then return end
    if tick() - s.lastUsed > STAMINA.regenDelay then
        s.current = math.min(STAMINA.max, s.current + STAMINA.regenRate * dt)
    end
end

-- Call regenStamina(player, dt) in a server Heartbeat loop
-- Call useStamina(player, amount) before every action
-- If it returns false, the action doesn't execute
```

**Gameplay effect:** You can sprint for ~5 seconds, then you're walking. You can dodge 5 times, then you need to wait. This creates the "do I have enough stamina to escape?" tension during chases.

---

## 4. Health & Death

```
-- Server-side
local playerHealth = {}  -- [player] = { current, max, lastDamagedAt }

local HEALTH = {
    max = 100,
    regenRate = 5,          -- Per second (slow)
    regenDelay = 5.0,       -- Seconds after last damage before regen starts
    fallDamageThreshold = 20,  -- Studs of fall speed before damage
    fallDamagePerStud = 2,    -- Damage per stud above threshold
}

local function damagePlayer(player, amount, source)
    local h = playerHealth[player]
    if not h then return end
    h.current = h.current - amount
    h.lastDamagedAt = tick()

    -- Notify client for UI + screen shake
    damageRemote:FireClient(player, amount, source)

    if h.current <= 0 then
        killPlayer(player)
    end
end

local function regenHealth(player, dt)
    local h = playerHealth[player]
    if not h then return end
    if tick() - h.lastDamagedAt > HEALTH.regenDelay then
        h.current = math.min(HEALTH.max, h.current + HEALTH.regenRate * dt)
    end
end

local function killPlayer(player)
    local h = playerHealth[player]
    h.current = 0

    -- Lose Survivor XP progress
    local s = playerXP[player].Survivor
    s.current = 0  -- Reset to 0 (lose all progress toward next level)

    -- Drop weapon
    local weapon = playerInventory[player].equipped
    if weapon then
        spawnDroppedItem(weapon, player.Character.HumanoidRootPart.Position)
        playerInventory[player].equipped = nil
    end

    -- Respawn at last safe zone
    task.delay(3, function()
        player:LoadCharacter()
        local spawnPos = player.lastSafeZone or defaultSpawn
        player.Character.HumanoidRootPart.CFrame = CFrame.new(spawnPos)
    end)
end

-- Fall damage (check on landing):
local function checkFallDamage(player, fallSpeed)
    if fallSpeed > HEALTH.fallDamageThreshold then
        local damage = (fallSpeed - HEALTH.fallDamageThreshold) * HEALTH.fallDamagePerStud
        damagePlayer(player, damage, "fall")
    end
end
```

---

## 5. Performance / Streaming

### 5.1 Streaming (must be enabled)

```
-- Workspace properties (set in Studio or via script):
workspace.StreamingEnabled = true
workspace.StreamingMinRadius = 256
workspace.StreamingTargetRadius = 512
```

### 5.2 Zombie Culling

```
-- Server-side
local MAX_ZOMBIE_DISTANCE = 400  -- Studs
local MIN_ZOMBIE_DISTANCE = 100  -- Don't despawn too close

local function cullZombies()
    for _, zombie in ipairs(allZombies) do
        local root = zombie.HumanoidRootPart
        if not root then
            zombie:Destroy()
            continue
        end

        local distToNearestPlayer = getMinDistanceToPlayer(root.Position)

        if distToNearestPlayer > MAX_ZOMBIE_DISTANCE then
            -- Despawn (don't destroy — put in a pool)
            zombie.HumanoidRootPart.CanCollide = false
            zombie:Destroy()
            table.insert(zombiePool, zombie)
        elseif distToNearestPlayer < 200 and #activeZombies < PHASES[currentPhase].maxZombies then
            -- Spawn from pool if needed
        end
    end
end

-- Run at 1 Hz (every second)
local function cullLoop()
    while true do
        cullZombies()
        task.wait(1)
    end
end
task.spawn(cullLoop)
```

### 5.3 Instance Optimization

```
-- For static geometry (buildings, walls, props):
local function optimizeStaticPart(part)
    part.Anchored = true
    part.CanTouch = false
    part.CanQuery = false       -- Won't be hit by raycasts
    part.CanCollide = true      -- Still collides (player can walk into it)
    part.CastShadow = false     -- Only set true for large hero buildings
    part.CollisionFidelity = Enum.CollisionFidelity.Box  -- Cheaper than ConvexHull
end

-- Apply to ALL static parts after generation:
for _, part in ipairs(workspace:Descendants()) do
    if part:IsA("BasePart") and part.Anchored and not part:IsDescendantOf(player) then
        optimizeStaticPart(part)
    end
end
```

### 5.4 Particle Culling

```
-- Disable particles when no player is nearby
local function updateParticleEmitters()
    for _, emitter in ipairs(allEmitters) do
        local dist = getMinDistanceToPlayer(emitter.Position)
        emitter.Enabled = (dist < 150)
    end
end
-- Run at 2 Hz
```

### 5.5 Light Budget

```
-- Max dynamic lights per visible area: ~20
-- Rules:
-- - UV safe zone lights: Shadows = false (they're small, don't need shadows)
-- - Building interior lights: Shadows = false
-- - Hero lights (fire, explosions): Shadows = true (max 3-4)
-- - Sun: Shadows = true (always)

-- If you exceed budget, the engine will drop the lowest-priority lights.
-- Use Lighting.ShadowSoftness = 0.2 to keep shadows cheap.
```

---

## 6. Sound Design

### 6.1 Audio Architecture

```
-- Server-side: spawn 3D sounds at zombie locations
-- Client-side: play local sounds (footsteps, UI, combat whoosh)

-- 3D sounds (zombies, ambient, environment):
-- - Use Sound objects with SoundGroup = "Zombies"
-- - Set EmitterType = Enum.EmitterType.ThreeDSound
-- - Volume and panning are automatic based on distance

-- 2D sounds (UI, player actions):
-- - Use Sound objects with EmitterType = Enum.EmitterType.OneShot
-- - Parent to player's PlayerGui or a local Sound service
```

### 6.2 Sound Layers

```
local AUDIO = {
    -- Ambient (looping, per district)
    ambient = {
        Gangnam = { sound = "amb_gangnam_day", volume = 0.3 },
        Guro = { sound = "amb_guro_industrial", volume = 0.4 },
        Hangang = { sound = "amb_river_water", volume = 0.5 },
        -- Night versions:
        Gangnam_night = { sound = "amb_gangnam_night", volume = 0.5 },
    },

    -- Footsteps (per surface)
    footsteps = {
        concrete = "step_concrete",
        metal = "step_metal",
        wood = "step_wood",
        water = "step_water",
        gravel = "step_gravel",
    },

    -- Combat
    combat = {
        swing_light = "whoosh_light",
        swing_heavy = "whoosh_heavy",
        hit_connect = "impact_meat",
        hit_metal = "impact_metal",
        zombie_groan = "zombie_hit_groan",
        zombie_die = "zombie_death",
        weapon_break = "weapon_crack",
    },

    -- Zombies (distance-based)
    zombies = {
        shuffle_far = "zombie_shuffle",     -- > 50 studs
        groan_mid = "zombie_groan",         -- 20-50 studs
        scream_close = "zombie_scream",     -- < 20 studs
        volatile_shriek = "volatile_shriek", -- Night only, very loud
        blue_roar = "blue_roar",            -- Night only
    },

    -- Night tension
    night = {
        dusk_siren = "siren_warning",       -- Plays once at dusk
        night_drone = "drone_low",          -- Loops all night, volume scales with zombie count
        dawn_chime = "dawn_bell",           -- Plays once at dawn
    },
}
```

### 6.3 The Volatile Shriek (critical)

```
-- This is THE tension sound. A distant shriek that gets louder as the Volatile approaches.
-- It's a 3D sound parented to the Volatile's HumanoidRootPart.

local function onVolatileSpawn(volatile)
    local shriek = Instance.new("Sound")
    shriek.SoundId = "rbxassetid://YOUR_VOLATILE_SHRIEK_ID"
    shriek.EmitterType = Enum.EmitterType.ThreeDSound
    shriek.Volume = 8  -- Loud
    shriek.PlaybackSpeed = 1
    shriek.Parent = volatile.HumanoidRootPart
    shriek:Play()

    -- The shriek is a one-shot (plays once). After it, the Volatile is "alert"
    -- and will sprint toward the noise (the player).
end
```

### 6.4 Night Drone (tension that scales)

```
-- A low, continuous drone that gets louder as more zombies are near
local nightDrone = Instance.new("Sound")
nightDrone.SoundId = "rbxassetid://YOUR_DRONE_ID"
nightDrone.Looped = true
nightDrone.EmitterType = Enum.EmitterType.OneShot  -- 2D (always audible)
nightDrone.Volume = 0
nightDrone.Parent = game.SoundService

local function updateNightDrone()
    if currentPhase ~= "Night" then
        nightDrone.Volume = 0
        return
    end

    -- Volume scales with number of active zombies near player
    local nearbyCount = countZombiesWithin(200)
    local targetVolume = math.min(6, nearbyCount * 0.5)
    nightDrone.Volume = nightDrone.Volume + (targetVolume - nightDrone.Volume) * 0.01  -- Smooth
end
-- Call in Heartbeat
```

---

## 7. UI / HUD

```
-- All UI is in StarterGui (client-side)
-- Use ScreenGui with DisplayOrder to layer

local function createHUD()
    local gui = Instance.new("ScreenGui")
    gui.Name = "HUD"
    gui.DisplayOrder = 10
    gui.ResetOnSpawn = false
    gui.Parent = playerGui

    -- Health bar (bottom left)
    local healthFrame = Instance.new("Frame")
    healthFrame.Size = UDim2.new(0, 200, 0, 20)
    healthFrame.Position = UDim2.new(0, 20, 1, -60)
    healthFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    healthFrame.BackgroundTransparency = 0.5
    healthFrame.BorderSizePixel = 0
    healthFrame.Parent = gui

    local healthFill = Instance.new("Frame")
    healthFill.Size = UDim2.new(1, 0, 1, 0)
    healthFill.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    healthFill.BorderSizePixel = 0
    healthFill.Parent = healthFrame

    -- Stamina bar (below health)
    local staminaFrame = Instance.new("Frame")
    staminaFrame.Size = UDim2.new(0, 200, 0, 12)
    staminaFrame.Position = UDim2.new(0, 20, 1, -35)
    staminaFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    staminaFrame.BackgroundTransparency = 0.5
    staminaFrame.BorderSizePixel = 0
    staminaFrame.Parent = gui

    local staminaFill = Instance.new("Frame")
    staminaFill.Size = UDim2.new(1, 0, 1, 0)
    staminaFill.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    staminaFill.BorderSizePixel = 0
    staminaFill.Parent = staminaFrame

    -- Time indicator (top right)
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Size = UDim2.new(0, 100, 0, 30)
    timeLabel.Position = UDim2.new(1, -120, 0, 20)
    timeLabel.BackgroundTransparency = 1
    timeLabel.Text = "☀️ 14:30"
    timeLabel.TextColor3 = Color3.new(1, 1, 1)
    timeLabel.TextXAlignment = Enum.TextXAlignment.Right
    timeLabel.Font = Enum.Font.GothamMedium
    timeLabel.TextScaled = true
    timeLabel.Parent = gui

    -- Night warning (center screen, big)
    local nightWarning = Instance.new("TextLabel")
    nightWarning.Size = UDim2.new(0, 400, 0, 60)
    nightWarning.Position = UDim2.new(0.5, -200, 0.3, 0)
    nightWarning.BackgroundTransparency = 1
    nightWarning.Text = "⚠️ NIGHT IS COMING — FIND SHELTER"
    nightWarning.TextColor3 = Color3.fromRGB(255, 50, 50)
    nightWarning.Font = Enum.Font.GothamBold
    nightWarning.TextScaled = true
    nightWarning.Visible = false  -- Only show during Dusk
    nightWarning.Parent = gui

    -- XP notification (top center, floats up)
    local xpLabel = Instance.new("TextLabel")
    xpLabel.Size = UDim2.new(0, 200, 0, 30)
    xpLabel.Position = UDim2.new(0.5, -100, 0, 80)
    xpLabel.BackgroundTransparency = 1
    xpLabel.Text = ""
    xpLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    xpLabel.Font = Enum.Font.GothamMedium
    xpLabel.TextScaled = true
    xpLabel.TextTransparency = 1  -- Hidden by default
    xpLabel.Parent = gui

    -- Update loop (client reads server state via RemoteEvent)
    local function updateHUD()
        -- healthFill.Size = UDim2.new(healthPercent, 0, 1, 0)
        -- staminaFill.Size = UDim2.new(staminaPercent, 0, 1, 0)
        -- timeLabel.Text = formatTime(Lighting.ClockTime)
    end
end
```

---

## 8. Missions / Game Loop

### 8.1 Mission Structure

```
local MISSIONS = {
    -- Tutorial (forced, first 5 minutes)
    tutorial = {
        steps = {
            { type = "move", target = Vector3.new(...), prompt = "Walk to the door" },
            { type = "vault", target = fencePosition, prompt = "Sprint into the fence and press Jump" },
            { type = "slide", target = corridor, prompt = "Hold Crouch while sprinting" },
            { type = "kill", target = zombieId, prompt = "Click to attack" },
            { type = "reach", target = safeZone, prompt = "Get to the safe zone" },
        },
    },

    -- District missions (1-2 per district, unlocked in order)
    gangnam = {
        {
            id = "gangnam_1",
            name = "The Last Commute",
            description = "A car is blocking the road. Clear it.",
            type = "kill",
            target: { type = "Biter", count = 5, location = "gangnam_street" },
            reward = { survivorXP = 2000, item = "crowbar" },
        },
        {
            id = "gangnam_2",
            name = "Signal Fire",
            description = "Light the flare on the rooftop to signal the helicopter.",
            type = "reach",
            target: { position = "gangnam_rooftop", item = "flare" },
            reward = { survivorXP = 3000, item = "fire_extinguisher" },
        },
    },

    -- Night missions (available only at night, higher reward)
    night = {
        {
            id = "night_volatiles",
            name: "Volatile Hunt",
            description: "Kill 3 Volatiles before dawn.",
            type = "kill",
            target: { type = "Volatile", count = 3 },
            reward = { survivorXP = 5000, powerXP = 2000 },
        },
    },
}
```

### 8.2 Game Loop (what the player does)

```
SPAWN (safe zone)
    ↓
DAY (30 min):
    - Do 1-2 missions (Survivor XP + items)
    - Scavenge buildings (weapons, materials, DROPs)
    - Upgrade/craft at workbench
    - Explore new areas
    ↓
DUSK (5 min):
    - Siren sounds
    - "Find shelter" prompt
    - Run to nearest safe zone (or choose to stay out for XP)
    ↓
NIGHT (15 min):
    - If in safe zone: rest, craft, plan
    - If out: fight Volatiles/Blues (2× XP, high risk)
    - Night mission available (optional, high reward)
    - UV lights protect safe zones
    ↓
DAWN (5 min):
    - Zombies die
    - "You survived" + Survivor XP bonus
    - Return to safe zone
    ↓
REPEAT (harder each cycle: more zombies, stronger types)
```

### 8.3 Scavenging

```
-- Buildings have "searchable" containers
-- Player stands near one, holds E for 2 seconds, gets a random loot roll

local LOOT_TABLES = {
    apartment = {
        { item = "baseball_bat", chance = 0.3 },
        { item = "knife", chance = 0.4 },
        { item = "bandage", chance = 0.5 },
        { item = "materials_wood", chance = 0.3 },
        { item = "drop_package", chance = 0.1 },
    },
    office = {
        { item = "flashlight", chance = 0.3 },
        { item = "materials_metal", chance = 0.3 },
        { item = "drop_package", chance = 0.15 },
    },
    industrial = {
        { item = "wrench", chance = 0.3 },
        { item = "materials_metal", chance = 0.5 },
        { item = "molotov", chance = 0.1 },
        { item = "drop_package", chance = 0.2 },
    },
}

local function searchContainer(player, containerType)
    local table = LOOT_TABLES[containerType]
    for _, entry in ipairs(table) do
        if math.random() < entry.chance then
            giveItem(player, entry.item)
            return
        end
    end
    -- Nothing found
    return "empty"
end
```

---

## 9. Onboarding (First 5 Minutes)

```
-- This is a forced sequence. No zombies, no UI, no choices.
-- The player spawns, and the game guides them through:

local TUTORIAL = {
    {
        -- 0:00 - Spawn
        camera:LookAt(Vector3.new(...)),  -- Face the first obstacle
        showPrompt("WASD to move"),
        waitUntil(playerReaches(zone1)),
    },
    {
        -- 0:30 - First jump
        showPrompt("Press SPACE to jump"),
        waitUntil(playerJumps()),
    },
    {
        -- 1:00 - First vault
        showPrompt("Sprint (hold W) into the fence and press SPACE"),
        waitUntil(playerVaults()),
    },
    {
        -- 2:00 - First slide
        showPrompt("Hold C + W to slide"),
        waitUntil(playerSlides()),
    },
    {
        -- 3:00 - First wall run
        showPrompt("Jump toward the wall and hold the direction"),
        waitUntil(playerWallRuns()),
    },
    {
        -- 4:00 - First combat
        spawnZombie(1, "Biter", 10HP),
        showPrompt("Click to attack. Kill it."),
        waitUntil(zombieDead()),
    },
    {
        -- 5:00 - First night warning
        showPrompt("That was easy. Now... listen."),
        playSound("distant_volatile_shriek"),
        showPrompt("Night is coming. Find the blue light."),
        waitUntil(playerReaches(safeZone)),
        showPrompt("You made it. This is Seoul. Good luck."),
        -- Tutorial complete. Full game begins.
    },
}
```

**Key rules:**

- No UI during tutorial (no health bar, no stamina, no minimap)
    
- Camera is locked (can't look away from the prompt)
    
- No other players can see the tutorial player (put them in a private instance or hide them)
    
- If the player fails (e.g., doesn't vault in 30 seconds), show a hint: "Try sprinting faster"
    
- Total duration: ~5 minutes. No longer.
    

---

## 10. Multiplayer Rules

```
-- Co-op survival. No PvP.

local MULTIPLAYER = {
    maxPlayersPerServer = 8,
    sharedWorld = true,          -- Everyone sees the same map
    sharedZombies = true,        -- Everyone sees and fights the same zombies
    individualXP = true,         -- Each player levels their own character
    individualInventory = true,  -- Each player has their own items
    pvp = false,                 -- No player vs player damage
    safeZoneGriefing = false,    -- Can't damage players in safe zones (moot since no PvP)

    -- Zombie scaling:
    baseZombies = 30,
    zombiesPerPlayer = 10,       -- +10 zombies per additional player
    -- Total: 30 + (playerCount - 1) * 10

    -- If a player dies, they respawn at the safe zone.
    -- Their weapon is dropped. They rejoin the group.
    -- No "revive" mechanic (keep it simple).

    -- Chat:
    -- - Global chat (all players)
    -- - No proximity chat (keep it simple)
    -- - No trading (keep it simple)
}
```

**Server structure:**

- One server = one "instance" of Seoul
    
- Max 8 players per server
    
- If the server is full, new players go to a different server (different instance of the map)
    
- No cross-server interaction (keep it simple)