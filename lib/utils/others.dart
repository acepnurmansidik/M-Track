import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

String formatRupiah(num nominal) {
  return NumberFormat.currency(
    decimalDigits: 0,
    symbol: 'Rp. ',
  ).format(nominal);
}

String formatCurrency(num nominal) {
  return NumberFormat.currency(
    decimalDigits: 0,
    symbol: '',
    locale: "id_ID",
  ).format(nominal);
}

String toTitleCase(String input) {
  if (input.isEmpty) return input;

  return input
      .split(' ')
      .map((word) {
        if (word.isEmpty) return word; // Menghindari kata kosong
        return word[0].toUpperCase() + word.substring(1).toLowerCase();
      })
      .join(' ');
}

String truncateWithEllipsis({String text = '', int cutoff = 10}) {
  if (text.length <= cutoff) return text;
  return '${text.substring(0, cutoff)}...';
}

String formatEmptyProfile(String title) {
  // Memisahkan nama menjadi bagian-bagian (abaikan spasi berlebih)
  final nameParts = title
      .trim()
      .split(RegExp(r'\s+'))
      .where((e) => e.isNotEmpty)
      .toList();

  // Mengambil inisial berdasarkan jumlah bagian nama
  final String initials;
  if (nameParts.length >= 2) {
    // Jika ada lebih dari satu bagian, ambil inisial dari dua bagian pertama
    initials = nameParts[0][0] + nameParts[1][0];
  } else if (nameParts.isNotEmpty) {
    // Jika hanya ada satu bagian, ambil dua karakter pertama
    initials = nameParts[0].length > 1
        ? nameParts[0].substring(0, 2)
        : nameParts[0];
  } else {
    // Jika tidak ada nama, kembalikan string kosong
    initials = '';
  }

  // Mengembalikan inisial dalam huruf kapital
  return initials.toUpperCase();
}

String formatCurrencyIDRNumberShort(num value) {
  String short(num divider, String suffix) =>
      '${(value / divider).toStringAsFixed(1).replaceAll(RegExp(r"\.0$"), '')}$suffix';

  if (value >= 1000000000000) return short(1000000000000, 'T'); // triliun
  if (value >= 1000000000) return short(1000000000, 'M'); // milyar
  if (value >= 1000000) return short(1000000, 'jt'); // juta
  if (value >= 1000) return short(1000, 'rb'); // ribu
  return value.toStringAsFixed(0);
}

/// Formatter input nominal Rupiah: hanya menerima angka dan menampilkan
/// dengan format `Rp. 1.000.000`.
///
/// Pengganti package `currency_textfield` yang sudah discontinued.
class RupiahInputFormatter extends TextInputFormatter {
  static const String prefix = 'Rp. ';

  /// Ambil nilai integer dari teks yang sudah diformat.
  static int parse(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digits) ?? 0;
  }

  static String format(int value) =>
      '$prefix${NumberFormat.decimalPattern('id_ID').format(value)}';

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    // Batasi panjang agar tidak overflow int.
    final safeDigits = digits.length > 15 ? digits.substring(0, 15) : digits;
    final text = format(int.tryParse(safeDigits) ?? 0);

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
