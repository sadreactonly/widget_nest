import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_nest/widget_nest.dart';

import '../example/lib/main.dart';

void main() {
  testWidgets('rows in a narrow wrap move onto separate runs', (tester) async {
    const first = SizedBox(key: Key('first'), width: 70, height: 20);
    const second = SizedBox(key: Key('second'), width: 70, height: 20);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 100,
            child: <Widget>[
              first.wrapWithRow(),
              second.wrapWithRow(),
            ].toWrapWidget(runSpacing: 8),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.byKey(const Key('second'))).dy,
      tester.getTopLeft(find.byKey(const Key('first'))).dy + 28,
    );
  });

  testWidgets('scroll wrapper attaches and scrolls with supplied controller', (
    tester,
  ) async {
    final controller = ScrollController();
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          child: SizedBox(
            width: 100,
            height: 100,
            child: const SizedBox(
              height: 500,
            ).wrapWithSingleChildScrollView(controller: controller),
          ),
        ),
      ),
    );
    expect(controller.position.maxScrollExtent, 400);
    controller.jumpTo(120);
    await tester.pump();
    expect(controller.offset, 120);
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  testWidgets('expanded receives remaining width inside a row', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          child: SizedBox(
            width: 200,
            child: Row(
              children: [
                const SizedBox(
                  key: Key('expanded'),
                  height: 20,
                ).wrapWithExpanded(),
                const SizedBox(width: 50),
              ],
            ),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const Key('expanded'))).width, 150);
    expect(tester.takeException(), isNull);
  });

  testWidgets('example renders and toggles conditional padding', (
    tester,
  ) async {
    await tester.pumpWidget(const WidgetNestExample());
    expect(find.text('WidgetNest'), findsOneWidget);
    expect(find.text('Small wrappers, clear layouts'), findsOneWidget);
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isFalse,
    );
    expect(tester.takeException(), isNull);
  });
}
