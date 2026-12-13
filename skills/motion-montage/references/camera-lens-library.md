# Camera and lens library

Every storyboard card names **one camera move and one lens** from this list. `montage-motion` builds the move from its recipe, and `montage-critic` checks variety and lens fit.

**Rig (3D-world style):** `cam = { az, el, dist, tx, ty, tz, sy, lens, fstop, roll }`
- `az` orbit angle, `el` elevation, `dist` distance to the target
- `tx/ty/tz` look-at target, `sy` screen shift in px
- `lens` in mm, `fstop` depth of field, `roll` Dutch tilt in degrees

All values are pure functions of `t`, keyed to word onsets and eased `inOutCubic` unless noted. A hard cut is two keys 0.001 s apart. In a flat 2.5D composition, map `dist` to scale, `az`/`tx` to x, and `el`/`ty` to y on the `MM.camera()` layer stack.

Entry format: **name**: use when · recipe · speed/ease · sound · common mistake

## Moves
1. **Tilt up**: reveal height · el 3→20, ty 2→8, dist fixed · 1.2–2 s · soft riser · tilting past the subject.
2. **Pan right/left**: follow a sentence, reveal a neighbour · az ±25–40, dist and target fixed · 0.8–1.5 s · whoosh −14 dB · panning against RTL reading flow by accident.
3. **Dolly in**: focus, "this matters" · dist ×0.55–0.7, lens fixed · 0.8–2 s outCubic · low swell · stopping mid-word; land on the onset.
4. **Dolly out**: reveal context · dist ×1.6–2.4 · 1–2.5 s · soft whoosh · subject too tiny (keep it ≥35% of frame width).
5. **Truck left/right**: lateral slide with parallax · shift tx/tz sideways, az fixed · 1–2 s · none or whoosh −18 · mixing it up with a pan.
6. **Tracking in/out**: move with a subject toward or away · target follows the subject, dist ±40% · match subject speed · light whoosh · target lag.
7. **Tracking follow**: ride behind a moving object · target = object ×0.8, dist 13–15, az trails 20–40° · smooth lerp · none · overtaking the object.
8. **Sideways**: walking-beside feel · az 80–95° to facing while tx moves · 1.5–3 s · none · text going edge-on.
9. **Handheld**: urgency · roll ±0.4°, tx/ty noise ±0.05 from sines at 0.7/1.9/3.1 Hz · constant · none · shaking text (shake the world layer only).
10. **Boom/crane up**: rising ambition · ty 2→10 and el 5→20 together · 1.5–3 s · riser · cutting before the top.
11. **Arc**: orbit a hero object · az ±40–70, dist fixed, target on the hero · 2–4 s inOutSine · none · target drifting off-centre.
12. **Static**: calm, right before a payoff · only a 1% scale breath · ≤1.5 s · silence · frozen >0.7 s = dead air.
13. **Whip pan**: hard transition on a hit · az +90…+140 in 0.12 s, strong blur (`--shutter 4`), cut into a shot that is already panning · whoosh −8 dB · no blur looks like a glitch.
14. **Roll**: twist, disorientation · roll 0→±15° in 0.6 s, snap back · tick or whoosh · never past 20°, never on text.
15. **Low-angle move**: power and scale · el 2–5, lens 24, dist 15–22, rising ty · 1–2 s · sub-bass · the floor clipping the lower third.
16. **High-angle move**: overview · el 35–55, dist 24–30 · 1–2 s · airy · flattening when el > 60.
17. **Dutch move**: tension, a problem · roll 6–12° held, drift ±2° · 1–3 s · low drone · using it for the whole film.
18. **Bird's eye**: layouts and maps · el 85–90, dist 20–28, lens 35 · slow push · none · mirrored RTL text.
19. **Fish-eye**: energy on objects · lens 8–12, dist 4–7 · ≤1.5 s · pop · faces distort.
20. **Worm's eye**: monumental reveal · el −5…0, lens 20–24, low ty · 1–2 s · swell · clipping under the floor.
21. **Zoom in/out**: lens only, 24→50 (in) or 50→24 (out), dist fixed · 0.6–1.2 s · tick · looks flat and cheap next to a dolly.
22. **Floating camera**: dreamy premium calm · drift az ±6, ty ±0.3, dist ±0.4 from 0.15–0.3 Hz sines · constant · soft pad · a visible loop.
23. **Combination**: the hero shot · chain 2–3 moves: dominant 60%, supporting 30%, tiny 10% (e.g. crane up + arc + dolly out).

## Signature recipes
- **Drone pull-back (hook):** one continuous move from a close detail to the whole world. az −16→34, el 5→22 (rises as v^1.3), dist 4.2→27 in log space (4.2·(27/4.2)^u), target from the detail to the world centre, lens 46→30, roll −2.5→0, u = inOutCubic. Reveals the duplicates one by one; end on a hit-stop.
- **Dolly zoom:** dist 14→30 while lens = 24·dist/14. 0.3–1 s only.
- **Screen-in-screen pull-back:** start at 3× on a screen inside the scene that plays the opening of this same video, dolly out to 1× to reveal the device (projector screen, phone, monitor). Strong "this very video" proof beat.
- **Hook rhythm:** one continuous drone move feels more cinematic than 4 hard cuts in 2 s.

## Lenses (mm)
- **14/18** ultra wide: interiors, distortion; keep subjects off the edges.
- **24** wide: drama and depth, low-angle hero shots.
- **35** default storytelling: UI plus world.
- **50** natural: calm explaining.
- **85** portrait compression: one object, fstop 1.2–1.8.
- **135+** telephoto: stacks layers with strong compression.

Rules: change the lens only with a dolly (dolly zoom) or on a cut. Wide = small dist, tele = large dist. No more than 2 lens families per film.

## Variety and QC
- No two consecutive shots with the same move. No more than 3 moves starting together.
- A move starts 0.05–0.35 s before the word that motivates it and settles on the word.
- Keep the platform safe zones clear once the move ends (9:16 Reels: top 10%, bottom 25%).
- The critic lists the moves used and flags repeats and lens misfits.
