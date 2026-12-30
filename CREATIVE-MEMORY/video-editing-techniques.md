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
[Flat Pack FX, 26 June 2023](https://www.youtube.com/watch?v=2QP88oSvMcs). Studied on 2026-12-30 from the full video supplied by Thabet: frames every 5 s plus close-ups of the settings. **Picture only: the spoken explanation was not heard.** Values are the creator's, for that footage (25 fps, 1080p comp). Use them as a starting point, then adjust by eye.

### A. Car bonnet, 5:32 (priority): sand becomes a car
Layers, top to bottom: Null > Sand > Adjustment layer > Car.
1. Overlap the clips by about 1 s: sand on top, car below.
2. Parent the sand to a null placed on a smooth area. Animate the null: Scale 100 > **212 %** with Position, over about 2.7 s, pushing into the sand.
3. Car: Scale **232.9 %** and Position -312, -174 so that only bonnet fills the frame > back to 100 % and 960, 540, over about 3 s.
4. Pen-tool mask on the sand along a natural shadow curve. Mask Feather about **796 px**. Three Mask Path keyframes in about 1 s: sand covers the frame > curve crosses the middle > sand has left the frame.
5. Ease the movement keyframes so that both moves are fast at the join.
6. Colour: adjustment layer BETWEEN sand and car, so it only changes the car. Lumetri: Temperature **114**, Tint **-22**, Exposure **-0.5**, Contrast **150**, keyframed to 0 in about 13 frames.

**Local versions:** white dress fabric > white car bonnet; wheat field > gold velvet gandoura; henna > dark coffee.

### B. Spinning sky, 0:26: two cities share one sky
1. City A: mask along the horizon and animate Mask Path to follow it, removing its sky.
2. Put a separate sky clip underneath.
3. Parent city A and the sky to a null. Animate Position (tilt up), Scale (in, then out) and Rotation 0 > **180 degrees**.
4. City B: remove its sky with **Roto Brush** (paint the sky, then invert), Freeze, refine Feather and Shift Edge. Place it over the same sky and parent it to the null at the END of the move, so that it lands upright.
5. Keyframes to Bezier. Speed graph: one smooth peak in the middle.
6. Adjustment layer on top with **CC Force Motion Blur**: 8 samples, Shutter Angle **180**.

**Film:** drone or wide shots with a clear skyline, plus one wide clean sky shot.
**Local version:** Souk Ahras by day > the wedding hall at night.

### C. Road zoom, 9:22: the road opens and reveals another place
1. Clip A: top-down drone shot with a road straight across the frame. Clip B goes underneath.
2. Duplicate clip A. Mask one copy to the part below the road's centre line and invert the mask on the other. Animate Mask Path if the road moves.
3. Slide the lower half down and the upper half up with Position, so the road splits and shows clip B. Keep a full copy of clip A below for the time before the split.
4. Parent everything to a null: Scale up to a little over 200 % and rotate **180 degrees**, eased, during the split.
5. Clip B: **Motion Tile**, Output Width **360**, Output Height **290**, **Mirror Edges on**, to hide empty corners while it turns.
6. Adjustment layer with **CC Force Motion Blur**: 8 samples, Shutter Angle **120**.

**Local version:** drone over the road at dusk > drone over the lit wedding venue.

### What all three share
- One null drives the whole move.
- Choose a natural edge for the mask: shadow, horizon or road.
- Both clips move together through the join; speed peaks at the join.
- Match colour, or use one shared element such as the sky.
- Add motion blur last. Hide empty corners with extra scale or Motion Tile.
