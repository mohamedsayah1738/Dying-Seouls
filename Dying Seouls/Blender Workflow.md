---
tags: [blender, workflow]
---
- [ ] # Blender workflow for Dying Seouls (Nov 30 2026)

How to use Blender properly for this game, and how I (Claude) use it without burning your usage. Linked from [[Working Rules]].

---

## 1. The biggest finding: our materials won't go into Roblox as they are
- **The problem:**
  - Our Blender materials mix several textures with noise inside the shader (mix_mat, the grime overlays, the tints).
  - Roblox can't read Blender shaders. A Roblox mesh only takes a SurfaceAppearance with 4 image maps: Color, Normal, Roughness and Metalness.
  - SurfaceAppearance only works on UV-unwrapped MeshParts.
  https://create.roblox.com/docs/resources/beyond-the-dark/building-architecture
- **The fix:** before export, every look has to be **baked** into those 4 images.
- **To keep memory down, bake into shared sheets rather than one unique texture per building.** Roblox's own big showcase map used a few swappable **trim sheets** for about 90% of its buildings and shared one SurfaceAppearance across many meshes. Editing one package updated 1,000+ wall panels at once.
- **For us:**
  - Bake a small set of shared sheets: plaster, brick, tile, concrete, metal, shutters, signs and windows.
  - Each building's walls then point to a strip of a sheet.
  - Unique bakes only for hero buildings, like Tongin Market or Daeo Bookstore.
  - This is the step to plan before any export.

**Export settings** (Roblox docs, https://create.roblox.com/docs/art/modeling/export-requirements):
- FBX, Path Mode = Copy, Embed Textures on.
- Apply Scalings = FBX Unit Scale.
- No leaf bones; Bake Animation off unless animated.

**Limits** (https://create.roblox.com/docs/art/modeling/specifications):
- 20,000 triangles per mesh.
- Watertight meshes with no zero-thickness faces. Our single-sided walls may need checking on import.

**Easier upload:** the official Roblox Blender plugin (github.com/Roblox/roblox-blender-plugin) uploads a Collection as a package that can auto-update in Studio.

> [!question] Scale check for you
> Roblox's showcase guide says 1 stud ≈ 28 cm, which is about 3.57 studs per metre. We picked 3.1 studs per metre earlier. Do you want to keep 3.1, which matches how big Roblox avatars look, or switch? Changing it later means rescaling everything, so it's worth deciding before export.

---

## 2. The Blender MCP tools and the cheap way to use each

These are the official Blender lab MCP tools we're connected to (list from projects.blender.org/lab/blender_mcp):

| Need | Cheap tool (use first) | Expensive (only when needed) |
|---|---|---|
| See what's in the scene | get_objects_summary, get_object_detail_summary (text) | screenshots |
| See the window layout | get_screenshot_of_window_as_json (text, no image) | get_screenshot_of_window_as_image |
| Check a look | render_thumbnail_to_path (small, low quality) | full render_viewport_to_path |
| Find API answers | search_api_docs, get_python_api_docs (bundled offline docs) | web searches |
| Heavy batch jobs | execute_blender_code_for_cli (background Blender) | big live calls that freeze the UI |

**Why this matters:** every image I look at costs a lot more than text. Most of the past usage went on screenshots and renders after each step, and on resending long code.

---

## 3. Python rules for fast, reliable builds
From Blender's own best-practice docs and long-standing BlenderArtists and Blender developer threads:
- **Avoid bpy.ops in loops.**
  - Operators trigger scene updates and get slower with every object added.
  - Build with bpy.data, bmesh and mesh.from_pydata, or foreach_set.
  https://blenderartists.org/t/generating-a-large-number-of-mesh-primitives/557667, https://developer.blender.org/T66613
- **Instance repeated things:**
  - Linked duplicates (object.copy() sharing one mesh) or geometry-node instances for windows, AC units, signs and trees.
  - We already do this for windows (V3_Win), AC units and ginkgos. Keep extending it.
- **Keep try/except out of tight loops.** It's much slower than an if-check. https://docs.blender.org/api/5.3/info_best_practice.html
- **Return small results.** Return counts and names, not full object lists or vertex data.
- **Keep code in the file** (text blocks plus G:\SeoulTextures\Blender\scripts). Call functions by name with a one-line exec instead of resending big scripts.

---

## 4. Add-ons and repos worth using
All free unless marked. Check each one before installing.

| Purpose | Tool | Note |
|---|---|---|
| Trees | Modular Tree (MTree, GoodPie fork), GPL | Oak/Pine/Willow presets, crown shapes, auto leaves. Better than our hand-built trees |
| Baking | EasyBake (github.com/leukbaars/EasyBake), Principled-Baker (github.com/danielenger/Principled-Baker) | Bake our shader mixes into Color/Normal/Roughness/Metal |
| UV packing | UV-Packer (free), Magic UV | Tight UVs = sharper textures for the same memory |
| LOD | Lodify (github.com/DB3D/Lodify) | Low-detail versions for far buildings |
| Collision | V-HACD (github.com/andyp123/blender_vhacd) | Simple collision shapes for Roblox |
| Node → code | NodeToPython (github.com/BrendanParmer/NodeToPython) | Turns a node setup into a script I can reuse |
| Batch FBX export | Batex (github.com/jayanam/batex) | Export each object separately (Roblox: max 200 objects per FBX) |
| Buildings | Building Tools (github.com/ranjian0/building_tools) | Reference for window/door/balcony ops |
| Textures | Poly Haven, ambientCG (public domain), ShareTextures | We already use Poly Haven |
| Wires | cityWire | Reference only; its license bans changing the code |

List source: https://github.com/agmmnn/awesome-blender

---

## 5. Videos
YouTube blocks me from opening videos and transcripts directly. Instead I used the written transcripts saved in GitHub repos (the Dying Light and Brink GDC talks) and written guides. If you find a Blender video you want me to learn from, paste the transcript (YouTube's "Show transcript" button, select all, copy) into chat or a vault note, and I'll read it.
