import 'package:flutter/foundation.dart';

/// Constantes globales de la aplicación.
///
/// Centralizar estos valores evita "números mágicos" repartidos por el código
/// y permite cambiar, por ejemplo, la dirección del servidor en un solo lugar.
class AppConstants {
  AppConstants._();

  /// Nombre comercial de la aplicación. Cámbialo aquí y se actualiza en toda la app.
  static const String nombreApp = 'Abarrotes Express';

  /// Puerto en el que corre el backend (Node.js + SQL Server).
  static const int puertoApi = 3000;

  /// Dirección del backend según dónde se ejecute la app:
  /// * Android (emulador): 10.0.2.2 es el alias de "localhost" de la computadora.
  /// * Web, Windows y otros: localhost.
  /// * Teléfono real: se indica la IP de la computadora al ejecutar:
  ///   flutter run --dart-define=API_URL=http://192.168.1.50:3000
  static String get baseUrl {
    const manual = String.fromEnvironment('API_URL');
    if (manual.isNotEmpty) return manual;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:$puertoApi';
    }
    return 'http://localhost:$puertoApi';
  }

  /// Claves usadas en SharedPreferences.
  static const String claveToken = 'auth_token';
  static const String claveUsuario = 'auth_user';
  static const String claveCarrito = 'cart_items';

  /// Diseño responsivo: anchos en píxeles lógicos.
  ///
  /// * [anchoMaximoApp]: ancho total que ocupa la app en laptop o tableta.
  /// * [anchoContenido]: ancho máximo de listas y formularios para que el
  ///   texto no se estire de lado a lado.
  /// * [anchoMenuLateral]: a partir de este ancho la navegación inferior se
  ///   cambia por un menú lateral.
  static const double anchoMaximoApp = 1200;
  static const double anchoContenido = 720;
  static const double anchoMenuLateral = 720;
}
