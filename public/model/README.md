# Bring your own character

This fork ships **without a bundled character** on purpose: the character
artwork in the upstream repository is licensed CC BY-NC-ND 4.0
(non-commercial, no derivatives), so it cannot be redistributed here.

To use this app, drop your own Live2D model into this folder:

- `rig.json` — the rig manifest for your character
  (see `src/types/live2d.ts` → `RigManifest` for the format;
  `canvasWidth` / `canvasHeight` are usually `864` / `1152`)
- `parts/*.png` — one transparent PNG per layer, each cropped to its
  own bounding box, named by layer id (e.g. `back_hair.png`,
  `eye_L_iris.png`, `mouth_closed.png`)

The renderer reads `neckPivot`, `headPivot`, `eyeLCenter`, `eyeRCenter`
and `mouthCenter` from your `rig.json`, so set those to your own
character's measurements — nothing is hardcoded to the original character.

Your model files are **your own artwork**. This repository does not claim
any rights over them, and they are not covered by this project's AGPL-3.0
code license. If you fork this project, keep your model in a separate
private folder or a separate release if you do not want to share it.
