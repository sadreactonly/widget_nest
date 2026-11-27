# WidgetNest

**Fluent Flutter layouts, using ordinary Flutter widgets.**

[![Flutter checks](https://github.com/sadreactonly/widget_nest/actions/workflows/ci.yml/badge.svg)](https://github.com/sadreactonly/widget_nest/actions/workflows/ci.yml)
[![MIT license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

```dart
const Text('Hello, WidgetNest')
    .wrapWithPadding(const EdgeInsets.all(16))
    .wrapWithContainer(color: Colors.amber)
    .wrapWithClipRRect(borderRadius: BorderRadius.circular(12));
```

WidgetNest is a Flutter extension library of small widget, list, context, and string
extensions. It started as an extraction from Bru and is maintained separately.
No app initialization, generated code, services, or assets are required.
The core wrappers use Flutter widgets; theme helpers use Flutter’s official
`material_ui` package. Existing Bru imports and behavior remain untouched.

## Installation

Requires **Flutter 3.47+ and Dart 3.13+ (below Dart 4)**. The package is hosted on
GitHub and is **not published to pub.dev**; `publish_to: none` remains set.

Add a Git dependency to your app:

```yaml
dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.11.0
  widget_nest:
    git:
      url: https://github.com/sadreactonly/widget_nest.git
      ref: main
```

Pin `ref` to a tested commit SHA for reproducible integrations. Alternatively,
clone the repository beside your app and use `path: ../widget_nest` instead of
`git`. Run `flutter pub get`, then import:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:widget_nest/widget_nest.dart';
```

## API at a glance

| Receiver | Method / getter | Purpose |
| --- | --- | --- |
| `Widget` | `wrapWithPadding(padding, key: ..., condition: ...)` | Conditional padding |
| `Widget` | `wrapWithSizedBox(width: ..., height: ..., key: ..., condition: ...)` | Conditional size constraints |
| `Widget` | `wrapWithExpanded(flex: ...)` | Fill allocated flex space |
| `Widget` | `wrapWithFlexible(flex: ..., fit: ...)` | Flexible sizing; loose by default |
| `Widget` | `wrapWithRow(...)` | Single-child row |
| `Widget` | `wrapWithContainer(..., clipBehavior: ...)` | Styling and constraints |
| `Widget` | `wrapWithSingleChildScrollView(...)` | Configurable scrolling, keyboard dismissal, and restoration |
| `Widget` | `wrapWithAlign(...)`, `wrapWithCenter(...)` | Alignment and optional size factors |
| `Widget` | `wrapWithSafeArea(...)` | Avoid system intrusions |
| `Widget` | `wrapWithClipRRect(...)` | Rounded clipping with directional-radius support |
| `List<Widget>` | `wrapWithColumn(...)`, `wrapWithRow(...)` | Multi-child flex layouts, including `spacing` |
| `List<Widget>` | `toWrapWidget(..., constrainRows: ...)` | Wrapping layout with optional intrinsic row sizing |
| `BuildContext` | `theme`, `colorScheme`, `textTheme` | Inherited Material theme values |
| `BuildContext` | `mediaSize`, `viewInsets`, `textScaler` | Aspect-specific MediaQuery lookups |
| `String` | `capitalize()` | Uppercase an initial ASCII a–z character |

## Layout examples

Calls compose from left to right: the last wrapper is the outermost widget.

```dart
<Widget>[
  const Text('Title'),
  const Text('Body'),
]
    .wrapWithColumn(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
    )
    .wrapWithPadding(const EdgeInsets.all(16))
    .wrapWithSingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
    )
    .wrapWithSafeArea();
```

`wrapWithRow()` works on either a single widget or a list. `wrapWithColumn()` is
still a list extension. For flexible children, apply the flex wrapper last:

```dart
<Widget>[
  const Text('Details')
      .wrapWithPadding(const EdgeInsets.all(8))
      .wrapWithExpanded(),
  const Icon(Icons.check),
].wrapWithRow(spacing: 12);
```

Use `context.mediaSize` for the ambient view size, not a widget's available width.
Use `LayoutBuilder` for parent constraints. `context.textScaler` retains Flutter's
nonlinear accessibility scaling instead of exposing a deprecated scale factor.

## Migrating from the local 0.1 / 0.2 extraction

Version 0.3 requires Flutter 3.47+ and uses `material_ui` for `theme`,
`colorScheme`, and `textTheme`. Update your app's Material imports to
`package:material_ui/material_ui.dart` and declare `material_ui` directly when
importing it. Use the matching `MaterialApp` and `Theme` from that package.
Old `package:flutter/material.dart` theme types are not interchangeable with the
new types. The layout wrappers themselves still use core Flutter widgets.

Bru was not migrated or edited. See the [migration details](docs/modernization.md).

## Compatibility and layout notes

- Wrapper names, return types, default values, and `condition: false` identity
  behavior are preserved. Version 0.3 migrates theme helpers to `material_ui`:
  their Material types are different from the old SDK Material types.
- `toWrapWidget` still wraps direct `Row` children in `IntrinsicWidth` by default.
  Set `constrainRows: false` to opt out. Intrinsic measurement can be expensive;
  avoid it for large layouts or rows containing flex children.
- `Expanded` and `Flexible` must be used under `Row`, `Column`, or `Flex`. Do not
  put a padding/render-object wrapper outside them or give a flex child an
  unbounded main axis in a scroll view.
- Container clipping requires a decoration when clipping is enabled. Flutter's
  own parameter assertions continue to apply, including the mutually exclusive
  container `color` and `decoration` options.
- The scroll wrapper mirrors Flutter's constructor defaults, including inherited
  keyboard-dismiss behavior. For long lists, prefer a lazy `ListView`.
- `capitalize()` is deliberately ASCII-only and is not title-casing. `'hello'`
  becomes `'Hello'`; `' hello'`, `'éclair'`, and emoji-leading text stay unchanged.
- Avoid importing Bru's old extensions and WidgetNest together: matching extension
  methods can become ambiguous. Future app migrations should replace imports.
- Theme getters require the appropriate inherited widgets. Media getters require
  a `MediaQuery`; `SafeArea` follows the same requirement as Flutter's widget.

## Run the example

```sh
git clone https://github.com/sadreactonly/widget_nest.git
cd widget_nest
flutter pub get
flutter test
cd example
flutter create --platforms=web --project-name widget_nest_example .
flutter pub get
flutter run -d chrome
```

The Material example demonstrates conditional padding, clipping, theme shortcuts,
list spacing, and safe-area scrolling. Platform runners are generated locally and
ignored; the example source and manifest are included.

## Development

```sh
flutter pub get
(cd example && flutter pub get)
dart format --output=none --set-exit-if-changed lib test example/lib
flutter analyze --fatal-infos
flutter test
```

CI runs these checks against Flutter 3.47.0 and the current stable channel.
See [architecture](docs/architecture.md), [modernization notes](docs/modernization.md),
[contribution guidance](CONTRIBUTING.md), and the [changelog](CHANGELOG.md).

## License

[MIT](LICENSE). Flutter and its SDK dependencies retain their own licenses.
