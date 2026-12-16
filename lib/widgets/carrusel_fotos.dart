import 'dart:async';
import 'package:flutter/material.dart';

/// Carrusel de fotos con PageView, avance automático e indicadores.
/// No necesita paquetes externos.
class CarruselFotos extends StatefulWidget {
  final List<String> imagenes;
  final List<String> titulos;

  const CarruselFotos({
    super.key,
    required this.imagenes,
    required this.titulos,
  });

  @override
  State<CarruselFotos> createState() => _CarruselFotosState();
}

class _CarruselFotosState extends State<CarruselFotos> {
  final _controller = PageController(viewportFraction: 0.9);
  int _paginaActual = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Cambia de foto cada 3 segundos
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_controller.hasClients) return;
      final siguiente = (_paginaActual + 1) % widget.imagenes.length;
      _controller.animateToPage(
        siguiente,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.imagenes.length,
            onPageChanged: (i) => setState(() => _paginaActual = i),
            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        widget.imagenes[i],
                        fit: BoxFit.cover,
                        loadingBuilder: (c, child, progreso) => progreso == null
                            ? child
                            : const Center(child: CircularProgressIndicator()),
                        errorBuilder: (c, e, s) =>
                            const Center(child: Icon(Icons.broken_image, size: 48)),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          color: Colors.black45,
                          child: Text(
                            widget.titulos[i],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        // Puntitos indicadores
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.imagenes.length, (i) {
            final activo = i == _paginaActual;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: activo ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: activo
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }
}
