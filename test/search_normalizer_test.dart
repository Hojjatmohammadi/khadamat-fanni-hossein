import 'package:flutter_test/flutter_test.dart';
import 'package:khadamat_fanni_hosein/search/search_normalizer.dart';

void main() {
  test('matches Arabic yeh and kaf with Persian spelling', () {
    expect(
      normalizeSearchText('كالاى برقی'),
      normalizeSearchText('کالای برقی'),
    );
  });

  test('normalizes Persian and Arabic digits to ASCII digits', () {
    expect(normalizeSearchText('فاکتور ۱۲۳'), 'فاکتور 123');
    expect(normalizeSearchText('فاکتور ١٢٣'), 'فاکتور 123');
  });

  test('ignores diacritics and zero-width joiners', () {
    expect(
      normalizeSearchText('مُشتری‌ها'),
      'مشتری ها',
    );
  });

  test('collapses repeated whitespace and trims the query', () {
    expect(normalizeSearchText('  قطعه   پمپ  '), 'قطعه پمپ');
  });

  test('preserves ordinary Persian text for matching', () {
    expect(
      normalizeSearchText('تعمیر پمپ باد'),
      'تعمیر پمپ باد',
    );
  });
}
