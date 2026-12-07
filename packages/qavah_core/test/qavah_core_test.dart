import 'package:qavah_core/qavah_core.dart';
import 'package:test/test.dart';

void main() {
  group('QavahEnvironment', () {
    test('defaults to dev for unknown or empty values', () {
      expect(QavahEnvironment.fromKey(''), QavahEnvironment.dev);
      expect(QavahEnvironment.fromKey('dev'), QavahEnvironment.dev);
      expect(QavahEnvironment.fromKey('staging'), QavahEnvironment.dev);
    });

    test('parses prod and production keys case-insensitively', () {
      expect(QavahEnvironment.fromKey('prod'), QavahEnvironment.prod);
      expect(QavahEnvironment.fromKey('PRODUCTION'), QavahEnvironment.prod);
    });
  });

  group('QavahPalette', () {
    test(
      'preserves strict monochrome editorial light and dark ground tokens',
      () {
        expect(QavahPalette.lightBackground, 0xFFFFFFFF);
        expect(QavahPalette.lightPrimary, 0xFF0A0A0C);
        expect(QavahPalette.darkBackground, 0xFF0A0A0C);
        expect(QavahPalette.darkPrimary, 0xFFFFFFFF);
      },
    );
  });
}
