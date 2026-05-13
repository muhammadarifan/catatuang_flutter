import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class RupiahTextFormatter extends TextInputFormatter {
  final NumberFormat _formatter = NumberFormat.currency(
    locale: 'id',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // kosong
    if (newValue.text.isEmpty) {
      return const TextEditingValue();
    }

    // hapus semua selain angka
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.isEmpty) {
      return const TextEditingValue();
    }

    final number = int.parse(digits);

    final newText = _formatter.format(number);

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }

  String format(int value) => _formatter.format(value);

  static int parse(String? value) {
    if (value == null) return 0;
    if (value.isEmpty) return 0;
    return int.parse(value.replaceAll(RegExp(r'[^0-9]'), ''));
  }
}
