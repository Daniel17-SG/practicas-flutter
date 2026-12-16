import 'package:flutter/material.dart';
import '../models/noticia.dart';
import '../services/api_service.dart';
import 'detalle_noticia_screen.dart';

/// PRÁCTICA 8: Lista de noticias desde una API.
/// PRÁCTICA 9: Al tocar una noticia se pasa el objeto completo
/// a otra pantalla con Navigator.push, y se recibe un valor de regreso.
class NoticiasScreen extends StatefulWidget {
  const NoticiasScreen({super.key});

  @override
  State<NoticiasScreen> createState() => _NoticiasScreenState();
}

class _NoticiasScreenState extends State<NoticiasScreen> {
  late Future<List<Noticia>> _futuroNoticias;
  final Set<int> _favoritas = {};

  @override
  void initState() {
    super.initState();
    _futuroNoticias = ApiService.obtenerNoticias();
  }

  Future<void> _abrirDetalle(Noticia noticia) async {
    // Se ENVÍA la noticia como parámetro del constructor...
    final esFavorita = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleNoticiaScreen(
          noticia: noticia,
          esFavorita: _favoritas.contains(noticia.id),
        ),
      ),
    );

    // ...y se RECIBE un valor de regreso con Navigator.pop(context, valor)
    if (esFavorita == null) return;
    setState(() {
      esFavorita ? _favoritas.add(noticia.id) : _favoritas.remove(noticia.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Noticias (API)'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('⭐ ${_favoritas.length}'),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<Noticia>>(
        future: _futuroNoticias,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('⚠️ ${snapshot.error}'));
          }
          final noticias = snapshot.data!;
          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _futuroNoticias = ApiService.obtenerNoticias());
              await _futuroNoticias;
            },
            child: ListView.builder(
              itemCount: noticias.length,
              itemBuilder: (context, i) {
                final n = noticias[i];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        n.imagen,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) =>
                            const Icon(Icons.image_not_supported, size: 40),
                      ),
                    ),
                    title: Text(n.titulo,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text('${n.fuente} · ${n.fecha}'),
                    trailing: _favoritas.contains(n.id)
                        ? const Icon(Icons.star, color: Colors.amber)
                        : null,
                    onTap: () => _abrirDetalle(n),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
