/// Modelo de una noticia de la Spaceflight News API.
class Noticia {
  final int id;
  final String titulo;
  final String resumen;
  final String imagen;
  final String fuente;
  final String fecha;
  final String url;

  Noticia({
    required this.id,
    required this.titulo,
    required this.resumen,
    required this.imagen,
    required this.fuente,
    required this.fecha,
    required this.url,
  });

  factory Noticia.fromJson(Map<String, dynamic> json) {
    return Noticia(
      id: json['id'] ?? 0,
      titulo: json['title'] ?? 'Sin título',
      resumen: json['summary'] ?? '',
      imagen: json['image_url'] ?? '',
      fuente: json['news_site'] ?? '',
      fecha: (json['published_at'] ?? '').toString().split('T').first,
      url: json['url'] ?? '',
    );
  }
}
