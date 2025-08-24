import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:learn_money/currency/converter.dart';
import 'package:learn_money/currency/cubit/currency_cubit.dart';
import 'package:learn_money/currency/input_formatters.dart';
import 'package:learn_money/l10n/l10n.dart';

class CurrencyPage extends StatelessWidget {
  const CurrencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CurrencyCubit(),
      child: const CurrencyView(),
    );
  }
}

class CurrencyView extends StatefulWidget {
  const CurrencyView({super.key});

  @override
  State<CurrencyView> createState() => _CurrencyViewState();
}

class _CurrencyViewState extends State<CurrencyView> {
  late final TextEditingController _controller;
  late final FlutterTts _tts;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _tts = FlutterTts()..setLanguage('vi-VN');
  }

  @override
  void dispose() {
    _controller.dispose();
    _tts.stop();
    super.dispose();
  }

  void _clearInput() {
    _controller.clear();
    context.read<CurrencyCubit>().onInputChanged('');
  }

  Future<void> _speak(String text) async {
    if (text.trim().isEmpty) return;
    // Ensure Vietnamese; ignore result
    await _tts.setLanguage('vi-VN');
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.currencyAppBarTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller,
              builder: (context, value, _) {
                return TextField(
                  key: const Key('currency_text_field'),
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: 'Nhập số tiền',
                    border: const OutlineInputBorder(),
                    suffixIcon: value.text.isNotEmpty
                        ? IconButton(
                            key: const Key('currency_text_field_clear'),
                            tooltip: 'Xóa',
                            icon: const Icon(Icons.clear),
                            onPressed: _clearInput,
                          )
                        : null,
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [ThousandsSeparatorInputFormatter()],
                  onChanged: context.read<CurrencyCubit>().onInputChanged,
                );
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<CurrencyCubit, CurrencyState>(
                builder: (context, state) {
                  final theme = Theme.of(context);
                  final style = theme.textTheme.titleLarge;
                  if (!state.isValid) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        state.input.isEmpty
                            ? 'Vui lòng nhập số tiền'
                            : 'Giá trị không hợp lệ',
                        style: style,
                      ),
                    );
                  }

                  Color colorForScale(int scale) {
                    // Map scales to colors: 0=đồng,1=nghìn,2=triệu,3=tỷ,...
                    switch (scale) {
                      case 0:
                        return Colors.teal;
                      case 1:
                        return Colors.indigo;
                      case 2:
                        return Colors.deepOrange;
                      case 3:
                        return Colors.green;
                      case 4:
                        return Colors.purple;
                      default:
                        return theme.colorScheme.onSurface;
                    }
                  }

                  Widget richFromTokens(
                    List<({String text, int scale})> tokens, {
                    Key? key,
                  }) {
                    return SelectableText.rich(
                      TextSpan(
                        children: tokens
                            .map(
                              (t) => TextSpan(
                                text: t.text,
                                style: style?.copyWith(
                                  color: t.scale >= 0
                                      ? colorForScale(t.scale)
                                      : null,
                                  fontWeight: t.scale >= 0
                                      ? FontWeight.w600
                                      : null,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      key: key,
                    );
                  }

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Số:', style: theme.textTheme.labelLarge),
                        const SizedBox(height: 4),
                        richFromTokens(state.numberTokens ?? const []),
                        const SizedBox(height: 12),
                        Text('Bằng chữ:', style: theme.textTheme.labelLarge),
                        const SizedBox(height: 4),
                        richFromTokens(
                          state.wordTokens ?? const [],
                          key: const Key('currency_output_text'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CurrencyCubit, CurrencyState>(
              builder: (context, state) {
                final parsed = VietnameseCurrencyConverter.parseInput(
                  state.input,
                );
                final canCopy = parsed != null;
                final canSpeak = state.isValid && state.output.isNotEmpty;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton.icon(
                      key: const Key('currency_copy_button'),
                      onPressed: canCopy
                          ? () async {
                              final raw = parsed.toString();
                              await Clipboard.setData(ClipboardData(text: raw));
                              await Fluttertoast.showToast(
                                msg: 'Đã sao chép số tiền',
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.CENTER,
                                backgroundColor: Colors.grey[800],
                                textColor: Colors.white,
                                fontSize: 16,
                              );
                            }
                          : null,
                      icon: const Icon(Icons.copy),
                      label: const Text('Sao chép số tiền'),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      key: const Key('currency_read_button'),
                      onPressed: canSpeak ? () => _speak(state.output) : null,
                      icon: const Icon(Icons.volume_up),
                      label: const Text('Đọc số tiền'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
