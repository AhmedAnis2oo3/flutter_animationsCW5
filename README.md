# CW#5 — Flutter Animations: Implicit & Explicit

> **Course:** Mobile Application Development  
> **Submission:** Classwork #5  
> **Group Number:** [group 6]  
> **Members:** [Ahmed Anis] · [AMAN] · [TAHA] . [Ghulam Mustufa] . [Hasnanin Babar]

---

## Overview

A single-page Flutter app demonstrating both **explicit** and **implicit** animations side-by-side. Each section is clearly labelled, interactive, and includes an inline code note explaining the key widget used.

---

## What's Inside

```
lib/
├── main.dart                     # App entry point & theme
├── home_page.dart                # Single scrollable page (hosts both widgets)
├── explicit_animation_widget.dart  # AnimationController + FadeTransition
└── implicit_animation_widget.dart  # AnimatedContainer
```

---

## Animations

### 01 · Explicit Animation — `AnimationController` + `FadeTransition`

| Detail | Value |
|--------|-------|
| Widget | `FadeTransition` + `ScaleTransition` |
| Controller | `AnimationController(duration: 1200 ms)` |
| Curve | `Curves.easeIn` (fade), `Curves.easeOutBack` (scale) |
| Trigger | Manual — **Play** / **Replay** buttons |

**How it works:**  
An `AnimationController` is created with `SingleTickerProviderStateMixin`. Two `CurvedAnimation` objects derive from it — one for opacity (0 → 1) and one for scale (0.8 → 1.0). These drive a `FadeTransition` and `ScaleTransition` wrapped around a logo mark. The user presses **Play** to call `_controller.forward()` and **Replay** to reverse then re-forward.

```dart
_controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
_fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
_scaleAnimation = Tween<double>(begin: 0.8, end: 1.0)
    .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
```

---

### 02 · Implicit Animation — `AnimatedContainer`

| Detail | Value |
|--------|-------|
| Widget | `AnimatedContainer` |
| Duration | `600 ms` |
| Curve | `Curves.easeInOutCubic` |
| Trigger | Tap on the container |

**How it works:**  
`AnimatedContainer` automatically interpolates between old and new property values whenever `setState` is called. No controller is needed. Tapping the box toggles `_expanded`, which changes `width`, `height`, `borderRadius`, gradient colours, and `boxShadow` — Flutter tweens all of them smoothly.

```dart
AnimatedContainer(
  duration: const Duration(milliseconds: 600),
  curve: Curves.easeInOutCubic,
  width: _expanded ? 220 : 100,
  height: _expanded ? 220 : 100,
  decoration: BoxDecoration(
    gradient: LinearGradient(colors: _currentGradient, ...),
    borderRadius: BorderRadius.circular(_expanded ? 28 : 60),
  ),
)
```

---

## Key Difference: Explicit vs Implicit

| | Explicit | Implicit |
|---|---|---|
| **Control** | Full manual control via `AnimationController` | Flutter handles interpolation automatically |
| **Boilerplate** | Higher — needs `Ticker`, `Controller`, `Animation` | Lower — just change state |
| **Use case** | Complex, sequenced, or repeating animations | Simple property transitions |
| **Example widget** | `FadeTransition`, `ScaleTransition` | `AnimatedContainer`, `AnimatedOpacity` |

---

## Running the App

```bash
flutter pub get
flutter run
```

Requires Flutter ≥ 3.10 and Dart ≥ 3.0.

---

## Screenshots

![alt text](Screenshot_20260615_185508.png) ![alt text](Screenshot_20260615_185818.png) ![alt text](Screenshot_20260615_185839.png) ![alt text](Screenshot_20260615_185857.png)
## References

- [Flutter Animation Docs](https://docs.flutter.dev/ui/animations)
- [AnimationController class](https://api.flutter.dev/flutter/animation/AnimationController-class.html)
- [AnimatedContainer class](https://api.flutter.dev/flutter/widgets/AnimatedContainer-class.html)
- [Implicit Animations codelab](https://docs.flutter.dev/codelabs/implicit-animations)
