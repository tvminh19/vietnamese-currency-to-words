import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_money/currency/converter.dart';

part 'currency_state.dart';

class CurrencyCubit extends Cubit<CurrencyState> {
  CurrencyCubit() : super(const CurrencyState());

  void onInputChanged(String raw) {
    if (raw.isEmpty) {
      emit(const CurrencyState());
      return;
    }
    final parsed = VietnameseCurrencyConverter.parseInput(raw);
    if (parsed == null) {
      emit(
        CurrencyState(
          input: raw,
        ),
      );
      return;
    }
    final tokens = VietnameseCurrencyConverter.tokenize(parsed);
    var out = tokens.wordsFlat;
    out = out.isNotEmpty ? out[0].toUpperCase() + out.substring(1) : '';
    emit(
      CurrencyState(
        input: raw,
        output: out,
        isValid: out.isNotEmpty,
        numberTokens: tokens.number,
        wordTokens: tokens.words,
      ),
    );
  }
}
