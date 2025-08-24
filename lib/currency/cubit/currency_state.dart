part of 'currency_cubit.dart';

class CurrencyState extends Equatable {
  const CurrencyState({
    this.input = '',
    this.output = '',
    this.isValid = false,
    this.numberTokens = const <({String text, int scale})>[],
    this.wordTokens = const <({String text, int scale})>[],
  });

  final String input;
  final String output;
  final bool isValid;
  final List<({String text, int scale})>? numberTokens;
  final List<({String text, int scale})>? wordTokens;

  CurrencyState copyWith({
    String? input,
    String? output,
    bool? isValid,
    List<({String text, int scale})>? numberTokens,
    List<({String text, int scale})>? wordTokens,
  }) {
    return CurrencyState(
      input: input ?? this.input,
      output: output ?? this.output,
      isValid: isValid ?? this.isValid,
      numberTokens: numberTokens ?? this.numberTokens,
      wordTokens: wordTokens ?? this.wordTokens,
    );
  }

  @override
  List<Object?> get props => [
    input,
    output,
    isValid,
    numberTokens ?? const <({String text, int scale})>[],
    wordTokens ?? const <({String text, int scale})>[],
  ];
}
