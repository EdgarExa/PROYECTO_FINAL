import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'catalog_screen.dart';
import 'profile_screen.dart';

/// Contenedor principal con la navegación entre Tienda, Carrito y Perfil.
///
/// En teléfono usa una barra inferior y en pantallas anchas un menú lateral.
///
/// Usa IndexedStack para conservar el estado de cada pestaña (por ejemplo, el
/// texto de búsqueda y el desplazamiento del catálogo) al cambiar de una a otra.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _indice = 0;

  static const List<Widget> _pantallas = [
    CatalogScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  /// Icono del carrito con la cantidad de artículos como globo.
  Widget _iconoCarrito(int articulos, {required bool seleccionado}) {
    return Badge(
      label: Text('$articulos'),
      isLabelVisible: articulos > 0,
      child: Icon(
        seleccionado ? Icons.shopping_cart : Icons.shopping_cart_outlined,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // select: solo se reconstruye cuando cambia el total de artículos.
    final articulos =
        context.select<CartProvider, int>((c) => c.totalArticulos);
    final contenido = IndexedStack(index: _indice, children: _pantallas);

    // Diseño responsivo: en pantallas anchas (laptop, tableta) se usa un menú
    // lateral; en teléfono, la barra de navegación inferior.
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppConstants.anchoMenuLateral) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _indice,
                  onDestinationSelected: (i) => setState(() => _indice = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    const NavigationRailDestination(
                      icon: Icon(Icons.storefront_outlined),
                      selectedIcon: Icon(Icons.storefront),
                      label: Text('Tienda'),
                    ),
                    NavigationRailDestination(
                      icon: _iconoCarrito(articulos, seleccionado: false),
                      selectedIcon: _iconoCarrito(articulos, seleccionado: true),
                      label: const Text('Carrito'),
                    ),
                    const NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: Text('Perfil'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: contenido),
              ],
            ),
          );
        }

        return Scaffold(
          body: contenido,
          bottomNavigationBar: NavigationBar(
            selectedIndex: _indice,
            onDestinationSelected: (i) => setState(() => _indice = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.storefront_outlined),
                selectedIcon: Icon(Icons.storefront),
                label: 'Tienda',
              ),
              NavigationDestination(
                icon: _iconoCarrito(articulos, seleccionado: false),
                selectedIcon: _iconoCarrito(articulos, seleccionado: true),
                label: 'Carrito',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
          ),
        );
      },
    );
  }
}
