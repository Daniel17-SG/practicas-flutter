import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/clima.dart';
import '../models/noticia.dart';

/// PRÁCTICA 8: Conexión a APIs públicas (no necesitan API key).
class ApiService {
  /// Clima actual con Open-Meteo. Por defecto: Iztapalapa, CDMX.
  static Future<Clima> obtenerClima({
    double lat = 19.35,
    double lon = -99.06,
  }) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code'
      '&timezone=auto',
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      return Clima.fromJson(jsonDecode(respuesta.body));
    } else {
      throw Exception('Error al obtener el clima (${respuesta.statusCode})');
    }
  }

  /// Últimas noticias de Spaceflight News API.
  static Future<List<Noticia>> obtenerNoticias() async {
    final url = Uri.parse(
        'https://api.spaceflightnewsapi.net/v4/articles/?limit=15');

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      final List lista = datos['results'];
      return lista.map((e) => Noticia.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener noticias (${respuesta.statusCode})');
    }
  }
}
