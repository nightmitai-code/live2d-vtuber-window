# VTuber mode (`?vtuber=1`)

A minimal, UI-free view of the same Live2D stage, made for floating on
your desktop or for use as an OBS browser source.

## How to open it

```
http://localhost:5173/?vtuber=1
```

or, after deploying (see [DEPLOY.md](DEPLOY.md)):

```
https://<your-worker>.workers.dev/?vtuber=1
```

## What changes in this mode

| | Studio (default) | VTuber mode (`?vtuber=1`) |
|---|---|---|
| Top toolbar / expression dock / inspector | shown | hidden |
| Bottom zoom / FPS pill | shown | hidden |
| Toasts | shown | hidden |
| Background | studio grid | transparent (no checkerboard) |
| Camera face tracking | click to start | auto-starts once the model loads |
| Mouse look-at | on | on (fallback if camera is denied) |

Optional query parameters:

- `&expr=<preset>` — opening expression. Presets: `default`, `happy`,
  `focused`, `amused`, `sleepy`, `shy`, `surprised`, `smug`, `sad`.
  Unknown values fall back to `default`.
  Example: `?vtuber=1&expr=happy`

## How it is implemented

In `src/App.tsx`:

- `getIsVtuberMode()` reads `?vtuber=1` from the URL.
- When it is on, the initial `renderOptions` use `backgroundStyle:
  'transparent'` and the checkerboard stage class is skipped.
- `TopToolbar`, `TrackingDock`, `MobileStudioChrome`, the bottom HUD pill
  and toasts are not rendered.
- The `<video>` element that face tracking needs normally lives inside
  `TrackingDock`, so VTuber mode renders a hidden copy of it (plus the
  landmark overlay canvas) inside the stage — otherwise tracking would
  have no video source.
- A one-shot effect runs after the rig loads: it applies `?expr=` if
  given, then calls `startWebcam()`. The first visit asks for camera
  permission; if the user denies it, the app falls back to cursor
  (mouse look-at) mode and the character still moves.
- The page `<body>` background is set to `transparent` in this mode, so a
  transparent desktop window (e.g. a future Tauri build) can show through.
  A plain Chrome window is not transparent by itself, so there the
  background renders white — that is a browser limitation, not a bug.

## Windows one-click launcher

`start-vtuber-window.bat` (repository root) starts `npm run dev` in the
background if port 5173 is not already serving, waits for it, then opens
Chrome in app mode:

```
chrome --app="http://localhost:5173/?vtuber=1" --window-size=480,720
```

Keep the window on top with PowerToys (`Win + Ctrl + T`).

## As an OBS browser source

Add a Browser Source with the deployed `?vtuber=1` URL, size e.g.
480×720, and tick "Allow transparency". No green screen needed — the
canvas already has an alpha channel.
