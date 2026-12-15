# Designed worlds and 3D scenes (the quality bar)

A finished film is a **designed world**, not text on a background. The viewer should feel a place, a
camera inside it, and objects that change as the words are spoken. This file is the recipe that took
a reel from "slideshow" to "studio" in practice. Read it in Phase 2 (style lock) and Phase 4 (build).

## 1. The bar (every film, any topic)

- **A world built for the topic.** A 3D scene (three.js), or photos, footage and 2.5D parallax layers
  when they fit better. The look follows the subject: a tech topic can be a glass building at night; a
  food, property, family or news topic gets daylight, paper, film or real photography. **Lighting,
  glow and bloom are tools, not a requirement.** Use them only when the topic calls for them.
- **A camera with intent.** A different named move per scene from `camera-lens-library.md`, motivated
  by the words, blended across cuts, with a focus pull on close shots.
- **One design system.** One style lock per film: palette, two type families, one card style, one
  hero-word treatment, used everywhere.
- **Story in the picture.** Objects change state on the word that names the change (a desk goes
  silent, turns red, turns green), so the film reads with the sound off.
- **Clean type zone.** Hero words sit on a calm area; the 3D subject is framed below them.

## 2. Look-dev before the voice exists

Don't wait for the recording to show the look. Build a **provisional word clock** from the script and
render real frames, then retime on the real voice (everything is keyed to `MM.at('word')`, so the
retime is automatic):

```python
# rough clock: ~0.10 s + 0.043 s per letter per word, +0.30 s after … ? , +0.16 s after . : ،
# write the same {words, lines, markers, duration} shape that align.py writes → timeline.js
```

Then render stills for every scene and a 10–15 s motion preview (`--fps 30 --from 0 --to 14`) with a
bed and SFX. **The client board shows these real stills and the preview**, never CSS sketches.

## 3. three.js inside a composition

- `bash engine/three/build_three.sh project` bundles three@0.170 + `EffectComposer`, `RenderPass`,
  `UnrealBloomPass`, `BokehPass`, `OutputPass`, `RoomEnvironment`, `RoundedBoxGeometry` into
  `lib/three-bundle.js` (`window.THREE`, `window.TX3`). A page loaded from `file://` cannot import ES
  modules, so the bundle is one classic script.
- Renderer: `antialias: true, preserveDrawingBuffer: true`, `setPixelRatio(1)`, ACES tone mapping,
  `scene.environment` from a PMREM of `RoomEnvironment` (low `environmentIntensity`, ~0.3).
- Call `composer.render()` **inside `render(t)`**; every object's state is a pure function of `t`.
  No `requestAnimationFrame`, no `Math.random()` (seed from indices: `sin(i*12.9898)*43758.5453`).
- Headless WebGL works with a system Chrome: `MM_CHROMIUM=/usr/bin/google-chrome`. Expect about
  **1 frame/s** per worker at 1080×1920 with bloom + depth of field. A 47 s film at 60 fps is about
  45 min on 2 workers; render stills and a short preview first, the full film once.

## 4. Camera rig (pure function of t)

```js
// spherical rig around a target; lens in mm on a 36 mm-tall vertical frame
rig({az, el, dist, tx, ty, tz, lens, roll})   // → position, lookAt, fov = 2·atan(36/(2·lens))
shot(t)   // one function per scene: returns the rig values, keyed to word onsets
camAt(t)  // blends the previous shot into the next over 0.7 s starting 0.35 s before the cut;
          // a deliberate hard cut (on a hit word) skips the blend
```

- **Keep the type zone clean:** `camera.setViewOffset(1080, 1920, 0, -250, 1080, 1920)` shifts the
  rendered subject ~250 px down without changing the move, so hero words sit on dark space. Add a dark
  top gradient (opaque to ~40% of the top band) under the captions.
- **Focus pull:** each frame set `bokeh.uniforms.focus = distance(camera, target)`; aperture
  ~0.002 for 50 mm+, ~0.001 at 40 mm, ~0.0004 for wide shots.
- **Drone pull-back from inside a building:** grow the distance *outwards* first (low elevation),
  then rise; a camera that rises through a floor slab or brushes an emissive edge strip blows out.
- **Over-the-shoulder:** never put a character's head between the lens and the screen it looks at;
  raise the elevation or move to a 3/4 angle.

## 5. Look checks that caught real problems

| Symptom in the stills | Cause | Fix |
|---|---|---|
| Big violet/white hotspots on floors | Clearcoat + point lights near the lens, strong rim light | Clearcoat ≤ 0.25, roughness ~0.3, point lights ~5, rim ~0.5 |
| A solid colour plate across the frame | A full box used as a "scan" effect | Build rings from 4 thin bars; fill at ≤ 5% opacity |
| Hero word rendered as a solid rectangle | `background:` shorthand reset `background-clip:text` | Change only `background-image` in variants |
| Giant blurry blob in the foreground | Camera inside or right behind a character | Move to 3/4, raise elevation, or cut |
| Labels cut at the frame edge | Projected tags off-screen | Clamp x to the safe width; show tags only on wide shots |
| Wide shot reads as tiny | Distance too large for a 32 mm lens | Bring the camera in; the subject fills ≥ 60% of the width |

## 6. UI cards in a 3D world

Dark glass cards (gradient border, header with a small icon square, English micro-label, status pill)
float in the safe zone and **point at their subject** with a thin leader line from the card edge to the
projected 3D position (`vector.project(camera)`). Cards enter blur-to-sharp with a small 3D tilt,
drift gently while held, and leave before the next scene's card arrives.
