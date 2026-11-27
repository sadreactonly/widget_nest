import 'package:flutter/material.dart';

extension WrapWithRowExtension on Widget {
  /// Wraps this widget with row and returns that [Row] widget
  ///
  /// Usage:
  /// ```
  ///   myWidget.wrapWithRow();
  /// ```
  ///
  /// Defaults:
  /// * mainAxisAlignment = MainAxisAlignment.start
  /// * mainAxisSize = MainAxisSize.max
  /// * crossAxisAlignment = CrossAxisAlignment.center
  /// * verticalDirection = VerticalDirection.down
  Row wrapWithRow({
    Key? key,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    MainAxisSize mainAxisSize = MainAxisSize.max,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
    TextDirection? textDirection,
    VerticalDirection verticalDirection = VerticalDirection.down,
    TextBaseline? textBaseline,
    double spacing = 0.0,
  }) => Row(
    key: key,
    mainAxisAlignment: mainAxisAlignment,
    mainAxisSize: mainAxisSize,
    crossAxisAlignment: crossAxisAlignment,
    textDirection: textDirection,
    verticalDirection: verticalDirection,
    textBaseline: textBaseline,
    spacing: spacing,
    children: [this],
  );
}

extension WrapWithExpandedExtension on Widget {
  /// Wraps this widget with [Expanded] and returns that [Expanded] widget
  ///
  /// Usage:
  /// ```
  ///   myWidget.wrapWithExpanded();
  /// ```
  ///
  /// Defaults:
  /// * flex = 1
  Expanded wrapWithExpanded({Key? key, int flex = 1}) =>
      Expanded(key: key, flex: flex, child: this);
}

extension WrapWithPaddingExtension on Widget {
  /// Optionally wraps widget with padding.
  ///
  /// * `condition` defaults to `true` (wrapped with padding).
  ///
  ///if `condition` is `false` => caller widget is returned unaltered.
  Widget wrapWithPadding(
    EdgeInsetsGeometry padding, {
    Key? key,
    bool condition = true,
  }) => condition ? Padding(key: key, padding: padding, child: this) : this;
}

extension WrapWithSizedBoxExtension on Widget {
  /// Optionally wraps widget with a SizedBox.
  ///
  /// * `condition` defaults to `true` (wrapped with a SizedBox).
  ///
  ///if `condition` is `false` => caller widget is returned unaltered.
  Widget wrapWithSizedBox({
    Key? key,
    double? width,
    double? height,
    bool condition = true,
  }) => condition
      ? SizedBox(key: key, height: height, width: width, child: this)
      : this;
}
