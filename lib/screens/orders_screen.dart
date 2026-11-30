import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../providers/auth_provider.dart';
import '../providers/orders_provider.dart';
import '../widgets/ancho_legible.dart';

/// Historial de pedidos del usuario (`GET /api/pedidos`).
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _cargar());
  }

  Future<void> _cargar() async {
    if (!mounted) return;
    final token = context.read<AuthProvider>().token ?? '';
    await context.read<OrdersProvider>().cargarPedidos(token);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrdersProvider>();
    final tema = Theme.of(context);

    Widget cuerpo;
    if (provider.cargando && provider.pedidos.isEmpty) {
      cuerpo = const Center(child: CircularProgressIndicator());
    } else if (provider.error != null && provider.pedidos.isEmpty) {
      cuerpo = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off, size: 56),
              const SizedBox(height: 12),
              Text(provider.error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _cargar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    } else if (provider.pedidos.isEmpty) {
      cuerpo = const Center(child: Text('Todavía no has hecho pedidos'));
    } else {
      cuerpo = RefreshIndicator(
        onRefresh: _cargar,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          itemCount: provider.pedidos.length,
          itemBuilder: (_, i) {
            final pedido = provider.pedidos[i];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: tema.colorScheme.primaryContainer,
                  child: Icon(Icons.receipt_long,
                      color: tema.colorScheme.onPrimaryContainer),
                ),
                title: Text(pedido.folio),
                subtitle: Text(
                  '${formatearFecha(pedido.fecha)}\n'
                  '${pedido.articulos} artículos  |  ${pedido.estado}',
                ),
                isThreeLine: true,
                trailing: Text(
                  formatearPrecio(pedido.total),
                  style: tema.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: tema.colorScheme.primary,
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Mis pedidos')),
      body: AnchoLegible(child: cuerpo),
    );
  }
}
