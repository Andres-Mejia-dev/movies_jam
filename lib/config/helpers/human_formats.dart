import 'package:intl/intl.dart';

// Clase de ayuda para formatear números de manera legible, utilizando el formato compacto de numero sin símbolo y sin decimales
class HumanFormats {
  static String number(double number, [int decimals = 0]) {
    final formattedNumber = NumberFormat.compactCurrency(
      decimalDigits: decimals,
      symbol: '',
      locale: 'en',
    ).format(number);
    return formattedNumber;
  }
}
