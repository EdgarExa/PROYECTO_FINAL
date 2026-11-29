import 'package:intl/intl.dart';

final NumberFormat _formatoMoneda =
    NumberFormat.currency(locale: 'es_MX', symbol: r'$', decimalDigits: 2);

/// Da formato de moneda mexicana a un precio, por ejemplo `$36.00`.
String formatearPrecio(double precio) => _formatoMoneda.format(precio);

/// Fecha y hora en formato día/mes/año, por ejemplo `28/11/2026 14:35`.
String formatearFecha(DateTime fecha) =>
    DateFormat('dd/MM/yyyy HH:mm').format(fecha);

/// Devuelve el texto con la primera letra en mayúscula.
String capitalizar(String texto) {
  if (texto.isEmpty) return texto;
  return texto[0].toUpperCase() + texto.substring(1);
}
