# Architecture

`package:widget_nest/widget_nest.dart` is the supported public import. The files
under `lib/src/` are implementation details and may be reorganised. Use Dart's
`show` or `hide` on the public import when selecting individual extension names.

| File | Responsibility |
| --- | --- |
| `widget_layout.dart` | Row, expanded, conditional padding and sized-box wrappers |
| `widget_container.dart` | Container parameter forwarding |
| `widget_scroll.dart` | Configurable single-child scroll-view wrapper |
| `widget_list.dart` | Row, column, and wrap composition for widget lists |
| `context.dart` | Official material_ui theme and aspect-specific media lookups |
| `widget_alignment.dart` | Alignment, centering, and flexible sizing |
| `widget_boundary.dart` | Safe-area and rounded clipping wrappers |
| `string.dart` | Initial ASCII capitalization |

This extraction copies Bru's `lib/core/extensions/extensions.dart` behavior and
the `theme` getter from its localization helper. It deliberately excludes the
app-specific `localizations` getter. The original extension names are retained,
including `ContextExtension`, but localization remains owned by Bru.

The functions create ordinary Flutter widgets; there is no rendering engine,
state manager, generated code, or initialization step. Core wrappers use only
Flutter widgets; context theme helpers use the official material_ui dependency.
Version 0.2 adds backward-compatible wrapper options; version 0.3 intentionally
migrates theme return types to material_ui while preserving wrapper defaults. Tests exercise identity,
layout, widget configuration, inherited theme lookup, scrolling, and string
edge cases. Changes here do not automatically update Bru's separate copy.
