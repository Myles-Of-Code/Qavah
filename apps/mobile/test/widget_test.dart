import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/main.dart';

void main() {
  testWidgets(
    'renders Qavah Phase 1 foundation shell in monochrome light mode',
    (WidgetTester tester) async {
      await tester.pumpWidget(const QavahFoundationApp());

      expect(find.text('Qavah'), findsOneWidget);
      expect(find.text('Phase 1 foundation ready'), findsOneWidget);
      expect(find.textContaining('Environment: dev'), findsOneWidget);

      final lightScaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      final lightContext = tester.element(find.byType(Scaffold));
      expect(
        Theme.of(lightContext).scaffoldBackgroundColor,
        const Color(QavahPalette.lightBackground),
      );
      expect(lightScaffold, isNotNull);
    },
  );

  testWidgets('toggles between light and dark monochrome themes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const QavahFoundationApp(environment: QavahEnvironment.prod),
    );

    expect(find.textContaining('Environment: prod'), findsOneWidget);

    await tester.tap(find.byKey(const Key('theme_toggle_button')));
    await tester.pumpAndSettle();

    final darkContext = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(darkContext).scaffoldBackgroundColor,
      const Color(QavahPalette.darkBackground),
    );
  });
}
