import 'package:flutter/material.dart';
import 'package:widget_nest/widget_nest.dart';

void main() => runApp(const WidgetNestExample());

class WidgetNestExample extends StatelessWidget {
  const WidgetNestExample({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
    home: const _ExamplePage(),
  );
}

class _ExamplePage extends StatefulWidget {
  const _ExamplePage();

  @override
  State<_ExamplePage> createState() => _ExamplePageState();
}

class _ExamplePageState extends State<_ExamplePage> {
  bool _padded = true;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('WidgetNest')),
    body:
        <Widget>[
              Text(
                'small wrappers, clear layouts'.capitalize(),
                style: context.textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Add padding'),
                value: _padded,
                onChanged: (value) => setState(() => _padded = value),
              ),
              const Text('This is the original child widget.')
                  .wrapWithPadding(const EdgeInsets.all(24), condition: _padded)
                  .wrapWithContainer(
                    color: context.colorScheme.primaryContainer,
                  )
                  .wrapWithClipRRect(borderRadius: BorderRadius.circular(12)),
              const SizedBox(height: 24),
              <Widget>[
                const Chip(label: Text('Flutter only')),
                const Chip(label: Text('Chainable')),
                const Chip(label: Text('Flutter SDK only')),
              ].toWrapWidget(spacing: 8, runSpacing: 8),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Text(
                    'Expanded stays directly inside a Row.',
                  ).wrapWithExpanded(),
                  const Icon(
                    Icons.check_circle_outline,
                  ).wrapWithSizedBox(width: 40, height: 40),
                ],
              ),
              const SizedBox(height: 24),
              const Text('A single child can also become a Row.').wrapWithRow(),
            ]
            .wrapWithColumn(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
            )
            .wrapWithPadding(const EdgeInsets.all(24))
            .wrapWithSingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            )
            .wrapWithSafeArea(top: false),
  );
}
