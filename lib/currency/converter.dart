/// Vietnamese currency number-to-words converter.
///
/// Supports negative numbers and large values (using BigInt).
/// Examples:
///  - 0 => "không đồng"
///  - 50_000 => "năm mươi nghìn đồng"
///  - 1_005 => "một nghìn không trăm lẻ năm đồng"
class VietnameseCurrencyConverter {
  static const _digits = [
    'không',
    'một',
    'hai',
    'ba',
    'bốn',
    'năm',
    'sáu',
    'bảy',
    'tám',
    'chín',
  ];

  static const _scales = <String>[
    '',
    'nghìn',
    'triệu',
    'tỷ',
    'nghìn tỷ',
    'triệu tỷ',
    'tỷ tỷ',
  ];

  /// Public helper to parse input into BigInt (keeps sign, strips separators).
  static BigInt? parseInput(String input) => _parseToBigInt(input);

  /// Returns colorable segments for both number and words while also returning
  /// the flattened words output equal to [toWords].
  static ({
    List<({String text, int scale})> number,
    List<({String text, int scale})> words,
    String wordsFlat,
  })
  tokenize(BigInt number) {
    if (number == BigInt.zero) {
      final words = [(text: 'không đồng', scale: -1)];
      return (
        number: [(text: '0', scale: 0)],
        words: words,
        wordsFlat: 'không đồng',
      );
    }

    final isNegative = number.isNegative;
    var n = number.abs();

    // Build digit groups (left-to-right) for number and words alignment.
    final groups = <int>[];
    while (n > BigInt.zero) {
      groups.insert(0, (n % BigInt.from(1000)).toInt());
      n = n ~/ BigInt.from(1000);
    }

    // Number segments (digits), keep zero groups to preserve commas.
    final numberSegments = <({String text, int scale})>[];
    if (isNegative) numberSegments.add((text: '-', scale: -1));
    for (var i = 0; i < groups.length; i++) {
      final scale = groups.length - 1 - i;
      final digits = groups[i].toString().padLeft(i == 0 ? 1 : 3, '0');
      // Leftmost group shouldn't be zero-padded to 3 unless it is actually 3 digits.
      final normalized = i == 0 ? groups[i].toString() : digits;
      numberSegments.add((text: normalized, scale: scale));
      if (i != groups.length - 1) {
        numberSegments.add((text: ',', scale: -1));
      }
    }

    // Word segments (skip zero groups), include prefix/suffix neutral parts.
    final wordSegments = <({String text, int scale})>[];
    if (isNegative) wordSegments.add((text: 'âm ', scale: -1));

    final leftMostIdx = groups.indexWhere((g) => g != 0);
    for (var i = 0; i < groups.length; i++) {
      final g = groups[i];
      if (g == 0) continue;
      final isLeading = i == leftMostIdx;
      final trip = _readTriplet(g, isLeadingGroup: isLeading);
      final scaleWord = _scales.length > (groups.length - 1 - i)
          ? _scales[groups.length - 1 - i]
          : '';
      final combined = [
        trip,
        if (scaleWord.isNotEmpty) scaleWord,
      ].join(' ').trim();
      wordSegments.add((text: combined, scale: groups.length - 1 - i));
      if (i != groups.length - 1) {
        // Add a space separator between word segments (neutral)
        wordSegments.add((text: ' ', scale: -1));
      }
    }
    wordSegments.add((text: ' đồng', scale: -1));

    // Flatten words
    final wordsFlat = wordSegments
        .map((e) => e.text)
        .join()
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return (number: numberSegments, words: wordSegments, wordsFlat: wordsFlat);
  }

  static String _readTriplet(int n, {required bool isLeadingGroup}) {
    final hundreds = n ~/ 100;
    final tens = (n % 100) ~/ 10;
    final units = n % 10;
    final out = <String>[];

    if (hundreds > 0) {
      out
        ..add(_digits[hundreds])
        ..add('trăm');
    } else if (!isLeadingGroup && (tens > 0 || units > 0)) {
      out
        ..add('không')
        ..add('trăm');
    }

    if (tens > 1) {
      out
        ..add(_digits[tens])
        ..add('mươi');
      if (units == 1) {
        out.add('mốt');
      } else if (units == 4) {
        out.add('tư');
      } else if (units == 5) {
        out.add('lăm');
      } else if (units > 0) {
        out.add(_digits[units]);
      }
    } else if (tens == 1) {
      out.add('mười');
      if (units == 5) {
        out.add('lăm');
      } else if (units > 0) {
        out.add(_digits[units]);
      }
    } else {
      // tens == 0
      if (units > 0) {
        if (hundreds > 0 || !isLeadingGroup) {
          out.add('lẻ');
        }
        out.add(_digits[units]);
      }
    }

    return out.join(' ');
  }

  static BigInt? _parseToBigInt(String input) {
    if (input.trim().isEmpty) return null;
    final isNegative = input.trimLeft().startsWith('-');
    final digitsOnly = input.replaceAll(RegExp('[^0-9]'), '');
    if (digitsOnly.isEmpty) return null;
    final value = BigInt.parse(digitsOnly);
    return isNegative ? -value : value;
  }
}
