# Video Editor training guide: transitions, speed ramps, match cuts and 3D

Written 2026-12-30. The Video Editor reads this before every edit plan that uses effects.
Items marked **[craft]** are general editing practice, not taken from a cited source: test them on one shot first.

## 1. Who to study

| Creator | Study this | Basis |
|---|---|---|
| Sam Kolder | Fast travel edits, transitions built from what is really in the shot | [Musicbed](https://musicbed.com/articles/?p=4855), [Motion Array](https://motionarray.com/learn/premiere-pro/sam-kolder-transition-premiere-pro/) |
| Rory Kramer | Hiding a cut inside the camera's own motion blur | [Premiere Bro](https://premierebro.squarespace.com/premiere-in-post/kyler-holland-amazing-rory-kramer-effect-in-premiere-pro-free-sound) |
| Zach King | Illusions: careful staging first, precise editing second | [Wikipedia](https://en.wikipedia.org/wiki/Zach_King) |
| Karen X. Cheng | Testing the transition on location, eased speed ramps | [Adobe](https://www.adobe.com/learn/after-effects/web/the-unlock-karen-x-cheng-on-going-viral-and-optimizing-for-fun) |
| Andrew Kramer (Video Copilot) | 3D objects tracked into real footage | [3D Truck Composite](https://www.videocopilot.net/tutorials/3d_truck_compositing) |
| Peter McKinnon, Alen Palander | Technique and workflow tutorials | [Vagon list](https://vagon.io/blog/instagram-accounts-for-video-producers) |
| @vfx.guru | Before/after VFX breakdowns (2022 list: check it is still active) | [Vagon list](https://vagon.io/blog/best-video-effects-IG-accounts-to-follow) |

There is no objective ranking of the "best editors in the world". Learn the technique; never copy a creator's video, footage or music.

## 2. Speed ramp
**Shoot:** high frame rate for the slow part. In a 25 fps timeline, 100 fps plays cleanly at 25 % and 50 fps at 50 %. Going slower makes the software invent frames.

**After Effects**
1. Right-click the layer > Time > Enable Time Remapping.
2. Add keyframes where the speed should change, and move them closer together to speed up.
3. Select them, press F9 (Easy Ease), open the Graph Editor and shape the curve. Steeper value graph = faster playback ([Adobe](https://helpx.adobe.com/after-effects/using/time-stretching-time-remapping.html)).
4. Precompose, then add Pixel Motion Blur. 180 degrees is the usual film look ([Adobe](https://www.adobe.com/learn/after-effects/web/aftereffects-pixel-motion-blur-cc)).

**[craft]** Put the fastest moment on the cut and the slow landing on the beat. Ramp out of clip A and into clip B at a similar speed and in the same direction.

## 3. Match cut
1. Before filming, choose ONE anchor shared by both shots: shape, gesture, colour or direction.
2. Note the subject's position, size, direction and moment of action, and film extra at both ends ([CapCut guide](https://www.capcut.com/create/match-cuts-seamless-scene-transitions)).
3. In the edit, put clip B over clip A at about 50 % opacity and adjust Scale and Position until the anchors line up. Return to 100 % and remove the overlap ([Adobe](https://www.adobe.com/creativecloud/video/discover/match-cut.html)).
4. Use a straight cut. Keep scaling small to protect quality.

**Ideas for THABETVISUALS:** round henna bowl > round zorna bell > car headlight; gold thread > gold belt; hand closing on henna > hand closing on a ring; coffee cup from above > drone shot of a roundabout.

## 4. Whip / motion-blur transition
1. End clip A with a fast camera move. Start clip B with a move in the SAME direction ([Motley Fool guide](https://www.fool.com/the-blueprint/seamless-transitions/)).
2. Cut in the middle of the blur on both clips.
3. **[craft]** Add a short whoosh that peaks on the cut.

## 5. Object / mask transition
**[craft]** Film something crossing the whole frame (a dress, door, person, car). In After Effects, mask along its trailing edge frame by frame, or start with Roto Brush, and reveal clip B behind it. Feather slightly and match the motion blur.

## 6. 3D
**Object or text in real footage:** Effect > Perspective > 3D Camera Tracker. Use footage with fixed, detailed objects. Delete bad track points, pick points on a flat surface, then create a text or null and camera ([Adobe](https://helpx.adobe.com/after-effects/using/tracking-3d-camera-movement.html)). Add a contact shadow and match grain and blur. Element 3D is a paid plugin; do not assume it is installed.

**Photo to 3D (parallax):** separate foreground and background, fill the hole behind the subject, space the layers in Z, then move a One-Node camera slowly ([Adobe](https://www.adobe.com/learn/after-effects/web/animate-picture)).

## 7. Rules
- One hero effect per reel, with simple cuts around it.
- Every effect needs a reason: energy, a link between places, or a reveal.
- Showcase, business and personal-brand reels may use strong effects. Wedding emotion scenes stay clean unless Thabet asks otherwise.
- Say which transitions must be FILMED on the day. Most cannot be rescued in the edit.
- Premiere and After Effects are not connected: give steps, never claim to have applied them.

## 8. Analysing a reference video
Run `tools/analyze_edit.sh VIDEO OUTPUT_FOLDER` on a file supplied by Thabet, then report:

| Timecode | Shot | Transition | How it was probably made | Must be filmed? | How Thabet can do it |
|---|---|---|---|---|---|

The tool detects hard cuts only. Look at the frames for whips, masks and ramps. Mark guesses as guesses.

## 9. Practice plan (one short clip each)
1. Speed ramp on one 100 fps shot
2. Whip transition between two rooms
3. Match cut with two round objects
4. Mask transition with a person crossing the frame
5. Tracked 3D title on a building in Souk Ahras
6. A 15-20 s reel using only the best two

## 10. Reference from Thabet: "3 INCREDIBLE Mask Transitions | After Effects"
[Flat Pack FX, 26 June 2023](https://www.youtube.com/watch?v=2QP88oSvMcs). Thabet linked to 8:31, inside the car bonnet chapter.

Chapters: spinning sky 0:26, car bonnet 5:32, road zoom 9:22.

**Seen so far:** a 13 s screen recording (picture only, sound not analysed) of the finished car bonnet effect (video time about 5:35 onward). The creator's After Effects steps were not in it. Spinning sky and road zoom have not been seen: those two are our own **[craft]** guesses from the chapter names.

### Car bonnet (priority): a texture match, push in > blend > pull out
**What is on screen** (times from the start of the camera move)
| Time | Picture |
|---|---|
| 0.0-1.4 s | Desert at golden hour. The view pushes fast and down into smooth sand until only orange sand fills the frame |
| about 1.4-2.3 s | The sand's soft shadows turn into the soft shading of a white car bonnet. The bonnet starts tinted orange, then goes to its real colour. No visible cut or hard edge |
| about 2.0-4.5 s | The view pulls back, fast then slow: bonnet line, grille, headlight, whole car at sunset |

**Why it works:** both surfaces are smooth, curved and nearly empty; the light and orange colour match; the move does not stop at the join; the join happens at the fastest, softest moment.

**Film:** A = wide shot with a smooth area (sand, wall, fabric, sky). B = object with a smooth curved surface, starting very close, then moving back. Same time of day and light direction. Film 4K or higher: a digital zoom needs the resolution.

**Build [craft: probable method, not confirmed]**
1. A: keyframe Scale and Position to push into the smooth area, about 1.5 s, accelerating.
2. B: start scaled up on its smooth surface, then return to 100 % over about 2.5 s, fast then slow.
3. Overlap A and B by 15-20 frames at the point where both are plain texture. Line up the direction of the shadows.
4. Put a mask on the top clip with a very large feather (200 px or more) and animate it open. Add a short opacity fade if an edge is still visible.
5. Tint the start of B towards A's colour (Lumetri or Tint), then animate the tint to 0 over about 20 frames.
6. Turn on motion blur. Add a low whoosh into the join and a soft hit when B is recognisable.

**Local versions:** white wedding dress fabric > white car bonnet; dune or wheat field > gold velvet gandoura; henna in the bowl > dark coffee.

### Spinning sky
- **Film:** clip A tilts up to the sky; clip B starts on the sky and tilts down. Similar sky and light in both.
- **Build:** join them on the sky, mask the skyline, rotate both around the same centre with eased keyframes and motion blur. Scale up enough to hide the corners.
- **Local version:** Souk Ahras street > drone view.

### Road zoom
- **Film:** clip A looks straight down a road with a clear vanishing point; clip B is the destination, centred.
- **Build:** mask the end of the road, place clip B there, then scale both together from that point with an accelerating ease and motion blur until B fills the frame. Use high-resolution footage.
- **Local version:** empty road at dusk > cortege arriving.
