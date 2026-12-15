# Changelog

## 1.4.0 (2026-12-15): the quality bar and designed 3D worlds
- New **quality bar** in SKILL.md: every film is a designed world built for its topic, with a cinematic camera per scene, one design system, story told by objects changing state, and real frames before approval. Lighting and glow are tools chosen by topic, not a requirement.
- New `references/3d-world.md`: three.js inside a deterministic composition (camera rig with cut blending, `setViewOffset` to keep the type zone clean, focus pull with BokehPass, drone pull-back without blowouts, glass UI cards with leader lines) and a table of look problems found in real stills with their fixes.
- New `engine/three/build_three.sh`: bundles three@0.170 with EffectComposer, UnrealBloomPass, BokehPass, OutputPass, RoomEnvironment and RoundedBoxGeometry into one classic script for `file://` renders.
- Storyboard: the client board shows real rendered stills and a 10–15 s motion preview, never CSS sketches. New look-dev step on a provisional word clock when the voice isn't recorded yet.

## 1.3.3 (2026-12-13): templates inside the new safe zones
- `showreel` and `voice-kinetic` templates moved inside the 15% / 30% Reels zones (layout probe clean, same as before); captions bar now sits at y ≈ 1200–1320.

## 1.3.2 (2026-12-13): review fixes
- Reels safe zones tightened to top 15%, bottom 30%, sides ~5.5% (`MM.SAFE` and the layout table).
- Voice: ask at intake (untouched by default, or light clean-up); removes the conflict between the clean-up step and the "do not touch the voice" rule.
- README: Node 22+, `--shutter 4` for finals, critic described with the 9/8 bar.

## 1.3.1 (2026-12-13): the 9/10 bar
- New scored category **Camera** in the QC rubric.
- Ship bar raised: motion, camera, life and edit must each score ≥ 9/10 (others ≥ 8). Up to four fix loops.
- "What a 9 needs" checklist for motion, camera, life and edit.

## 1.3.0 (2026-12-13): camera language, reference remakes, props world
- New `references/camera-lens-library.md`: 23 named camera moves with recipes, speeds, sounds and common mistakes; signature recipes (drone pull-back, dolly zoom, screen-in-screen pull-back); lens rules. Every storyboard card now names a move and a lens.
- New `references/remake-from-reference.md`: measure a reference video (frames, contact sheets, script), write a montage breakdown, pass an originality gate, then beat it.
- New "Studio Props World" preset: one light world, realistic metaphor props at 3 depths, continuous camera journey, focus-in type with accent slams.
- Storyboard rules: SFX peaks sit on the visual event (advance the picture, never the voice); client board page with live 9:16 frames, 3 options per scene, note boxes and one "send comments" button.

## 1.2.0 (2026-11-05): lessons from the Arabic Claude-montage reel
- New `engine/align/` (esalign, refine_pauses, phrase_even, snap_minima, dp_align): forced alignment with no ASR model (eSpeak NG + MFCC DTW), for blocked networks and Arabic dialects.
- Ghost karaoke is now opt-in. New intake step: ask the reveal style and show what each option does (`references/reveal-styles.md`).
- New sync rule: text, images and cards appear on the onset of the word that names them.
- New light "Sky Light" preset; delivery notes (light phone copy, limiter, duplicated-word cut, voice stays untouched).

## 1.1.0 (2026-10-14): lessons from the first real remake
- New `voice/separate.py`: pulls the voice out of a finished video (UVR via sherpa-onnx), for remaking an old video.
- `transcribe.py`: new `--parakeet` backend (sherpa-onnx Parakeet TDT). Offline, accurate English word onsets.
- `qc_video.py`: sync is judged per accent type. Pops and hits are checked against word onsets, strikes against word ends, and cut whooshes against the cut-ahead window. `{"free":true}` marks a deliberate cue.
- `panel` and `stack` transitions get velocity-based directional blur, and `zoom` gains `blurB`.
- Docs:
  - use `--shutter 4` for finals, because 2 leaves double images on fast moves;
  - a warning about the empty middle frame of `sweep`;
  - two new patterns: ghost karaoke, and slot-then-payoff.

## 1.0.0 (2026-10-13)
- Engine: deterministic HTML→MP4 renderer (Playwright + ffmpeg), parallel workers, sub-frame motion blur (`--shutter`), stills/contact sheets, layout QC probe.
- Runtime: easing vocabulary and springs, keyframes, stagger, seeded drift, speed ramps; camera with parallax depth; velocity motion blur; footage image sequences; the voice word clock; sound cues.
- Kinetic type: fit-to-width, masked rise, onWords, pop, cascade, track-in, weight morph, highlight, strike, swap, counter, typewriter, captions.
- 12 transitions: cut, panel, wipe, push, whip, zoom, iris, slats, sweep, stack, dissolve, dip.
- Audio: synthesised music bed (pulse/warm/tense), 9 SFX types, ducking, two-pass −14 LUFS master; beat detection.
- Voice: clean-up chain with a spectrum print, Whisper word timestamps, script alignment with a diff report, envelope for waveforms.
- QC: dead-air (freezedetect), loudness and true peak, cuts, sync vs words, contact sheet.
- 7 agents: director, timing, storyboard, motion, editor, sound, critic.
- Templates: `voice-kinetic`, `showreel`.
