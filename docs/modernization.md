# Modernization notes

## 0.3.0 — standalone Material migration

Flutter 3.50 deprecates the bundled Material import. With explicit approval,
WidgetNest now uses the official `material_ui` package and requires Flutter 3.47
with Dart 3.13 or newer. The context theme getters return `material_ui`'s
`ThemeData`, `ColorScheme`, and `TextTheme`; this is a breaking change for apps
that use the old bundled Material types. Update imports, add `material_ui` as a
direct dependency in the consuming app, and use its `MaterialApp` and `Theme`.

Core widget wrappers import `flutter/widgets.dart` and do not depend on Material
widgets. The example and theme tests use the new Material package. CI checks
Flutter 3.47.0 and stable without suppressing deprecation diagnostics.

See Flutter's [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).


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

The 0.2 changes originally retained Flutter 3.35 / Dart 3.9 compatibility.
Version 0.3 supersedes that minimum as described above. Both manifests still
disable pub.dev publication (`publish_to: none`). Bru keeps its independent copy.
