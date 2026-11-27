# Changelog

## 0.3.0 — modern Material support

- **Breaking:** require Flutter 3.47 / Dart 3.13 and migrate theme helper types
  from bundled Material to the official material_ui package.
- Use core widgets imports wherever no Material widgets are needed.
- Update the example, tests, migration guide, and minimum/stable CI matrix.
- Keep pub.dev publication disabled and Bru unchanged.

## 0.2.0 — GitHub release preparation

- Added row/column spacing, list-to-row composition, conditional wrapper keys,
  container clipping, and full scroll-view parameter forwarding.
- Added opt-out intrinsic row sizing without changing the existing default.
- Added alignment, center, flexible, safe-area, and rounded-clip helpers.
- Added theme/color/typography and aspect-specific MediaQuery context helpers.
- Expanded tests, documentation, example coverage, and minimum/stable Flutter CI.
- Added MIT licensing; pub.dev publication remains disabled.

## 0.1.0 — local extraction

- Extracted reusable widget, list, string, and theme extensions from Bru.
- Preserved the original wrapper API and behavior, with corrected documentation.
- Added local path-dependency instructions, a Material example, and tests.
- Kept the source app unchanged and disabled pub.dev publication.
