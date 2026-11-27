import 'package:flutter/widgets.dart';

/// Wrappers for system insets and rounded clipping.
extension WrapWithBoundaryExtension on Widget {
  /// Avoids system intrusions using the ambient MediaQuery.
  SafeArea wrapWithSafeArea({
    Key? key,
    bool left = true,
    bool top = true,
    bool right = true,
    bool bottom = true,
    EdgeInsets minimum = EdgeInsets.zero,
    bool maintainBottomViewPadding = false,
  }) => SafeArea(
    key: key,
    left: left,
    top: top,
    right: right,
    bottom: bottom,
    minimum: minimum,
    maintainBottomViewPadding: maintainBottomViewPadding,
    child: this,
  );

  /// Clips to a rounded rectangle. Directional radii respect text direction.
  ClipRRect wrapWithClipRRect({
    Key? key,
    BorderRadiusGeometry borderRadius = BorderRadius.zero,
    CustomClipper<RRect>? clipper,
    Clip clipBehavior = Clip.antiAlias,
  }) => ClipRRect(
    key: key,
    borderRadius: borderRadius,
    clipper: clipper,
    clipBehavior: clipBehavior,
    child: this,
  );
}
