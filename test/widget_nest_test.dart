import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_nest/widget_nest.dart';

void main() {
  group('Widget wrappers', () {
    testWidgets('wrapWithPadding forwards padding and can be skipped', (
      tester,
    ) async {
      final child = const SizedBox(key: Key('child'));
      final wrapped = child.wrapWithPadding(const EdgeInsets.all(12));
      final skipped = child.wrapWithPadding(
        const EdgeInsets.all(12),
        condition: false,
      );

      expect(wrapped, isA<Padding>());
      expect((wrapped as Padding).padding, const EdgeInsets.all(12));
      expect(skipped, same(child));
    });

    testWidgets('wrapWithSizedBox forwards dimensions and can be skipped', (
      tester,
    ) async {
      final child = const SizedBox(key: Key('child'));
      final wrapped = child.wrapWithSizedBox(width: 80, height: 40);
      final skipped = child.wrapWithSizedBox(
        width: 80,
        height: 40,
        condition: false,
      );

      expect(wrapped, isA<SizedBox>());
      expect((wrapped as SizedBox).width, 80);
      expect(wrapped.height, 40);
      expect(skipped, same(child));
    });

    testWidgets('row, column, and expanded preserve children and options', (
      tester,
    ) async {
      const first = Text('first');
      const second = Text('second');
      final row = first.wrapWithRow(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        verticalDirection: VerticalDirection.up,
      );
      final column = [first, second].wrapWithColumn(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
      );
      final expanded = first.wrapWithExpanded(flex: 3);

      expect(row.children, [first]);
      expect(row.mainAxisAlignment, MainAxisAlignment.spaceBetween);
      expect(row.mainAxisSize, MainAxisSize.min);
      expect(row.crossAxisAlignment, CrossAxisAlignment.stretch);
      expect(row.verticalDirection, VerticalDirection.up);
      expect(column.children, [first, second]);
      expect(column.mainAxisAlignment, MainAxisAlignment.end);
      expect(column.mainAxisSize, MainAxisSize.min);
      expect(expanded.flex, 3);
      expect(expanded.child, same(first));
    });

    testWidgets('container forwards decoration and layout properties', (
      tester,
    ) async {
      final child = const Text('content');
      final decoration = BoxDecoration(color: Colors.blue);
      final wrapped = child.wrapWithContainer(
        key: const Key('container'),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(4),
        decoration: decoration,
        margin: const EdgeInsets.all(2),
        width: 100,
        height: 50,
      );

      expect(wrapped.key, const Key('container'));
      expect(wrapped.alignment, Alignment.center);
      expect(wrapped.padding, const EdgeInsets.all(4));
      expect(wrapped.decoration, same(decoration));
      expect(wrapped.margin, const EdgeInsets.all(2));
      expect(wrapped.constraints, BoxConstraints.tight(const Size(100, 50)));
      expect(wrapped.child, same(child));
    });

    testWidgets('single-child scroll view forwards key, controller, physics', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      final child = const SizedBox(height: 500, child: Text('content'));
      final scroll = child.wrapWithSingleChildScrollView(
        key: const Key('scroll'),
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
      );

      expect(scroll.key, const Key('scroll'));
      expect(scroll.controller, same(controller));
      expect(scroll.physics, isA<NeverScrollableScrollPhysics>());
      expect(scroll.child, same(child));
    });

    testWidgets('wrappers render in a real widget tree', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Column(
            children: [
              const Text('wrapped').wrapWithPadding(const EdgeInsets.all(8)),
              const Text(
                'sized',
                key: Key('sized'),
              ).wrapWithSizedBox(width: 120, height: 30),
              [const Text('one'), const Text('two')].wrapWithColumn(),
            ],
          ),
        ),
      );

      expect(find.text('wrapped'), findsOneWidget);
      expect(find.text('sized'), findsOneWidget);
      expect(find.text('one'), findsOneWidget);
      expect(find.text('two'), findsOneWidget);
      expect(
        tester.getSize(find.byKey(const Key('sized'))),
        const Size(120, 30),
      );
    });
  });

  group('List and String extensions', () {
    testWidgets('toWrapWidget wraps rows in IntrinsicWidth', (tester) async {
      final row = const Row(children: [Text('row')]);
      final wrap = [row, const Text('plain')].toWrapWidget(
        spacing: 6,
        runSpacing: 4,
        alignment: WrapAlignment.center,
      );

      expect(wrap.spacing, 6);
      expect(wrap.runSpacing, 4);
      expect(wrap.alignment, WrapAlignment.center);
      expect(wrap.children.first, isA<IntrinsicWidth>());
      expect((wrap.children.first as IntrinsicWidth).child, same(row));
      expect(wrap.children.last, isA<Text>());
    });

    test('capitalize changes only an initial ASCII lowercase letter', () {
      expect('hello'.capitalize(), 'Hello');
      expect('Hello'.capitalize(), 'Hello');
      expect(''.capitalize(), '');
      expect('123abc'.capitalize(), '123abc');
      expect('čaj'.capitalize(), 'čaj');
      expect('two words'.capitalize(), 'Two words');
      expect(' hello'.capitalize(), ' hello');
      expect('🌱hello'.capitalize(), '🌱hello');
    });
  });

  testWidgets('context theme extension reads inherited theme', (tester) async {
    final theme = ThemeData(colorSchemeSeed: Colors.teal);
    late ThemeData observed;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Builder(
          builder: (context) {
            observed = context.theme;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(observed.colorScheme, theme.colorScheme);
  });
}
