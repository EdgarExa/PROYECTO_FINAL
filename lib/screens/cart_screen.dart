import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';
import '../providers/product_provider.dart';
import '../widgets/ancho_legible.dart';
import '../widgets/cart_item_tile.dart';

/// Carrito de compras: lista de líneas, total y confirmación del pedido.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  /// Pide confirmación, registra el pedido en el servidor (SQL Server) y
  /// vacía el carrito.
  Future<void> _confirmarPedido(BuildContext context) async {
    final carrito = context.read<CartProvider>();
    final auth = context.read<AuthProvider>();
    final pedidos = context.read<OrdersProvider>();
    final productos = context.read<ProductProvider>();
    final mensajero = ScaffoldMessenger.of(context);

    final total = carrito.total;
    final articulos = carrito.totalArticulos;

    final confirmado = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar pedido'),
        content: Text(
            '$articulos artículos por un total de ${formatearPrecio(total)}.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );

    if (confirmado != true || !context.mounted) return;

    final pedido = await pedidos.crearPedido(auth.token ?? '', carrito.items);
    if (!context.mounted) return;

    if (pedido == null) {
      mensajero.showSnackBar(SnackBar(
        content: Text(pedidos.error ?? 'No se pudo registrar el pedido.'),
      ));
      // Si el token ya no sirve, se pide iniciar sesión otra vez.
      if (pedidos.sesionExpirada) await auth.cerrarSesion();
      // Si faltaron existencias, se actualiza el catálogo para ver el stock real.
      productos.cargarProductos();
      return;
    }

    carrito.vaciar();
    productos.cargarProductos(); // refleja las existencias descontadas

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Icon(Icons.check_circle, size: 48, color: Theme.of(ctx).colorScheme.primary),
        title: const Text('Pedido registrado'),
        content: Text(
            'Tu folio es ${pedido.folio}.\nTotal: ${formatearPrecio(pedido.total)}'),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  /// Pregunta antes de vaciar el carrito para evitar borrarlo por accidente.
  Future<void> _confirmarVaciar(BuildContext context) async {
    final carrito = context.read<CartProvider>();
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Vaciar carrito'),
        content: Text(
            'Se quitarán ${carrito.totalArticulos} artículos del carrito.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Vaciar'),
          ),
        ],
      ),
    );
    if (confirmado == true) carrito.vaciar();
  }

  @override
  Widget build(BuildContext context) {
    final carrito = context.watch<CartProvider>();
    final enviando = context.select<OrdersProvider, bool>((o) => o.enviando);
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi carrito'),
        actions: [
          if (!carrito.vacio)
            IconButton(
              tooltip: 'Vaciar carrito',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () => _confirmarVaciar(context),
            ),
        ],
      ),
      body: AnchoLegible(
        child: carrito.vacio
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_cart_outlined, size: 72),
                    SizedBox(height: 12),
                    Text('Tu carrito está vacío'),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: carrito.items.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (_, i) =>
                          CartItemTile(item: carrito.items[i]),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: tema.colorScheme.surfaceContainerHighest,
                    ),
                    child: SafeArea(
                      top: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total (${carrito.totalArticulos} artículos)',
                                  style: tema.textTheme.titleMedium),
                              Text(
                                formatearPrecio(carrito.total),
                                style: tema.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: tema.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: enviando
                                  ? null
                                  : () => _confirmarPedido(context),
                              child: enviando
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    )
                                  : const Text('Confirmar pedido'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
