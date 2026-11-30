import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import 'product_image.dart';

/// Fila del carrito con controles para cambiar la cantidad o quitar el producto.
/// Deslizar hacia la izquierda también elimina la línea, con opción de deshacer.
class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final carrito = context.read<CartProvider>();
    final producto = item.product;
    final tema = Theme.of(context);

    return Dismissible(
      key: ValueKey('carrito-${producto.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        color: tema.colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: tema.colorScheme.onError),
      ),
      onDismissed: (_) {
        final cantidad = item.quantity;
        carrito.eliminar(producto.id);
        // Aviso con opción de deshacer por si se deslizó sin querer.
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(
            content: Text('Se quitó ${producto.title} del carrito'),
            action: SnackBarAction(
              label: 'Deshacer',
              onPressed: () => carrito.agregar(producto, cantidad: cantidad),
            ),
          ));
      },
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: SizedBox(
          width: 56,
          height: 56,
          child: ProductImage(
            url: producto.thumbnail,
            categoria: producto.category,
          ),
        ),
        title: Text(producto.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        isThreeLine: true,
        subtitle: Text(
          '${formatearPrecio(producto.precioFinal)} c/u\n'
          'Subtotal: ${formatearPrecio(item.subtotal)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Quitar una pieza',
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => carrito.decrementar(producto.id),
            ),
            Text('${item.quantity}', style: tema.textTheme.titleMedium),
            IconButton(
              tooltip: 'Agregar una pieza',
              icon: const Icon(Icons.add_circle_outline),
              onPressed: item.quantity < producto.stock
                  ? () => carrito.incrementar(producto.id)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
