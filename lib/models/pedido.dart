/// Pedido registrado en la base de datos.
class Pedido {
  const Pedido({
    required this.id,
    required this.folio,
    required this.total,
    required this.fecha,
    required this.estado,
    required this.articulos,
  });

  final int id;
  final String folio;
  final double total;
  final DateTime fecha;
  final String estado;
  final int articulos;

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      id: (json['id'] as num).toInt(),
      folio: json['folio'] as String? ?? '',
      total: (json['total'] as num? ?? 0).toDouble(),
      fecha: DateTime.tryParse(json['fecha'] as String? ?? '')?.toLocal() ??
          DateTime.now(),
      estado: json['estado'] as String? ?? 'Registrado',
      articulos: (json['articulos'] as num? ?? 0).toInt(),
    );
  }
}
