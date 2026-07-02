import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/core/utils/french_date.dart';

void main() {
  group('formatFrenchDate', () {
    test('formats a weekday, day and month in French', () {
      expect(formatFrenchDate(DateTime(2025, 3, 18)), 'Mardi 18 mars');
    });

    test('uses accented month names', () {
      expect(formatFrenchDate(DateTime(2026, 2)), 'Dimanche 1 février');
      expect(formatFrenchDate(DateTime(2025, 8, 4)), 'Lundi 4 août');
    });

    test('handles all weekdays (Monday..Sunday)', () {
      const expected = [
        'Lundi',
        'Mardi',
        'Mercredi',
        'Jeudi',
        'Vendredi',
        'Samedi',
        'Dimanche',
      ];
      for (var i = 0; i < 7; i++) {
        final label = formatFrenchDate(DateTime(2024, 1, 1 + i));
        expect(label.startsWith(expected[i]), isTrue, reason: label);
      }
    });
  });
}
