import 'package:flutter/services.dart';

/// Formats numeric input with thousands separators (comma) as the user types.
/// - Keeps a single leading minus sign if present.
/// - Removes all non-digit characters (except a leading '-'), then reapplies commas.
class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) {
      return newValue.copyWith(text: '', selection: const TextSelection.collapsed(offset: 0));
    }

    // Capture and preserve a single leading minus sign if present.
    final isNegative = text.trimLeft().startsWith('-');
    // Remove everything except digits.
    final digitsOnly = text.replaceAll(RegExp('[^0-9]'), '');

    if (digitsOnly.isEmpty) {
      // If user only typed '-' or non-digits, keep minimal state.
      final minimal = isNegative ? '-' : '';
      return TextEditingValue(
        text: minimal,
        selection: TextSelection.collapsed(offset: minimal.length),
      );
    }

    final formatted = _formatWithCommas(digitsOnly);
    final withSign = isNegative ? '-$formatted' : formatted;
    return TextEditingValue(
      text: withSign,
      selection: TextSelection.collapsed(offset: withSign.length),
    );
  }

  static String _formatWithCommas(String digits) {
    final buf = StringBuffer();
    var count = 0;
    for (var i = digits.length - 1; i >= 0; i--) {
      buf.write(digits[i]);
      count++;
      if (count == 3 && i != 0) {
        buf.write(',');
        count = 0;
      }
    }
    return buf.toString().split('').reversed.join();
  }
}
