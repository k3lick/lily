# Lily Point-Lines

A single-file WebGL animation of a lily plant, rendered entirely using thousands of tiny points and thin lines against a black background.

Built with native HTML, CSS, JavaScript, and WebGL, without external libraries or a build process.

> Original work by [Kenzamn](https://github.com/Kenzamn/lily) (@art.diaryy._ on Instagram). This fork by [k3lick](https://github.com/k3lick) adds cross-platform launchers so it opens anywhere.

## Preview

![lilies-Lines preview](preview.png)

## Open it anywhere

Live version (works on every platform, just open the link):
https://k3lick.github.io/lily/

### Linux (bash)

```bash
git clone https://github.com/k3lick/lily.git
cd lily
bash run.sh
```

Then open http://localhost:8000/lily.html — or simply open `lily.html` in your browser.

### macOS

```bash
git clone https://github.com/k3lick/lily.git
cd lily
bash run.sh
```

Then open http://localhost:8000/lily.html in Safari or Chrome — or simply open `lily.html` in your browser.

### Windows (PowerShell)

```powershell
git clone https://github.com/k3lick/lily.git
cd lily
powershell -ExecutionPolicy Bypass -File .\run.ps1
```

Then open http://localhost:8000/lily.html — or simply double-click `lily.html`.

### Termux (Android)

```bash
pkg install -y git python
git clone https://github.com/k3lick/lily.git
cd lily
bash install-termux.sh
lily
```

That installs a `lily` command; run `lily` any time and it opens in your phone browser.

### iOS (iPhone / iPad)

No install needed — open the live link in Safari:
https://k3lick.github.io/lily/

Tip: tap Share → Add to Home Screen to keep it like an app. Touch-drag rotates the plant.

## What's in the Scene

- **Three fully bloomed lilies:** six curved petals in two layers, pink and crimson gradients, pale edges, detailed markings.
- **One wilted lily:** drooping petals, faded yellow-pink tones.
- **One flower bud:** ribbed, closed, green and yellow transitions.
- **Leaves, branching stems, connecting lines,** and organic breathing/shimmer animation.

## Controls

| Input | Effect |
| --- | --- |
| Move the mouse | Gently rotates the whole plant |
| Move a finger | Rotates the plant on touch devices |
| `Space` | Pause / resume the animation |

## Project Structure

```text
.
├── index.html          (entry page, opens lily.html)
├── lily.html           (the animation, original file)
├── run.sh              (Linux / macOS / Termux launcher)
├── run.ps1             (Windows PowerShell launcher)
├── install-termux.sh   (installs the `lily` command in Termux)
├── README.md
└── preview.png
```

## Implementation

The entire animation is contained in `lily.html`. JavaScript procedurally generates the geometry of the flowers, petals, leaves, buds, and stems; the geometry is stored as point and line data and rendered through WebGL. The vertex shader adds subtle deformation, organic movement, and shimmer.
