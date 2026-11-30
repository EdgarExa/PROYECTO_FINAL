import 'package:flutter/material.dart';

import '../core/constants.dart';

/// Centra su contenido y limita su ancho.
///
/// En laptop o tableta evita que listas y textos se estiren de lado a lado
/// de la pantalla. En un teléfono no cambia nada, porque la pantalla ya es
/// más angosta que [maxWidth].
class AnchoLegible extends StatelessWidget {
  const AnchoLegible({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.anchoContenido,
  });

  final Widget child;

  /// Ancho máximo del contenido en píxeles lógicos.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
