import 'package:flutter/material.dart';

import '../core/category_style.dart';

/// Imagen del producto.
///
/// Si el producto no tiene imagen (o falla la descarga) se muestra el ícono de
/// su categoría sobre un fondo de color.
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.url,
    this.categoria = '',
    this.fit = BoxFit.contain,
  });

  final String url;
  final String categoria;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _Respaldo(categoria: categoria);
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progreso) {
        if (progreso == null) return child;
        return const Center(child: CircularProgressIndicator(strokeWidth: 2));
      },
      errorBuilder: (context, error, stack) => _Respaldo(categoria: categoria),
    );
  }
}

class _Respaldo extends StatelessWidget {
  const _Respaldo({required this.categoria});

  final String categoria;

  @override
  Widget build(BuildContext context) {
    final estilo = estiloCategoria(categoria);
    return LayoutBuilder(
      builder: (context, restricciones) {
        final lado = restricciones.biggest.shortestSide;
        final tamano = lado.isFinite ? lado * 0.55 : 40.0;
        return Container(
          decoration: BoxDecoration(
            color: estilo.fondo,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Icon(estilo.icono, size: tamano, color: estilo.color),
        );
      },
    );
  }
}
