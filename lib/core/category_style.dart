import 'package:flutter/material.dart';

/// Icono y colores asociados a una categoria del catalogo.
/// Se usa en las tarjetas de producto y como respaldo cuando
/// un producto no tiene imagen.
class CategoryStyle {
  const CategoryStyle(this.icono, this.color, this.fondo);

  final IconData icono;
  final Color color;
  final Color fondo;
}

/// Devuelve el estilo de una categoria buscando palabras clave
/// en su nombre (sin importar mayusculas).
CategoryStyle estiloCategoria(String categoria) {
  final c = categoria.toLowerCase();

  if (c.contains('salchich')) {
    return const CategoryStyle(
        Icons.lunch_dining, Color(0xFFB71C1C), Color(0xFFFFEBEE));
  }
  if (c.contains('lácteo') || c.contains('lacteo') || c.contains('crema')) {
    return const CategoryStyle(
        Icons.egg_alt, Color(0xFF1565C0), Color(0xFFE3F2FD));
  }
  if (c.contains('limpieza')) {
    return const CategoryStyle(
        Icons.cleaning_services, Color(0xFF00838F), Color(0xFFE0F7FA));
  }
  if (c.contains('plástico') ||
      c.contains('plastico') ||
      c.contains('desechable')) {
    return const CategoryStyle(
        Icons.recycling, Color(0xFF455A64), Color(0xFFECEFF1));
  }
  if (c.contains('lata') || c.contains('conserva')) {
    return const CategoryStyle(
        Icons.inventory_2, Color(0xFF6D4C41), Color(0xFFEFEBE9));
  }
  if (c.contains('gelatina') || c.contains('postre')) {
    return const CategoryStyle(
        Icons.icecream, Color(0xFFAD1457), Color(0xFFFCE4EC));
  }
  if (c.contains('dulce') || c.contains('botana')) {
    return const CategoryStyle(
        Icons.cookie, Color(0xFFEF6C00), Color(0xFFFFF3E0));
  }
  if (c.contains('pasta') || c.contains('sopa')) {
    return const CategoryStyle(
        Icons.ramen_dining, Color(0xFFF9A825), Color(0xFFFFFDE7));
  }
  if (c.contains('condimento') || c.contains('salsa')) {
    return const CategoryStyle(
        Icons.soup_kitchen, Color(0xFFD84315), Color(0xFFFBE9E7));
  }
  if (c.contains('especia')) {
    return const CategoryStyle(
        Icons.spa, Color(0xFF558B2F), Color(0xFFF1F8E9));
  }
  if (c.contains('refresco') || c.contains('bebida') || c.contains('jugo')) {
    return const CategoryStyle(
        Icons.local_drink, Color(0xFF6A1B9A), Color(0xFFF3E5F5));
  }
  if (c.contains('abarrote')) {
    return const CategoryStyle(
        Icons.shopping_basket, Color(0xFF2E7D32), Color(0xFFE8F5E9));
  }
  return const CategoryStyle(
      Icons.storefront, Color(0xFF37474F), Color(0xFFECEFF1));
}
