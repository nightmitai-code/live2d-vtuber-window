# Live2D VTuber Window

A tiny desktop companion window for your own Live2D character: open it,
and your character floats on your desktop, following your face through the
webcam — no streaming software, no OBS, no setup ceremony.

**New in this fork** (on top of LangCore Live2D Studio):

- **VTuber mode** — open `?vtuber=1` and the whole Studio UI disappears.
  Only the character canvas remains, on a transparent background, with the
  webcam face tracking auto-starting. Perfect as a floating desktop widget
  or an OBS browser source. See [docs/VTUBER_MODE.md](docs/VTUBER_MODE.md).
- **Sad expression preset** — a proper "distressed / sad" preset
  (brows raised inward, eyes open, mouth corners down).
- **Face-tracking smile fix** — squinting no longer counts as smiling, so
  a sad face no longer closes the eyes into a happy crescent. A frown
  actively cancels the smile score. See
  [docs/EXPRESSION_FIX.md](docs/EXPRESSION_FIX.md).
- **Neck-pivot fix** — the renderer used to hardcode the original
  character's neck position (`412px`); it now reads `neckPivot` from your
  own `rig.json`, so custom characters no longer stretch at the neck.
- **No bundled character** — this fork ships with an empty model slot.
  Drop in your own character (see
  [public/model/README.md](public/model/README.md)). No CC BY-NC-ND
  artwork is redistributed here.

## Based on

This project is a fork of
[LangCore Live2D Studio](https://github.com/Misakago/langcore-live2d-studio)
by Misakago, a zero-SDK WebGL2 Live2D studio with a custom renderer,
Physics3-style motion, and local MediaPipe face tracking (ARKit 52
blendshapes, all on-device — your camera feed never leaves your machine).

## Quick start

```bash
npm install
npm run dev
```

Open http://localhost:5173 — that is the full Studio.

For the floating window, double-click `start-vtuber-window.bat` (Windows)
or open:

```
http://localhost:5173/?vtuber=1
```

Add `&expr=happy` for a happy opening expression, e.g.
`?vtuber=1&expr=happy`. Available presets: `default`, `happy`, `focused`,
`amused`, `sleepy`, `shy`, `surprised`, `smug`, `sad`.

To share it with a friend, deploy it — see
[docs/DEPLOY.md](docs/DEPLOY.md) (Cloudflare Workers, free tier).

## Bring your own character

Put your `rig.json` + `parts/*.png` layers into `public/model/`
(see [public/model/README.md](public/model/README.md)), then restart the
dev server. One character at a time — swap the folder to swap characters.

## License

- **Source code: GNU AGPL-3.0** (see [LICENSE](LICENSE)). If you run a
  modified version as a hosted service, AGPL-3.0 requires you to make the
  corresponding source available to its users.
- **No character artwork is included in this fork.** Artwork you add
  yourself stays yours and is not covered by the code license. If you
  re-add the upstream project's character assets, their separate
  CC BY-NC-ND 4.0 terms apply (see [ASSETS_LICENSE.md](ASSETS_LICENSE.md)):
  non-commercial use only, no derivatives, attribution required.
- **MediaPipe** files under `public/mediapipe/` are Apache-2.0 (Google).
- LangCore / 语核 names and logos belong to their owners; this fork does
  not use them as its brand.
