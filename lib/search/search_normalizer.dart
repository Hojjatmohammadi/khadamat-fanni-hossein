/// Canonicalizes Persian and Arabic text for predictable local search.
///
/// Search is intentionally accent-insensitive and treats Arabic/Persian
/// variants of yeh, kaf and digits as equivalent.
String normalizeSearchText(String value) {
  const persianDigits = '۰۱۲۳۴۵۶۷۸۹';
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  final normalized = StringBuffer();

  for (final rune in value.toLowerCase().runes) {
    final character = String.fromCharCode(rune);
    final persianDigit = persianDigits.indexOf(character);
    final arabicDigit = arabicDigits.indexOf(character);

    if (persianDigit >= 0) {
      normalized.write(persianDigit);
    } else if (arabicDigit >= 0) {
      normalized.write(arabicDigit);
    } else {
      normalized.write(character);
    }
  }

  return normalized
      .toString()
      .replaceAll('ي', 'ی')
      .replaceAll('ى', 'ی')
      .replaceAll('ك', 'ک')
      .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '')
      .replaceAll(RegExp(r'[\u200C\u200E\u200F]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
