# Remake from a reference video ("like this, but better")

Use when the user sends someone else's video and asks for the same style. The goal is the **craft**, never the content: same level of editing, a different idea, wording, metaphors and order.

## 1. Measure the reference
```bash
ffprobe -v error -show_entries format=duration:stream=width,height,r_frame_rate ref.mp4
ffmpeg -i ref.mp4 -vf "fps=2,scale=240:-1" frames/f_%03d.jpg        # 2 frames per second
ffmpeg -start_number 1 -i frames/f_%03d.jpg -vf tile=8x2 sheet_%d.jpg  # contact sheets, read them all
ffmpeg -i ref.mp4 -ac 1 -ar 16000 audio.wav                            # transcribe, or rebuild the script from on-screen text
```
Phone recordings are often truncated ("partial file"); the frames up to the cut are still fine.

## 2. Write the breakdown (MONTAGE-BREAKDOWN.md)
One line each:
- **Script beats** and the time of each beat; where the hook, the turn, the offer and the CTA sit.
- **World:** background, light, depth (one long world with a camera journey, or separate scenes?).
- **Type:** reveal style, font weight, where text sits, the accent colour, keyword pills, strikes.
- **Imagery:** what each prop or image stands for (the metaphor), how many copies, depth of field.
- **Camera and cuts:** moves, whips, match cuts, any screen-in-screen callback.
- **Sound:** music, SFX, silence.
- **Weak points:** a hook without an interrupt, text outside the safe zones, missing SFX, linear camera, a copied colour.

## 3. Originality gate (before writing anything)
- Never reuse the reference's **wording, premise, metaphors or beat order**. Rewording lines is not enough: change the premise and the payoff.
- Keep the craft (camera journey, focus reveal, prop metaphors, DOF), and swap every metaphor for a new one.
- Use the user's own palette or one picked for the topic, not the reference's accent.
- Run an independent script critic that knows the reference's script and flags overlap.

## 4. Beat it
- A real pattern interrupt plus self-recognition in the first 3 s; an open loop that pays off in the last 25%.
- Sound design on every cut and prop (whoosh, pop, hit), silence before the payoff.
- Camera moves from `camera-lens-library.md`, never the same move twice in a row.
- Everything inside the platform safe zones.

## 5. Storyboard page
Publish the board as a page: one live 9:16 frame per scene that loops the camera move with words and images landing on their beat, safe zones hatched, **3 options per scene**, a note box per scene plus a general one, and a "send comments" button that copies all choices and notes in one block.
