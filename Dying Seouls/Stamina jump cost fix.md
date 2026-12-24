# Stamina jump cost fix

23 Dec 2026. Separate from the jump animation. **Not integrated. Waiting for approval.**

Test copy: `ParkourAnim\StaminaFix\StaminaFix_Test.rbxl`

## Cause
Config.Stamina.JumpCost is 0.1. One key press makes Roblox fire JumpRequest three times over three frames: state Running, then Jumping, then Freefall. FloorMaterial still reads as ground in all three, so ParkourClient charged 0.1 each time (0.3). Holding the key added a fourth on landing.

## Change (ParkourClient only)
- Removed the spend from the JumpRequest handler.
- Added it to the existing StateChanged handler: when the state becomes Jumping and mode is Normal, spend JumpCost once. A jump cancelled by the slide rule is not charged.

## Tests
| Test | Before | After |
|---|---|---|
| Single tap | 0.3 | 0.1 |
| Held 2 s | 0.3-0.4 per jump | 0.1 per jump |
| Fast taps, some in the air | 0.3-0.4 per real jump | 0.1 per real jump |
| Jumping switched off | not tested | no charge |
| Jump during a slide | not tested | no charge |
| Sprint jump | 0.3 (seen earlier) | 0.1 |
| Empty bar | jumps still allowed | same |
| Respawn | not tested | full bar, 0.1 per jump |

Same jump height and flight, regeneration still starts after the same delay, sprint drain unchanged. Not tested: gamepad, touch, multiplayer.

## The two failed jumps after a teleport (checked 23 Dec)
- Open ground right after a teleport: fixed copy 6 of 6 jumps, unmodified baseline 4 of 4.
- Both versions fail to jump when the character is still in the air (no jump, no charge) or when a climbable ledge is in front (the press starts a climb).
- The fix adds no new input rejection. The original two presses were not logged, so which case hit them is unknown.
