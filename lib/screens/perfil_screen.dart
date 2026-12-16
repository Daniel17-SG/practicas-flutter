import 'package:flutter/material.dart';

/// PRÁCTICA 9: Pantalla que recibe VARIOS parámetros
/// mediante rutas con nombre (pushNamed + arguments).
class PerfilScreen extends StatelessWidget {
  final String usuario;
  final DateTime horaIngreso;

  const PerfilScreen({
    super.key,
    required this.usuario,
    required this.horaIngreso,
  });

  @override
  Widget build(BuildContext context) {
    final hora =
        '${horaIngreso.hour.toString().padLeft(2, '0')}:${horaIngreso.minute.toString().padLeft(2, '0')}';
    final minutos = DateTime.now().difference(horaIngreso).inMinutes;

    return Scaffold(
      appBar: AppBar(title: const Text('Mi perfil')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              child: Text(usuario[0].toUpperCase(),
                  style: const TextStyle(fontSize: 40)),
            ),
            const SizedBox(height: 16),
            Text(usuario, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('Usuario (parámetro 1)'),
                    subtitle: Text(usuario),
                  ),
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Hora de ingreso (parámetro 2)'),
                    subtitle: Text(hora),
                  ),
                  ListTile(
                    leading: const Icon(Icons.timer),
                    title: const Text('Tiempo en la app'),
                    subtitle: Text('$minutos minuto(s)'),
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
