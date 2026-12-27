![Cubby: solve it, learn it. Three phones show the solution, coloring and lesson screens](docs/images/readme/banner-en.jpg)

# Cubby

**A Flutter app that scans a real 3x3 cube with the camera, solves it on an interactive 3D cube, and teaches you to solve it yourself.** It runs on Android and iPhone, fully offline, in English and Arabic.

`Flutter` `Dart` `Bloc / Cubit` `3D with Flutter GPU` `Camera` `Kotlin` `Swift` `RTL`

[Website](https://ahmed-khaled-ibrahem.github.io/cubby/marketing-en.html) · [الموقع بالعربية](https://ahmed-khaled-ibrahem.github.io/cubby/marketing-ar.html)

## Screenshots

<p align="center">
  <img src="docs/images/readme/solve-en.jpg" width="32%" alt="Following a solution on the 3D cube">
  <img src="docs/images/readme/colors-en.jpg" width="32%" alt="Coloring the cube by hand">
  <img src="docs/images/readme/learn-en.jpg" width="32%" alt="The list of 8 lessons">
  <img src="docs/images/readme/lesson-en.jpg" width="32%" alt="Reading a lesson">
  <img src="docs/images/readme/play-en.jpg" width="32%" alt="Free play with the 3D cube">
  <img src="docs/images/readme/home-en.jpg" width="32%" alt="The home screen">
</p>

## Features

- **Scan:** hold up each side and the app takes the picture by itself. Colors can also be entered or corrected by hand.
- **Solve:** a short solution, usually about 20 moves, played one move at a time in 3D or in a flat view.
- **Learn:** 8 lessons to read, watch and practice, with hints that adapt when you go your own way.
- **Learn on your own cube:** solves the cube in your hands like a beginner would, and explains every step.
- **Read aloud:** steps are spoken in English or Arabic by the phone's own offline voices.
- **Free play:** turn layers with a finger, scramble, undo, and get confetti for a solve.
- **Made to fit:** light and dark themes, three cube styles, full right-to-left layout, and sound and vibration settings.
- **Private:** no internet, accounts, ads or tracking. Camera pictures are never saved.

## Arabic and dark theme

Arabic is a full version of the app, not only translated text: the layout is mirrored, the lessons are written in Arabic, and steps are read aloud in Arabic. Both languages work in both themes.

![Cubby in Arabic, with the dark theme](docs/images/readme/banner-ar.jpg)

<p align="center">
  <img src="docs/images/readme/solve-ar.jpg" width="32%" alt="Following a solution on the 3D cube, in Arabic and dark theme">
  <img src="docs/images/readme/colors-ar.jpg" width="32%" alt="Coloring the cube by hand, in Arabic and dark theme">
  <img src="docs/images/readme/learn-ar.jpg" width="32%" alt="The list of 8 lessons, in Arabic and dark theme">
  <img src="docs/images/readme/lesson-ar.jpg" width="32%" alt="Reading a lesson, in Arabic and dark theme">
  <img src="docs/images/readme/play-ar.jpg" width="32%" alt="Free play with the 3D cube, in Arabic and dark theme">
  <img src="docs/images/readme/home-ar.jpg" width="32%" alt="The home screen, in Arabic and dark theme">
</p>

## Interesting problems

**Reading colors in any light.** Fixed color values fail under warm or dim light. The scan compares all 54 stickers with each other in the Lab color space and gives each color to exactly nine of them, which settles close calls such as red and orange. No AI model is needed.

**Forgiving the user.** People turn the cube between photos. If the sides don't form a possible cube, the app looks for the rotations that do. If a cube still can't be solved, it says why, for example that a corner is twisted.

**Two solvers with different goals.** The fast one uses Kociemba's two-phase algorithm in a background isolate. The teaching one is written from scratch: it solves in seven stages, and every step carries its reason. It takes about 145 turns on average, but a person can follow it. I checked it on 4,000 random cubes.

**A 3D cube that can't drift.** Turning layers over and over adds up rounding errors. Here the pieces return to fixed places after every turn and are recolored from the game state, so the picture always matches the logic. Frames are only drawn when something changes, to save battery.

**Small native parts.** Speech and sound effects use short Kotlin and Swift classes over method channels, instead of extra packages.

## Architecture

```mermaid
flowchart LR
  Camera --> Scan[Color matching] --> Cube
  Paint[Color by hand] --> Cube[Cube model]
  Cube --> Fast[Fast solver] --> Player[Step player]
  Cube --> Beginner[Teaching solver] --> Player
  Player --> Cubit[CubeCubit: state and queued turns]
  Cubit --> View3D[3D view]
  Cubit --> Flat[Flat view]
```

The cube's logic has no UI code. One `CubeCubit` owns the cube and its queue of turns, and the 3D and flat views only draw it.

```
lib/
  cube/       cube model, solvers and color matching
  cube_3d/    3D scene, gestures and turn animations
  cube_flat/  the same cube, drawn flat
  features/   screens and their cubits
  core/       theme, speech and sounds
  l10n/       English and Arabic texts
```

| Purpose | Package |
| --- | --- |
| State, saved settings and progress | `flutter_bloc`, `hydrated_bloc` |
| 3D rendering | `flutter_scene` |
| Fast solver | `cuber` |
| Camera frames | `camera` |

## Run it

Needs Flutter 3.50 or later, and a phone with Android 10+ or iOS 15+.

```bash
flutter pub get
flutter run
```

Store texts and release steps are in the [publishing checklist](store/README.md).
