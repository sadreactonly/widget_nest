import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_nest/widget_nest.dart';

void main() {
  testWidgets('row and column expose Flutter spacing', (tester) async {
    final row = [const SizedBox(width: 10), const SizedBox(width: 10)]
        .wrapWithRow(
          key: const Key('spaced-row'),
          mainAxisSize: MainAxisSize.min,
          spacing: 7,
        );
    final column = [const SizedBox(height: 10), const SizedBox(height: 10)]
        .wrapWithColumn(
          key: const Key('spaced-column'),
          mainAxisSize: MainAxisSize.min,
          spacing: 9,
        );

    expect(row.spacing, 7);
    expect(column.spacing, 9);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Column(children: [row, column]),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byKey(const Key('spaced-row'))).width, 27);
    expect(tester.getSize(find.byKey(const Key('spaced-column'))).height, 29);
  });

  testWidgets('conditional wrappers forward keys and preserve identity', (
    tester,
  ) async {
    const child = SizedBox(key: Key('child'));
    final padded = child.wrapWithPadding(
      const EdgeInsetsDirectional.only(start: 12),
      key: const Key('padding'),
    );
    final sized = child.wrapWithSizedBox(width: 20, key: const Key('sized'));

    expect((padded as Padding).key, const Key('padding'));
    expect((padded.padding as EdgeInsetsDirectional).start, 12);
    expect((sized as SizedBox).key, const Key('sized'));
    expect(
      child.wrapWithPadding(EdgeInsets.zero, condition: false),
      same(child),
    );
    expect(child.wrapWithSizedBox(condition: false), same(child));
  });

  testWidgets('toWrapWidget can opt out of intrinsic row constraints', (
    tester,
  ) async {
    final row = const Row(children: [Text('row')]);
    final constrained = [row].toWrapWidget();
    final unconstrained = [row].toWrapWidget(constrainRows: false);

    expect(constrained.children.single, isA<IntrinsicWidth>());
    expect(unconstrained.children.single, same(row));
    await tester.pumpWidget(
      Directionality(textDirection: TextDirection.ltr, child: unconstrained),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('container forwards clip behavior', (tester) async {
    final child = const SizedBox(width: 30, height: 30);
    final clipped = child.wrapWithContainer(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(color: Color(0xFF2196F3)),
    );
    expect(clipped.clipBehavior, Clip.antiAlias);
    await tester.pumpWidget(
      Directionality(textDirection: TextDirection.ltr, child: clipped),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('scroll wrapper supports horizontal and modern options', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    final view = const SizedBox(width: 500, height: 20)
        .wrapWithSingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: controller,
          padding: const EdgeInsets.all(3),
          clipBehavior: Clip.none,
          hitTestBehavior: HitTestBehavior.translucent,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          restorationId: 'widget-nest-scroll',
        );

    expect(view.scrollDirection, Axis.horizontal);
    expect(view.padding, const EdgeInsets.all(3));
    expect(view.clipBehavior, Clip.none);
    expect(view.hitTestBehavior, HitTestBehavior.translucent);
    expect(
      view.keyboardDismissBehavior,
      ScrollViewKeyboardDismissBehavior.onDrag,
    );
    expect(view.restorationId, 'widget-nest-scroll');

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 100, height: 40, child: view),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(controller.position.maxScrollExtent, 406);
    controller.jumpTo(100);
    await tester.pump();
    expect(controller.offset, 100);
    expect(tester.takeException(), isNull);
  });
}
