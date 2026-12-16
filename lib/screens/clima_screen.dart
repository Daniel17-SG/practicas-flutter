import 'package:flutter/material.dart';
import '../models/clima.dart';
import '../services/api_service.dart';

/// PRÁCTICA 8: Muestra el clima consumiendo una API.
class ClimaScreen extends StatefulWidget {
  const ClimaScreen({super.key});

  @override
  State<ClimaScreen> createState() => _ClimaScreenState();
}

class _ClimaScreenState extends State<ClimaScreen> {
  // Ciudades para elegir (nombre, latitud, longitud)
  final _ciudades = const {
    'Iztapalapa, CDMX': [19.35, -99.06],
    'Guadalajara': [20.67, -103.35],
    'Monterrey': [25.69, -100.32],
    'Cancún': [21.16, -86.85],
  };

  String _ciudad = 'Iztapalapa, CDMX';
  late Future<Clima> _futuroClima;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  void _cargar() {
    final coords = _ciudades[_ciudad]!;
    _futuroClima = ApiService.obtenerClima(lat: coords[0], lon: coords[1]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clima (API)')),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(_cargar);
          await _futuroClima;
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              value: _ciudad,
              decoration: const InputDecoration(
                labelText: 'Ciudad',
                border: OutlineInputBorder(),
              ),
              items: _ciudades.keys
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (c) {
                setState(() {
                  _ciudad = c!;
                  _cargar();
                });
              },
            ),
            const SizedBox(height: 24),
            FutureBuilder<Clima>(
              future: _futuroClima,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(48),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Text('⚠️ ${snapshot.error}',
                        textAlign: TextAlign.center),
                  );
                }
                final clima = snapshot.data!;
                return Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(clima.emoji, style: const TextStyle(fontSize: 72)),
                        Text(
                          '${clima.temperatura.toStringAsFixed(1)} °C',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(clima.descripcion,
                            style: Theme.of(context).textTheme.titleMedium),
                        const Divider(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _Dato(Icons.water_drop, 'Humedad',
                                '${clima.humedad}%'),
                            _Dato(Icons.air, 'Viento',
                                '${clima.viento} km/h'),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final IconData icono;
  final String etiqueta;
  final String valor;
  const _Dato(this.icono, this.etiqueta, this.valor);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icono, color: Theme.of(context).colorScheme.primary),
        Text(etiqueta),
        Text(valor, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
