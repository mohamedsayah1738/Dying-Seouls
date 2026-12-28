# Working rules (for Claude)

Read this before doing any work on the game.

For any parkour or movement animation, read [[Parkour Animation Development Standard]] first and follow it (23 Dec 2026).

All character animation also uses the labeled rig, without being asked: [[Character Animation — Rig Labeling and Debug Standard]] (27 Dec 2026).

## This vault
- Vault: C:\Users\digit\Documents\DyingSeouls (synced to GitHub mohamedsayah1738/Dying-Seouls). Game notes live in the Dying Seouls folder and on Dying Seouls.canvas. Don't touch anything else in the vault.
- Keep adding to these notes whenever something is worth remembering: decisions, rules, references, what got built or changed.
- Save references (screenshots, videos) into References with a line on what to copy.

## How to work
- Ask questions when unsure. Don't guess.
- Follow the references exactly. Copy what's shown, don't invent a different take.
- No shortcuts, and nothing drastic that wastes time and usage.
- Don't take actions that weren't asked for. Check first.
- Usage is limited: keep checks and screenshots to what's needed, and say when something big is about to cost a lot.
- If a change is big or risky, explain the concern before committing to it.

## Blender
- First-person arms: he wants custom ones that look realistic like Dying Light. Never blocky, box-built hands (the krunker.io look).
- Before showing any pose: check that nothing intersects (hands, arms, blade), and check which arm is in front against the reference frame.

## In Studio
- Back up the collaborator's scripts to ServerStorage > Backups before editing them.
- Never delete the collaborator's parkour.
- Check Creator Store models for hidden scripts before using them.
- Studio MCP permission settings are Mohamed's to change.
- Remind him to press Ctrl+S after changes.

## Files and accounts
- Downloads need his permission first, and go to G:\SeoulTextures, never the Downloads folder.
- Never enter passwords.
- Documents to download are made as PDF.

## Writing
- Code comments: short, plain and human. No AI-sounding words.
- Replies: no shaded inline code. Plain text for names and values; code boxes only for things to copy.

## Modelling (Nov 29)
- From now on, models are made in Blender, not built from parts in Roblox Studio.
- Blender file: G:\SeoulTextures\Blender\DyingSeouls_Models.blend (1 unit = 1 stud; "Models" collection is exported, "Reference" is not).
- Test place for models: separate game for now, place 135913109393772 (game 10779727669). Flat grey floor, 10-stud grid, character-size block. Finished models go into the Dying Seouls map after testing.

## Quality bar (Nov 29) - never forget
- Nothing "made in Roblox" looking. No flat colours: every surface gets a real texture (carpet in some homes, wooden floors, tiles, fabric, metal, plastic), colour combined with texture.
- Don't cheap out, make decisions on my own, and add extra detail he didn't list.
- Realistic human scale: 1 m = about 3.1 studs. Ask if a person could actually live in, fit in or move through a space.
- Interiors only where access isn't blocked. Garage shutters and boarded doors stay shut. Some places ransacked, some untouched.
- Nothing gets exported to Roblox until he says he's satisfied.

## Source game (Nov 30)
- The game is based only on the first, base Dying Light. Not Dying Light 2 (Aiden), not The Beast. Research and design follow DL1.

## Saving usage (Nov 30) - follow every session
- Look with text first (get_objects_summary, the window-as-JSON tool, returned counts), then always check visually (Dec 6, Mohamed's call): after each build or fix step, take a small screenshot or thumbnail in Blender, or a screen capture in Roblox Studio, to see the real result instead of guessing. Show him what changed.
- Keep images small (render_thumbnail_to_path, close-up framing). One image per step is fine; avoid full-size renders.
- Keep code in the Blender file and the scripts folder. Call functions by name instead of resending long code.
- One execute_blender_code call per logical step, and return short results (counts, names), not big lists.
- Heavy batch builds go through background Blender (execute_blender_code_for_cli) when possible.
- Don't re-read files I already have. Check a device commit once with a directory listing.
- Research: plan the searches, run them together, then open only the best 2-3 sources per topic.
- Save the .blend at each milestone. On long jobs, write a short status note in the vault so a fresh session can pick up without re-explaining.
- Before anything big (whole districts, bakes, deep research), say roughly how heavy it is and ask first.
