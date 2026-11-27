import 'package:flutter/widgets.dart';

/// Alignment wrappers that preserve Flutter's normal constraint behavior.
extension WrapWithAlignmentExtension on Widget {
  /// Aligns this child; factors optionally size the wrapper relative to it.
  Align wrapWithAlign({
    Key? key,
    AlignmentGeometry alignment = Alignment.center,
    double? widthFactor,
    double? heightFactor,
  }) => Align(
    key: key,
    alignment: alignment,
    widthFactor: widthFactor,
    heightFactor: heightFactor,
    child: this,
  );

  /// Centers this child; optional factors size the wrapper relative to it.
  Center wrapWithCenter({
    Key? key,
    double? widthFactor,
    double? heightFactor,
  }) => Center(
    key: key,
    widthFactor: widthFactor,
    heightFactor: heightFactor,
    child: this,
  );
}

/// Flex sizing for children of a Row, Column, or Flex.
extension WrapWithFlexibleExtension on Widget {
  /// Gives this child flexible space; loose fit does not force it to fill it.
  /// Keep this wrapper directly below the flex parent, like [Flexible] itself.
  Flexible wrapWithFlexible({
    Key? key,
    int flex = 1,
    FlexFit fit = FlexFit.loose,
  }) => Flexible(key: key, flex: flex, fit: fit, child: this);
}
