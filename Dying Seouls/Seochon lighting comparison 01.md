# Seochon lighting comparison 01
[[Seochon Brief]] · [[Seochon Real References]] · [[31_street_brick_houses_slope.jpg|Source photo 31]]

Concepts for review only. No Studio edits or preset selection. The street and perspective match closely across panels, with minor variations in small details. These are generated lighting studies.

![[SeochonLighting01.png]]

Compare the AC brackets on the left and steps on the right. Overcast gives the clearest view of both. Golden afternoon emphasizes the brickwork and casts long shadows. Blackout retains one lit window. Rain brings out the reflections on the road.

## Sunrise and sunset glare
The user accepts the four studies as a starting point. Prioritize the low sun and glare of Dying Light 1 at sunrise and sunset. Golden afternoon alone does not capture the desired effect.

Suggested next study · Keep the street and viewpoint consistent. Compare cool morning haze with pale gold sunlight against warmer evening light and long shadows. Show glare where the sun breaks past a rooftop, fading when the building hides it or the camera turns away. Keep ledges, ACs and stairs readable. Concept direction only. No Studio changes requested.

## Studio lighting pass 175
2026-12-16 · Unpublished Studio edit. Realistic lighting, atmospheric haze, sun rays, clouds, color grading, bloom and client glare with cover exposure. No asset, movement or building edits.

- Lighting.ClockTime defaults to 17.05 (about 17:03). Preview dawn at 6.75, noon at 12, night at 20. In Play change on the client. For Edit use [Preview](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/Lighting175/Preview.luau).
- ReplicatedStorage.SeochonLighting has Weather options Clear, Overcast and Rain. Rain controls light and clouds only. No rain particles or road materials. CycleMinutes is 0 to keep time fixed. Positive values are for per-client preview only, not synchronized gameplay.
- StarterPlayerScripts.SeochonOptics handles flare in Play. The original settings are in ServerStorage.SeochonLightingBefore175. [Restore helper](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/Lighting175/Restore.luau) is untested.
- Client Play checks showed flare facing sunrise and sunset at crossing 346 and no flare facing away, behind cover, inside the mart, or under overcast, rain and night settings. Unresolved red lines cross the sky. Mobile, low graphics and multiplayer are untested.

![[Lighting175-Sunset.jpg]]
![[Lighting175-Sunrise.jpg]]
![[Lighting175-Interior.jpg]]

## Rooftop sun and sky concepts
![[SunSky01.png]]

Design comparison only. No Studio changes or selection. [[41_rooftops_hillside_green_roofs_tank.jpg|Photo 41]] informed the architecture. The four generated views share the rooftop framing with small differences in detail.
- 01 Harran-inspired · broad golden glare and haze
- 02 Photorealistic · narrow glow and clear distance
- 03 Cinematic apocalypse · copper haze and a muted disc
- 04 Cinematic hybrid · horizontal streak, lens reflections and directional rays

Compare the visibility of the planks, AC and distant roofs when choosing the strength of the glare.

## Preferred sunset direction · 01 and 03
Keep 01’s broad luminous glare with slightly more orange and 03’s dark skyline and clouds. Preserve the light catching the planks and parapet edges. New concept for review only. Studio unchanged.

![[SunSkyBlend01.png]]
Approved visual reference · SunSkyBlend01.png (01 and 03 blend). Use this for future sunset comparisons. Approval applies to the concept only. Studio unchanged.

## Amber sunset · Studio 185 · 2026-12-17
Unpublished edit. Approved SunSkyBlend01 at left, actual Studio Play view at crossing 346 at right. Review of the implementation pending.
![[Sunset185-Comparison.png]]
![[Sunset185-street.jpg]]

Clear, ClockTime 17.22. CycleMinutes remains 0. ReplicatedStorage.SeochonLighting grades the late afternoon and StarterPlayerScripts.SeochonOptics adds a camera-facing core and glow. The three test district boxes stay visible in Edit. Use ShowDistrictGuides on the module to restore them in Play.

Verified in Play after restart. Sun visible facing west from the crossing. Glare off after turning away, under the market canopy and in the mart. Checked 14:00 and toggled guides both ways. The skyline is less detailed and the cloud edges and rays softer than the concept. The overlay checks physical occlusion but cannot sample moving cloud opacity. Lower graphics and mobile untested.

Backups in ServerStorage.BeforeSeochonAmber175 and PreSunset185. [Source and captures](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/Pilot-Tongin/Sunset185/)

## Lighting deferred · 2026-12-17
Keep the current sunset for now. The user considers it serviceable but still short of the Dying Light 1 reference. Revisit after the Pilot has representative building materials and detailed props. The approved concept remains the target.
- [ ] Soften the sun edge, add definition to cloud edges and shafts of light, and balance warm highlights with cooler shadows.
- [ ] Review sunrise separately. Compare both times from the same rooftop and street positions and check that the route remains readable.
