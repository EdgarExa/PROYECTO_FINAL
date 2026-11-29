import '../core/constants.dart';

/// Una característica del producto (por ejemplo "Contenido: 1 kg").
class ProductSpec {
  const ProductSpec({required this.nombre, required this.valor});

  final String nombre;
  final String valor;

  factory ProductSpec.fromJson(Map<String, dynamic> json) {
    return ProductSpec(
      nombre: json['nombre'] as String? ?? '',
      valor: json['valor'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'nombre': nombre, 'valor': valor};
}

/// Producto del catálogo de abarrotes.
///
/// Se construye a partir del JSON que entrega la API propia
/// (`GET /api/productos`), cuyos datos vienen de SQL Server.
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.brand,
    required this.thumbnail,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    this.specs = const [],
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final String brand;

  /// Dirección de la imagen; vacía si el producto no tiene.
  final String thumbnail;

  /// Precio de lista en pesos mexicanos (sin descuento).
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;

  /// Especificaciones del producto (solo vienen en el detalle).
  final List<ProductSpec> specs;

  /// Precio con el descuento aplicado, en pesos.
  double get precioFinal => price * (1 - discountPercentage / 100);

  bool get tieneDescuento => discountPercentage > 0;

  /// Categoría usada para filtrar el catálogo.
  String get etiquetaPrincipal => category.isNotEmpty ? category : 'Otros';

  /// Copia del producto con sus especificaciones.
  Product conEspecificaciones(List<ProductSpec> nuevas) {
    return Product(
      id: id,
      title: title,
      description: description,
      category: category,
      brand: brand,
      thumbnail: thumbnail,
      price: price,
      discountPercentage: discountPercentage,
      rating: rating,
      stock: stock,
      specs: nuevas,
    );
  }

  /// Crea un producto desde el JSON de la API. Los campos opcionales reciben
  /// valores por defecto para evitar errores si el servidor omite alguno.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      title: json['nombre'] as String? ?? 'Sin nombre',
      description: json['descripcion'] as String? ?? '',
      category: json['categoria'] as String? ?? '',
      brand: json['marca'] as String? ?? '',
      thumbnail: _resolverImagen(json['imagenUrl'] as String? ?? ''),
      price: (json['precio'] as num? ?? 0).toDouble(),
      discountPercentage: (json['descuento'] as num? ?? 0).toDouble(),
      rating: (json['calificacion'] as num? ?? 0).toDouble(),
      stock: (json['existencias'] as num? ?? 0).toInt(),
      specs: (json['especificaciones'] as List<dynamic>? ?? [])
          .map((e) => ProductSpec.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Serializa el producto con las mismas claves que la API (se usa para
  /// guardar el carrito en el dispositivo).
  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': title,
        'descripcion': description,
        'categoria': category,
        'marca': brand,
        'imagenUrl': thumbnail,
        'precio': price,
        'descuento': discountPercentage,
        'calificacion': rating,
        'existencias': stock,
        'especificaciones': specs.map((s) => s.toJson()).toList(),
      };
}

/// Convierte una ruta relativa de la API (por ejemplo "/imagenes/leche.png")
/// en una URL completa usando la dirección del servidor configurada.
String _resolverImagen(String ruta) {
  if (ruta.isEmpty || ruta.startsWith('http')) return ruta;
  return '${AppConstants.baseUrl}$ruta';
}
