# Last Sunrise movement reference
2026-12-17 · [[Parkour System]] · [[Movement Fix Log]]

[Open chapter player](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/LastSunriseReview/index.html) · [Original gameplay](file:///C:/Users/digit/Videos/2026-12-17%2011-56-58.mp4)

Reference only. No changes or approvals. Sampled the full 102.4 s first-person recording and examined selected transitions more closely, including consecutive frames of the wall exit. Compared with Config and ParkourClient in the running DYINGSEOULS Studio session. Script timings are nominal. No synchronized gameplay test or continuous real-time viewing.

## What to look for

- **0–3 s · Balance** The horizon leans on a narrow beam. Keep that separate from ordinary sprint bob.
- **21–24 s · Sprint** The hands alternate low in the corners and disappear between peaks. The right hand comes forward around 22.3 and 23.0 s. Keep the route visible. These are visual hand peaks, not measured foot contacts.
- **49–55.5 s · Catch and climb** The wall stays close while the view turns down and back up. From 54.65 to 55.05 s the rim drops through the frame and the arms clear the view. That short exit is only part of the move. Our standard pull from a hang uses 0.45 s up and 0.32 s onto the surface. Preserve the hang and both shuffles. Compare the final reveal separately from time spent hanging.
- **56.45–58.1 s · Low tunnel entry** The left arm sweeps up, the torso enters the lower view, and the camera banks while the arch keeps getting closer. The view comes back up inside the tunnel. The full visible transition takes about 1.6 s. The exact input and slide state are unknown. Our slide lasts 0.9 s with a nominal 0.126 s descent and 0.18 s recovery before camera smoothing. We already have tilt and lowering.
- **80–84 s · High reach** One arm fills the side of the view near the brick opening before the route comes into sight. Useful for framing. Palm contact and foot placement cannot be verified here.
- **87.3–88.5 s · Impact** Red screen edges, hands low, then the view recovers. This is insufficient evidence for a safe roll or cushioned landing.

## First comparison to run later

Use an isolated Studio copy and the same approach speed, camera and low opening. Record when the view starts dropping, crosses the threshold, and returns to sprint. Check whether the exit stays visible and whether forward travel stalls. Compare those three events before changing slide duration or adding camera shake. Keep the approved movement intact.

## Second recording · Tower ascent

[Open tower chapters](file:///C:/Users/digit/Documents/ChatGPT/DyingSeouls/LastSunriseReview/tower.html) · [Original recording](file:///C:/Users/digit/Videos/2026-12-17%2012-05-35.mp4)

Times count from the start of the video. The in-game timer is already running when the recording begins. Reviewed samples across 104.62 seconds and consecutive 60 fps frames at the final crest.

- **5–16 s** Alternating forearms frame the red ladder. The next rung stays visible through the middle. Use the passing rungs as a visual check on hand rhythm during sustained ascent.
- **35–47 s** Looking down shows the body and the drop between supports. The view then lines up with a gray pipe. Arms alternate again as a yellow mark approaches.
- **60–69 s** The view turns across steel braces with hands at different heights. Separate player look input from any automatic tilt when testing. The recording cannot distinguish them.
- **80.5–82.2 s** Alternating reaches give way to both arms framing the top. At 81.90 s the final red crossbar fills the foreground. By 82.20 s the platform and marker are visible. Like the first recording at 54.65–55.05 s, the route appears quickly at the end. These timings measure the reveal only.
- **94–101 s** The body comes into view looking down through the frame. Damage effects around 100.6 s make this a poor reference for safe landing.

### Dying Seouls design recommendation

ParkourClient disables default Humanoid climbing to avoid accidental grabs. Keep that behavior. For a future isolated test, designate a single service ladder on a pilot district roof access route. Alternate reaches as the player gains height, stop the cycle when stationary, then transition to the existing pull-up as the last rung clears. Keep the next landing visible. Check hand contact in third person and ensure nearby pipes and railings do not trigger a climb. No implementation or approval recorded.
