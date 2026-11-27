import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

extension WrapWithSingleChildScrollView on Widget {
  /// Wraps this widget in a vertical [SingleChildScrollView].
  ///
  /// The controller and physics are forwarded unchanged.
  SingleChildScrollView wrapWithSingleChildScrollView({
    Key? key,
    Axis scrollDirection = Axis.vertical,
    bool reverse = false,
    EdgeInsetsGeometry? padding,
    bool? primary,
    ScrollController? controller,
    ScrollPhysics? physics,
    DragStartBehavior dragStartBehavior = DragStartBehavior.start,
    Clip clipBehavior = Clip.hardEdge,
    HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
    String? restorationId,
    ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  }) => SingleChildScrollView(
    key: key,
    scrollDirection: scrollDirection,
    reverse: reverse,
    padding: padding,
    primary: primary,
    controller: controller,
    physics: physics,
    dragStartBehavior: dragStartBehavior,
    clipBehavior: clipBehavior,
    hitTestBehavior: hitTestBehavior,
    restorationId: restorationId,
    keyboardDismissBehavior: keyboardDismissBehavior,
    child: this,
  );
}
