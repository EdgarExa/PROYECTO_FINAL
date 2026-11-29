import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../models/app_user.dart';
import '../models/auth_session.dart';
import '../models/cart_item.dart';
import '../models/pedido.dart';
import '../models/product.dart';
import 'api_exception.dart';

/// Cliente HTTP de la aplicación. Es la única clase que habla con el servidor.
///
/// Consume la API propia (Node.js + SQL Server). Endpoints:
/// * `POST /api/auth/registro`   crear cuenta
/// * `POST /api/auth/login`      iniciar sesión
/// * `GET  /api/auth/me`         datos del usuario autenticado
/// * `GET  /api/productos`       catálogo
/// * `GET  /api/productos/:id`   detalle con especificaciones
/// * `POST /api/pedidos`         registrar un pedido
/// * `GET  /api/pedidos`         historial de pedidos
class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const Duration _tiempoMaximo = Duration(seconds: 15);

  Uri _uri(String ruta) => Uri.parse('${AppConstants.baseUrl}/api$ruta');

  Map<String, String> _encabezados([String? token]) => {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  /// Crea una cuenta nueva y devuelve la sesión ya iniciada.
  Future<AuthSession> registrar({
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
  }) async {
    final json = await _ejecutar(
      () => _client.post(
        _uri('/auth/registro'),
        headers: _encabezados(),
        body: jsonEncode({
          'nombre': nombre,
          'apellido': apellido,
          'correo': correo,
          'password': password,
        }),
      ),
    );
    return _sesionDesdeJson(json);
  }

  /// Inicia sesión con correo y contraseña.
  Future<AuthSession> iniciarSesion(String correo, String password) async {
    final json = await _ejecutar(
      () => _client.post(
        _uri('/auth/login'),
        headers: _encabezados(),
        body: jsonEncode({'correo': correo, 'password': password}),
      ),
    );
    return _sesionDesdeJson(json);
  }

  AuthSession _sesionDesdeJson(Map<String, dynamic> json) {
    final token = json['token'] as String?;
    final usuario = json['usuario'] as Map<String, dynamic>?;
    if (token == null || usuario == null) {
      throw ApiException('El servidor no devolvió los datos de la sesión.');
    }
    return AuthSession(user: AppUser.fromJson(usuario), token: token);
  }

  /// Consulta el perfil del usuario dueño del token (endpoint protegido).
  Future<AppUser> obtenerUsuarioActual(String token) async {
    final json = await _ejecutar(
      () => _client.get(_uri('/auth/me'), headers: _encabezados(token)),
    );
    return AppUser.fromJson(json['usuario'] as Map<String, dynamic>);
  }

  /// Descarga el catálogo de productos.
  Future<List<Product>> obtenerProductos() async {
    final json = await _ejecutar(() => _client.get(_uri('/productos')));
    final lista = json['productos'] as List<dynamic>? ?? [];
    return lista
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Descarga un producto con todas sus especificaciones.
  Future<Product> obtenerProducto(int id) async {
    final json = await _ejecutar(() => _client.get(_uri('/productos/$id')));
    return Product.fromJson(json['producto'] as Map<String, dynamic>);
  }

  /// Registra un pedido con los artículos del carrito.
  Future<Pedido> crearPedido(String token, List<CartItem> items) async {
    final json = await _ejecutar(
      () => _client.post(
        _uri('/pedidos'),
        headers: _encabezados(token),
        body: jsonEncode({
          'items': items
              .map((i) => {'productoId': i.product.id, 'cantidad': i.quantity})
              .toList(),
        }),
      ),
    );
    return Pedido.fromJson(json['pedido'] as Map<String, dynamic>);
  }

  /// Historial de pedidos del usuario.
  Future<List<Pedido>> obtenerPedidos(String token) async {
    final json = await _ejecutar(
      () => _client.get(_uri('/pedidos'), headers: _encabezados(token)),
    );
    final lista = json['pedidos'] as List<dynamic>? ?? [];
    return lista
        .map((p) => Pedido.fromJson(p as Map<String, dynamic>))
        .toList();
  }

  /// Ejecuta una petición, valida el código HTTP y decodifica el JSON.
  /// Convierte cualquier fallo en una [ApiException] con mensaje legible.
  Future<Map<String, dynamic>> _ejecutar(
    Future<http.Response> Function() peticion,
  ) async {
    try {
      final respuesta = await peticion().timeout(_tiempoMaximo);
      final cuerpo = respuesta.body.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(utf8.decode(respuesta.bodyBytes));

      if (respuesta.statusCode >= 200 && respuesta.statusCode < 300) {
        return cuerpo as Map<String, dynamic>;
      }
      final detalle = cuerpo is Map<String, dynamic>
          ? cuerpo['mensaje'] as String?
          : null;
      throw ApiException(
        detalle ?? 'Error del servidor (${respuesta.statusCode}).',
        statusCode: respuesta.statusCode,
      );
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw ApiException('El servidor tardó demasiado en responder.');
    } on FormatException {
      throw ApiException('La respuesta del servidor no es válida.');
    } on TypeError {
      throw ApiException(
          'La respuesta del servidor no tiene el formato esperado.');
    } catch (_) {
      // Fallo de conexión: SocketException en móvil, ClientException en web.
      throw ApiException(
          'No se pudo conectar con el servidor. Verifica que el backend esté encendido y tu conexión.');
    }
  }
}
