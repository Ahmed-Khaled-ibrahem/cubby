# Cubby: 3x3 cube solver and teacher

**Goal:** scan or enter a real 3x3, get a solution played on a beautiful 3D cube, and learn to solve it yourself.
**Fixed:** Android + iOS, fully offline, Arabic + English, light + dark, Cubit, 3x3 only, no tests.


## Screens
- **Home:** live 3D cube, with Solve, Learn, Free play and Settings.
- **Solve:** scan or paint the cube → fix colors → play the solution (next, back, auto-play, speed).
- **Learn:** beginner layer-by-layer in 7 stages: cross, first corners, middle edges, yellow cross, place edges, place corners, twist corners.
- **Each lesson:** short text, 3D demo, then you do it on the 3D cube. Progress is saved.
- **Free play:** scramble, turn, undo, reset. **Settings:** language, theme, cube look, turn speed, haptics.

## Main choices
- **3D:** `flutter_scene` for real lighting, shadows and rounded glossy cubies. Drag a face to turn it, drag outside to orbit. Risk: it is pre-1.0 and needs Flutter GPU switched on, so we prove it on your phones first. Fallback: our own `CustomPainter` cube, simpler looking.
- **Fast solution:** `cuber`, a pure Dart Kociemba solver (25 moves at most). Version 1.0.0 is only days old, so we wrap it in our own class to keep it replaceable.
- **Teaching solution:** our own layer-by-layer solver, so "teach me on my cube" can explain every step. Longer, but understandable.
- **Camera:** guided scan of 6 faces with a 3x3 grid. Colors are matched against the cube's own 6 centers, which copes with different lighting. No AI model at first; add one only if real scans prove unreliable. Manual correction is always available.
- **Arabic:** full RTL layout, but the cube and move letters (R U R' U') stay left-to-right, each with a plain Arabic explanation.

## Code structure
- `lib/core` (theme, l10n, storage), `lib/cube` (model, moves, solvers; no UI), `lib/cube_3d` (rendering, gestures), `lib/features/<name>` (cubit + screens).
- One `CubeCubit` type owns state and the move queue; the 3D view only draws it. Settings and progress persist with `hydrated_bloc`.

## Build order (you try each one on your phone)
1. **3D prototype:** cube turns smoothly by finger. `flutter_scene` works well on the phone, so we keep it. **Done.**
2. **App shell:** languages, themes, navigation, settings; the template counter and its test are removed. **Done.**
3. **Solver:** paint the cube, reject impossible cubes with a clear reason, play the solution. **Built, waiting for your phone test.**
4. **Camera scan**, feeding the same correction screen. **Built, waiting for your phone test.**
5. **Lessons**, "teach me on my cube", and the voice button. **Built, waiting for your phone test.**
6. **Polish:** haptics, sounds, solved celebration, app icon, Arabic camera permission text on iOS. **Built, waiting for your phone test.**

## Decisions
- **Phones:** about the past five years: Android 10 and later, iOS 15 and later.
- **Cube look:** glossy, matte or cartoon, chosen in settings. Glossy is the default.
- **Two views while solving:** 3D, or flat with one side at a time, arrows between sides and a dimmed map of all six.
- **Half turns** (like R2) play as two quarter turns with a pause between, counted by a large 1×, 2× behind the cube.
- **Automatic photos:** the scan takes the photo itself once the right side fills the grid and is held still. The camera button stays as a backup.
- **"Teach me on my cube"** is in version 1.
- **Arabic:** Modern Standard.
- **Voice guidance:** optional, in both languages. A button on each step reads it aloud, using the phone's own offline voices. Built with the lessons.
