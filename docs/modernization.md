# Modernization notes

## 0.2.0

This update keeps the original wrapper API compatible while exposing useful
Flutter options that the older app helpers did not forward.

- `Row` and `Column` accept `spacing`; lists can now become rows directly.
- Conditional padding and sizing accept keys. A false condition still returns the
  identical child and does not apply that key.
- Container forwards `clipBehavior`, with the original `Clip.none` default.
- The scroll helper forwards direction, reverse, padding, primary, drag behavior,
  clipping, hit testing, restoration, and keyboard dismissal alongside the
  existing controller and physics parameters.
- `toWrapWidget(constrainRows: false)` avoids automatic `IntrinsicWidth` wrapping.
  The default remains true for compatibility with existing layouts.
- New wrappers cover alignment, centering, flexible sizing, safe area, and rounded
  clipping. They follow Flutter's constructor defaults and layout requirements.
- Context shortcuts use `Theme.of` and aspect-specific `MediaQuery` accessors.
  `TextScaler` preserves nonlinear scaling; no deprecated `textScaleFactor` helper
  was introduced. Capitalization remains unchanged rather than silently adopting
  different Unicode behavior.

## API references

The installed SDK constructors and official Flutter references were checked:

- [Row](https://api.flutter.dev/flutter/widgets/Row/Row.html)
- [Column](https://api.flutter.dev/flutter/widgets/Column/Column.html)
- [SingleChildScrollView](https://api.flutter.dev/flutter/widgets/SingleChildScrollView/SingleChildScrollView.html)
- [MediaQuery](https://api.flutter.dev/flutter/widgets/MediaQuery-class.html)
- [SafeArea](https://api.flutter.dev/flutter/widgets/SafeArea-class.html)

The minimum SDK remains Flutter 3.35 / Dart 3.9 and CI checks both that minimum
and stable. There are no external runtime dependencies to upgrade. Both manifests
remain private to pub.dev (`publish_to: none`). Bru keeps its independent copy.
