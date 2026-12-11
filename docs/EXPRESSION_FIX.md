# Expression fixes in this fork

## 1. Smiling barely changed the mouth, and a sad face closed the eyes smiling

Two separate causes, both in the upstream code:

**Smile only moves the eyes, not the mouth.** `ParamEyeLSmile` /
`ParamEyeRSmile` only lift the lower lashes a few pixels. The mouth is
driven by two other parameters — `ParamMouthOpenY` (jaw open) and
`ParamMouthForm` (corners up/down). Dragging only the smile slider
therefore leaves the mouth alone. The built-in "Happy" preset does both
(`EyeSmile 0.72` + `MouthOpenY 0.86` + `MouthForm 1.0`), which is why it
looks right while the smile slider alone looks unchanged. This is by
design, not a bug — but it is confusing, so it is documented here.

**Squinting counted as smiling.** In `src/engine/faceTracker.ts` the
smile score was computed as:

```ts
smileScore = mouthSmile * 0.72 + squint * 0.65
```

A sad / strained face squints, the squint pushed the smile score up, and
once the eyes closed the renderer showed the `eye_closed` "happy crescent"
layer. The mouth did frown a little (`mouthForm` went negative), but only
by a few pixels — not enough to outweigh the smiling closed eyes.

### Fix (`src/engine/faceTracker.ts`)

```ts
const frownAvgEarly = ((bs.mouthFrownLeft ?? 0) + (bs.mouthFrownRight ?? 0)) * 0.5;
const smileScoreL = clamp((bs.mouthSmileLeft ?? 0) * 0.9 - frownAvgEarly * 0.8, 0, 1);
const smileScoreR = clamp((bs.mouthSmileRight ?? 0) * 0.9 - frownAvgEarly * 0.8, 0, 1);
```

Smile now only follows the mouth corners; squint no longer adds to it,
and a frown actively cancels it.

## 2. New "Sad" preset (`src/types/live2d.ts`, `EXPRESSION_PRESETS`)

The upstream preset list had no sad / distressed expression, so it could
only come from face tracking (which had the bug above). The new preset:

- `ParamEyeLSmile` / `ParamEyeRSmile`: `0` — the eyes do not smile
- `ParamEyeLOpen` / `ParamEyeROpen`: `0.88` — eyes stay open, so the
  closed-eye crescent layer never triggers
- `ParamMouthForm`: `-0.85` — mouth corners pulled down as far as they go
- `ParamBrowLY` / `ParamBrowRY`: `0.55`, `ParamBrowLAngle` /
  `ParamBrowRAngle`: `0.65` — inner brows raised

Use it from the expression panel, or in VTuber mode with
`?vtuber=1&expr=sad`.

## 3. Neck-pivot fix (`src/engine/webglRenderer.ts`)

The renderer hardcoded the original character's neck position:

```ts
const neckBase0Y = 412; // anatomical collarbone / turtleneck top
```

Any custom character whose neck sits elsewhere got a stretched neck.
It now reads the rig's own value:

```ts
const neckBase0Y = manifest.neckPivot[1] * H;
```

Set `neckPivot` in your own `rig.json` to your character's neck base
(as a fraction of canvas height) and the neck will attach correctly.
