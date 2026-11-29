/// Usuario autenticado en la aplicación.
///
/// Se construye con la respuesta de `POST /api/auth/login`,
/// `POST /api/auth/registro` o `GET /api/auth/me`.
class AppUser {
  const AppUser({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.correo,
  });

  final int id;
  final String nombre;
  final String apellido;
  final String correo;

  String get nombreCompleto => '$nombre $apellido'.trim();

  /// Iniciales para mostrar en el avatar, por ejemplo "AL".
  String get iniciales {
    final n = nombre.isNotEmpty ? nombre[0] : '';
    final a = apellido.isNotEmpty ? apellido[0] : '';
    return (n + a).toUpperCase();
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: (json['id'] as num? ?? 0).toInt(),
      nombre: json['nombre'] as String? ?? '',
      apellido: json['apellido'] as String? ?? '',
      correo: json['correo'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'apellido': apellido,
        'correo': correo,
      };
}
