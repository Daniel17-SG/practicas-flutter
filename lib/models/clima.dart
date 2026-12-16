/// Modelo con los datos del clima que devuelve Open-Meteo.
class Clima {
  final double temperatura;
  final int humedad;
  final double viento;
  final int codigo;

  Clima({
    required this.temperatura,
    required this.humedad,
    required this.viento,
    required this.codigo,
  });

  factory Clima.fromJson(Map<String, dynamic> json) {
    final actual = json['current'];
    return Clima(
      temperatura: (actual['temperature_2m'] as num).toDouble(),
      humedad: (actual['relative_humidity_2m'] as num).toInt(),
      viento: (actual['wind_speed_10m'] as num).toDouble(),
      codigo: (actual['weather_code'] as num).toInt(),
    );
  }

  /// Traduce el código WMO a texto en español.
  String get descripcion {
    if (codigo == 0) return 'Despejado';
    if (codigo <= 3) return 'Parcialmente nublado';
    if (codigo <= 48) return 'Niebla';
    if (codigo <= 67) return 'Lluvia';
    if (codigo <= 77) return 'Nieve';
    if (codigo <= 82) return 'Chubascos';
    return 'Tormenta';
  }

  String get emoji {
    if (codigo == 0) return '☀️';
    if (codigo <= 3) return '⛅';
    if (codigo <= 48) return '🌫️';
    if (codigo <= 67) return '🌧️';
    if (codigo <= 77) return '❄️';
    if (codigo <= 82) return '🌦️';
    return '⛈️';
  }
}
