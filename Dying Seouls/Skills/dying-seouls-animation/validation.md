# Animation validation · shared by Claude and Codex

Use this on the current movement only. Scope comes from the owner. During research, questions and static review, identify the evidence to collect and use existing evidence where it applies. Never animate, add instrumentation or open a place just to satisfy a stage the owner has not authorized. A review can write a report in a separate workspace unless the owner requested no writes. If read-only output is required, inspect existing evidence and give the same decision in chat.

## One command per candidate

Use Python 3.10+ with the scripts beside this note. No package installation, Claude API or network required. In PowerShell from the project root, set the paths, then run the appropriate command. Replace the example profile with this candidate's profile. Always use a new output directory.

~~~powershell
$s = "$HOME/Documents/DyingSeouls/Dying Seouls/Skills/dying-seouls-animation/scripts"
$out = Join-Path $PWD ("AnimationQuality/reports/" + [guid]::NewGuid().ToString("N"))
python -B "$s/validate.py" --profile "AnimationQuality/examples/after.json" --out $out
Get-Content -LiteralPath "$out/Review.md"
~~~

For the historical lowvault01-final1 archive only, substitute `python -B "$s/validate.py" --low-vault --out $out`. This reads the original project paths, runs background Blender with auto-execution disabled and decodes the original FP 06 video with the existing local FFmpeg binary. Missing tools leave that layer incomplete. The generic command works without these binaries. Run `python -B "$s/selftest.py"` to check the installation. If the notes folder is unavailable, the installed skill contains the same scripts. With no local execution, supply a prepared profile and mark validation pending. Never claim a check ran because the command was written.

Open Review.md and results.json for the same output. Exit 0 clears only the checks actually specified. Exit 1 reports a limit violation or review flag. Exit 2 includes missing evidence or an invalid run. Read the report even if the process returns nonzero. Never promote any result to an overall score, consent, integration or publishing. The owner's exact-version approval and Check-Movement.ps1 stay separate.

## Prepare one profile before tuning

Choose the ordinary movement and the case that broke it. Record baseline, protected systems, expected phases, measurement units, reference timestamps, permitted tolerances and the visible rejection criterion before evaluating the candidate. Use [[Dying Seouls Movement Checks]]. Keep camera, body, geometry, approach, speed, lighting and input conditions comparable. A callback or joint location cannot prove visible contact. Do not invent target numbers. Use REVIEW for exploratory flags. Mark absent reference, visual or technical evidence as missing in the handoff.

Create a JSON profile alongside that pass's evidence. Use real candidate ID and the hash of the saved candidate, plus one file hash per case. PowerShell `(Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash` gives a digest. Use relative filenames or forward slashes. Save hashes when capturing, before subsequent editing. A hash taken later identifies a file and does not prove which build generated a historic run. Keep failed results and supersede only by explicit run ID. List every required case before collecting evidence, including the control. Cases are compared only where specified.

Each CSV has one continuous take, first row field names and one row per actual sample. Use seconds in t with no cuts, sorted and strictly increasing. Use actual timestamps even when the intended FPS was 60. CSV vector cells contain quoted JSON arrays. A JSON array of objects also works. A short example follows. Values illustrate format and are not universal limits.

~~~csv
t,contact,sole,clearance,wristQ,screenXY,bodySpeed
0,0,"[0,0,1]",0.12,"[1,0,0,0]","[0.21,0.8]",4.8
0.0167,1,"[0,0,1]",0.003,"[1,0,0,0]","[0.22,0.8]",4.7
0.0333,1,"[0,0,1]",0.002,"[1,0,0,0]","[0.23,0.8]",4.6
~~~

~~~json
{
  "movement":"Movement name",
  "candidate":"unique-saved-version",
  "artifact":"candidate.rbxl",
  "sha256":"digest of candidate",
  "required":["ordinary","repro"],
  "protected":[{"file":"Camera.lua","baseline_sha256":"digest of earlier protected file"}],
  "cases":[{
    "id":"ordinary",
    "source":"Studio final displayed mesh",
    "conditions":"left foot, 60 fps, normal input, side camera, obstacle A",
    "file":"run.csv","sha256":"digest of trace","max_gap":0.025,
    "checks":[
      {"field":"sole","kind":"drift","window":[0.0167,0.0333],"max":0.03},
      {"field":"clearance","kind":"range","min":-0.02}
    ],
    "events":[{"field":"contact","threshold":1,"expected":0.0167,"tolerance":0.017,"reference":"documented onset"}],
    "compare":[{"field":"screenXY","file":"reference.csv","sha256":"digest of reference","reference":"matched control","offset":0,"max_gap":0.025,"max":0.02}]
  }]
}
~~~

