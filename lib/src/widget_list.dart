import 'package:flutter/material.dart';

extension WrapWithColumnExtension on List<Widget> {
  /// Wraps this widget with column and returns that [Column] widget
  ///
  /// Usage:
  /// ```
  ///   [firstWidget, secondWidget].wrapWithColumn();
  /// ```
  ///
  /// Defaults:
  /// * mainAxisAlignment = MainAxisAlignment.start
  /// * mainAxisSize = MainAxisSize.max
  /// * crossAxisAlignment = CrossAxisAlignment.center
  /// * verticalDirection = VerticalDirection.down
  Column wrapWithColumn({
    Key? key,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    MainAxisSize mainAxisSize = MainAxisSize.max,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
    TextDirection? textDirection,
    VerticalDirection verticalDirection = VerticalDirection.down,
    TextBaseline? textBaseline,
    double spacing = 0.0,
  }) => Column(
    key: key,
    mainAxisAlignment: mainAxisAlignment,
    mainAxisSize: mainAxisSize,
    crossAxisAlignment: crossAxisAlignment,
    textDirection: textDirection,
    verticalDirection: verticalDirection,
    textBaseline: textBaseline,
    spacing: spacing,
    children: this,
  );
}

/// Wraps this list in a [Row], mirroring the single-widget row helper.
extension ListWrapWithRowExtension on List<Widget> {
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
    children: this,
  );
}

extension ListToWrapWidgetExtensions on List<Widget> {
  /// Wraps `this` list of widgets to Wrap widget.
  ///
  /// By default direct Row children use IntrinsicWidth for compact runs.
  /// Set [constrainRows] to false to keep the children unchanged and avoid
  /// intrinsic measurement. Flutter's normal Wrap constraints still apply.
  ///
  /// Tip:
  ///
  /// Use instead of [Row] widgets when widgets in `this` list don't fit screen width.
  ///
  /// Wrap widget automatically breaks row in multiple rows so each widget from `this` list
  /// is visible on the screen.
  ///
  /// Usage:
  /// ```
  ///   [widget1, widget2, ..., widgetN].toWrapWidget();
  /// ```
  Wrap toWrapWidget({
    Key? key,
    Axis direction = Axis.horizontal,
    WrapAlignment alignment = WrapAlignment.start,
    double spacing = 0.0,
    WrapAlignment runAlignment = WrapAlignment.start,
    double runSpacing = 0.0,
    WrapCrossAlignment crossAxisAlignment = WrapCrossAlignment.start,
    TextDirection? textDirection,
    VerticalDirection verticalDirection = VerticalDirection.down,
    Clip clipBehavior = Clip.none,
    bool constrainRows = true,
  }) => Wrap(
    key: key,
    direction: direction,
    alignment: alignment,
    spacing: spacing,
    runSpacing: runSpacing,
    crossAxisAlignment: crossAxisAlignment,
    textDirection: textDirection,
    verticalDirection: verticalDirection,
    clipBehavior: clipBehavior,
    children:
        //because [Row] wants the full screen width by default:
        map(
          (e) => constrainRows && e is Row ? IntrinsicWidth(child: e) : e,
        ).toList(),
  );
}
