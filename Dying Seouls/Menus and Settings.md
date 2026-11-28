# Menus and settings

## Launch menu (like Dying Light when the game starts)
- Shows every time you join: PLAY, SETTINGS, QUIT.
- On a first join, PLAY goes into the character creator.
- Background: a still image (his Blender render). Paste the image id into ReplicatedStorage > Menu > Config, along with an optional logo, music and version text.
- The infected leave you alone while you're on the launch menu.

## Pause menu
- P opens it (the key can be changed): RESUME, CHARACTER, SETTINGS, QUIT.
- Roblox can't pause, so the infected can still attack you while it's open.

## Settings
- AUDIO: master, music, sound effects, ambience, interface.
- CONTROLS: mouse sensitivity, invert look, and every key can be rebound.
- DISPLAY: field of view, brightness, show HUD.
- EFFECTS: the collaborator's comfort sliders (camera shake, camera movement, FOV effects, speed blur, particles, adrenaline, roll tumble), plus Reduce motion as a preset.
- Saved per player. In Studio this needs Game Settings > Security > Enable Studio Access to API Services.

## Status
- Built and tested.
- No music yet, see [[Systems To Build]].
