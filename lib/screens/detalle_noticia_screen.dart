import 'package:flutter/material.dart';
import '../models/noticia.dart';

/// PRÁCTICA 9: Pantalla que RECIBE parámetros por constructor
/// y DEVUELVE un resultado con Navigator.pop(context, valor).
class DetalleNoticiaScreen extends StatefulWidget {
  final Noticia noticia;
  final bool esFavorita;

  const DetalleNoticiaScreen({
    super.key,
    required this.noticia,
    required this.esFavorita,
  });

  @override
  State<DetalleNoticiaScreen> createState() => _DetalleNoticiaScreenState();
}

class _DetalleNoticiaScreenState extends State<DetalleNoticiaScreen> {
  late bool _favorita;

  @override
  void initState() {
    super.initState();
    _favorita = widget.esFavorita;
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.noticia;
    return PopScope(
      canPop: false,
      // Al regresar (flecha o botón atrás) se devuelve si es favorita
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) Navigator.pop(context, _favorita);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Detalle'),
          actions: [
            IconButton(
              icon: Icon(_favorita ? Icons.star : Icons.star_border,
                  color: _favorita ? Colors.amber : null),
              onPressed: () => setState(() => _favorita = !_favorita),
            ),
          ],
        ),
        body: ListView(
          children: [
            if (n.imagen.isNotEmpty)
              Image.network(n.imagen,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => const SizedBox(height: 0)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.titulo,
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Chip(label: Text('${n.fuente} · ${n.fecha}')),
                  const SizedBox(height: 16),
                  Text(n.resumen,
                      style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  Text('ID recibido por parámetro: ${n.id}',
                      style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Regresar con resultado'),
                    onPressed: () => Navigator.pop(context, _favorita),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
