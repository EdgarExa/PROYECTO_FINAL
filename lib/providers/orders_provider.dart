import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/pedido.dart';
import '../services/api_exception.dart';
import '../services/api_service.dart';

/// Registro de pedidos nuevos y consulta del historial.
class OrdersProvider extends ChangeNotifier {
  OrdersProvider(this._api);

  final ApiService _api;

  List<Pedido> _pedidos = [];
  bool _cargando = false;
  bool _enviando = false;
  String? _error;
  bool _sesionExpirada = false;

  List<Pedido> get pedidos => _pedidos;
  bool get cargando => _cargando;
  bool get enviando => _enviando;
  String? get error => _error;

  /// Es true si el servidor rechazó el token (hay que volver a iniciar sesión).
  bool get sesionExpirada => _sesionExpirada;

  /// Envía el carrito al servidor. Devuelve el pedido creado o null si falló
  /// (el motivo queda en [error]).
  Future<Pedido?> crearPedido(String token, List<CartItem> items) async {
    _enviando = true;
    _error = null;
    _sesionExpirada = false;
    notifyListeners();
    try {
      return await _api.crearPedido(token, items);
    } on ApiException catch (e) {
      _error = e.message;
      _sesionExpirada = e.esNoAutorizado;
      return null;
    } finally {
      _enviando = false;
      notifyListeners();
    }
  }

  /// Descarga el historial de pedidos del usuario.
  Future<void> cargarPedidos(String token) async {
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      _pedidos = await _api.obtenerPedidos(token);
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }
}