This example intentionally leaves repro missing. Add its own case and measured files. The actual tests in `AnimationQuality/examples/before.json` and `after.json` use real Low Vault Studio traces. They only exercise the planted interval.

- **range** checks min and/or max for each scalar. Use signed collision distance with negative inside. Include actual visible geometry, both palm gap bounds, shoes, chest and thigh. For a direction-specific pace, record signed forward displacement divided by actual elapsed time.
- **drift** measures distance to the first observed position in one continuous plant. Use the loaded surface point in obstacle space, splitting heel to toe and regrips. Do not lock a sliding leg, swinging limb or rotating mesh center. **speed** takes the magnitude of position change per second. **drop** detects downward change between adjacent samples in an interval expected to rise.
- **angular_rate** measures shortest rotation between normalized quaternions in degrees per second. Record parent-relative orientation using a consistent component order. Inspect palm and thumb orientation separately. Shortest rotation cannot reveal spins between samples.
- **hold** tracks a stationary point while a separate scalar driver is active. Example `{"field":"screenXY","kind":"hold","driver":"bodySpeed","min_motion":2,"epsilon":0.002,"max":0.12,"severity":"REVIEW"}`. Use only on intervals intended to move. Normalize XY by viewport and exclude invisible points and cuts. Missing points are unknown. A steady grip is intentional.
- **events** use first threshold crossing. Start before contact. **compare** compares matching scalar or position channels by linear interpolation at native reference times with one constant offset in seconds. Candidate time equals reference time plus offset. Do not use this for rotations, categorical data or unrelated techniques. Keep synchronized samples and ensure the target spans the event. Reference permission still applies.
- All checks allow a closed window in seconds. Set max_gap for the actual capture tolerance. Save separate cases when FPS, camera, avatar, movement state, takeoff side, build or support surface changes. Inspect any unused channels or absent requirements manually. The tool cannot tell that somebody left a required test off a checklist.

## Gathering the evidence

Use the project's authorized isolated instrumentation. Record in the same frame the movement state, input distance and foot, actual elapsed time, evaluated body and camera, displayed FP and TP limb transforms, surface samples, camera projection and active overrides. Check final visibility against the capture. Keep separate clocks for animation phase, runtime and video. Never substitute nominal marker times for detected contact. Normalize existing Studio exports to the format above and preserve originals. No code is injected into Studio by these scripts.

For authored Blender takes use a copy of scripts/lv01_scene.json with the correct rig name, enabled collections, bone and mesh names, obstacle and frame ranges. Omit box or pairs where inapplicable. Sample only saved, trusted lab sources in a fresh evidence directory.

~~~powershell
$blender = "C:/Program Files/Blender Foundation/Blender 5.3/blender.exe"
& $blender --background --factory-startup --disable-autoexec $blend --python-exit-code 1 --python "$s/sample_blender.py" -- $sceneJson $newTrace
~~~

Use the resulting JSON as file and add the matching take ID as `"take":"left"`. The .blend hash must match. Fields are bone.q, bone.pivot, mesh.minZ, mesh.box, mesh.top, mesh.local and meshA~meshB. Substitute exact names. Times start at zero per take. minZ assumes a Z-up world. box uses the most separated axis for each vertex relative to an orthogonal cuboid. top uses vertices within its footprint. local is mesh origin in box local units. Triangle pairs count intersections without measuring penetration depth. Vertex checks can miss edge crossings. Blender geometry cannot establish Studio collision or gameplay quality.

## Decide what to do

- Sprint and walking use plant and hand paths, rotation, cadence, start/stop and turns. Jump and landing use toe-off, contact, height, compression and recovery with both leading feet. Slide uses clearance under a solid obstacle, hip support, free exit and blocked exit. Catch, shuffle and pull-up use separate grips, load transfer and destination. Vaults use the actual support pattern, close and angled entries and exit stride. Combat and prop interactions use impact timing, first object response, clearance and release. Specify evidence for each new movement separately.
- Use a small preview before full regression. Report the first failed event, view, file, timestamp, worst value, duration when known, suspected writer and a protected comparison. Check clean 1× playback separately. If authorized, change one cause and rerun matching cases with fresh hashes. Preserve reports. Stop after two failed corrections of one defect. No silent threshold changes or replaying old results as new evidence.

