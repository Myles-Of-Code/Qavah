import 'package:flutter_test/flutter_test.dart';
import 'package:qavah_admin/main.dart';

void main() {
  testWidgets('renders Qavah Admin placeholder shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QavahAdminPlaceholderApp());

    expect(find.text('Qavah Admin'), findsOneWidget);
    expect(
      find.textContaining('Authorized administrators only'),
      findsOneWidget,
    );
  });
}
