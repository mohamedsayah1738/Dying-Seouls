# V5 camera enters walls - high priority

23 Dec 2026. Separate issue. **Documented only. Not fixed, on Mohamed's instruction.**

## What happens
Running straight into a wall in first person puts the V5 eye up to 0.88 studs inside it (Measured, unmodified game). In one straight run into a test wall the eye was inside for 84 of 110 logged frames.

## Why
The V5 eye sits about 0.7 studs in front of the head centre, plus 0.35 when falling. The body stops at the wall, the eye does not.

## What it affects
- The view can see inside or through a wall.
- The jump arms and legs in [[Jump and Landing - Animated Candidate]] already measure walls from the body, so they do not depend on this eye.

## Not decided
No fix has been designed. V5 position, roll, shake and FOV are protected, so a fix needs its own approval. See [[First person camera V5 - integration]].
