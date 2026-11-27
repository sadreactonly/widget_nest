import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_nest/widget_nest.dart';

void main() {
  testWidgets('directional alignment resolves in RTL', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: const SizedBox(
          key: Key('child'),
          width: 30,
          height: 20,
        ).wrapWithAlign(alignment: AlignmentDirectional.topStart),
      ),
    );
    expect(
      tester.getTopRight(find.byKey(const Key('child'))),
      Offset(tester.view.physicalSize.width / tester.view.devicePixelRatio, 0),
    );
  });

  testWidgets('center factors size around the child', (tester) async {
    await tester.pumpWidget(
      Align(
        child: const SizedBox(width: 40, height: 20).wrapWithCenter(
          key: const Key('center'),
          widthFactor: 2,
          heightFactor: 3,
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const Key('center'))), const Size(80, 60));
  });

  testWidgets('loose flexible child does not fill all remaining width', (
    tester,
  ) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          child: SizedBox(
            width: 200,
            child: Row(
              children: [
                const SizedBox(
                  key: Key('loose'),
                  width: 30,
                  height: 20,
                ).wrapWithFlexible(),
                const SizedBox(width: 50),
              ],
            ),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const Key('loose'))).width, 30);
    expect(tester.takeException(), isNull);
  });

  testWidgets('safe area applies insets and clears child media padding', (
    tester,
  ) async {
    late EdgeInsets remaining;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(padding: EdgeInsets.only(top: 24)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (context) {
              remaining = MediaQuery.paddingOf(context);
              return const SizedBox(
                key: Key('safeChild'),
                width: 20,
                height: 20,
              );
            },
          ).wrapWithSafeArea(minimum: const EdgeInsets.only(left: 8)),
        ),
      ),
    );
    expect(
      tester.getTopLeft(find.byKey(const Key('safeChild'))),
      const Offset(8, 24),
    );
    expect(remaining.top, 0);
  });

  testWidgets('rounded clip resolves directional radii', (tester) async {
    final widget = const SizedBox(width: 40, height: 40).wrapWithClipRRect(
      borderRadius: const BorderRadiusDirectional.only(
        topStart: Radius.circular(12),
      ),
      clipBehavior: Clip.hardEdge,
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: Align(child: widget),
      ),
    );
    expect(
      widget.borderRadius.resolve(TextDirection.rtl).topRight,
      const Radius.circular(12),
    );
    expect(widget.clipBehavior, Clip.hardEdge);
    expect(tester.takeException(), isNull);
  });

  testWidgets('context helpers track theme and media updates', (tester) async {
    late ColorScheme scheme;
    late TextTheme typography;
    late Size size;
    late EdgeInsets insets;
    late double scaled;
    final child = Builder(
      builder: (context) {
        scheme = context.colorScheme;
        typography = context.textTheme;
        size = context.mediaSize;
        insets = context.viewInsets;
        scaled = context.textScaler.scale(10);
        return const SizedBox();
      },
    );
    Future<void> pump(
      Color color,
      double width,
      double keyboard,
      double scale,
    ) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(
              size: Size(width, 600),
              viewInsets: EdgeInsets.only(bottom: keyboard),
              textScaler: TextScaler.linear(scale),
            ),
            child: Theme(
              data: ThemeData(colorSchemeSeed: color),
              child: child,
            ),
          ),
        ),
      );
    }

    await pump(Colors.teal, 300, 0, 1);
    final originalScheme = scheme;
    expect(size.width, 300);
    expect(scaled, 10);
    await pump(Colors.orange, 500, 200, 1.5);
    expect(scheme, isNot(originalScheme));
    expect(typography.bodyMedium, isNotNull);
    expect(size.width, 500);
    expect(insets.bottom, 200);
    expect(scaled, 15);
  });
}
