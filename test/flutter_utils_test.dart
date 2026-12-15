import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_utilsx/custom_buttons/custom_buttons.dart';
import 'package:flutter_utilsx/extenshions/context_extenshions.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('ContextExtenshions resolves ThemeData from material_ui MaterialApp', (tester) async {
    const customFontFamily = 'CustomTestFont';
    final customColor = const Color(0xFF123456);
    ThemeData? resolvedTheme;
    TextTheme? resolvedTextTheme;
    ColorScheme? resolvedColorScheme;

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          fontFamily: customFontFamily,
          colorScheme: ColorScheme.fromSeed(seedColor: customColor),
        ),
        home: Builder(
          builder: (context) {
            resolvedTheme = context.theme;
            resolvedTextTheme = context.textTheme;
            resolvedColorScheme = context.colorScheme;
            return SweetButton(
              onPressed: () {},
              child: const Text('Tap'),
            );
          },
        ),
      ),
    );

    expect(resolvedTheme, isNotNull);
    expect(resolvedTextTheme?.bodyMedium?.fontFamily, customFontFamily);
    expect(resolvedColorScheme, isNotNull);
    expect(find.text('Tap'), findsOneWidget);
  });
}
