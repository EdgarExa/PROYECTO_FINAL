import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_final/core/formatters.dart';
import 'package:proyecto_final/providers/product_provider.dart';
import 'package:proyecto_final/services/api_service.dart';

void main() {
  group('formatearPrecio', () {
    test('usa formato de moneda mexicana con dos decimales', () {
      expect(formatearPrecio(26.5), r'$26.50');
      expect(formatearPrecio(1234.5), r'$1,234.50');
    });

    test('muestra cero correctamente', () {
      expect(formatearPrecio(0), r'$0.00');
    });
  });

  group('capitalizar', () {
    test('pone en mayúscula la primera letra', () {
      expect(capitalizar('bebidas y jugos'), 'Bebidas y jugos');
    });

    test('no falla con texto vacío', () {
      expect(capitalizar(''), '');
    });
  });

  group('ProductProvider filtros', () {
    test('limpiarFiltros quita la búsqueda y la categoría', () {
      final provider = ProductProvider(ApiService());

      expect(provider.hayFiltros, isFalse);

      provider.establecerBusqueda('arroz');
      provider.seleccionarEtiqueta('Abarrotes básicos');
      expect(provider.hayFiltros, isTrue);
      expect(provider.etiquetaSeleccionada, 'Abarrotes básicos');

      provider.limpiarFiltros();
      expect(provider.hayFiltros, isFalse);
      expect(provider.etiquetaSeleccionada, isNull);
    });
  });
}
