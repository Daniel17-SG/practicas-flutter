import 'package:flutter/material.dart';
import '../widgets/menu_lateral.dart';
import '../widgets/carrusel_fotos.dart';

/// Pantalla principal: recibe el usuario desde el Login (Práctica 9),
/// muestra el carrusel y accesos a las demás prácticas (Práctica 10).
class HomeScreen extends StatefulWidget {
  final String usuario;

  const HomeScreen({super.key, required this.usuario});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DateTime _horaIngreso = DateTime.now();

  static const _fotos = [
    'https://picsum.photos/id/1015/800/400',
    'https://picsum.photos/id/1018/800/400',
    'https://picsum.photos/id/1039/800/400',
    'https://picsum.photos/id/1043/800/400',
  ];

  static const _titulos = [
    'Río entre montañas',
    'Paisaje verde',
    'Cascada',
    'Bosque',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        // El ícono de hamburguesa aparece solo al tener un drawer
      ),
      drawer: MenuLateral(usuario: widget.usuario, horaIngreso: _horaIngreso),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '¡Hola, ${widget.usuario}! 👋',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 16),
          const CarruselFotos(imagenes: _fotos, titulos: _titulos),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('Prácticas',
                style: Theme.of(context).textTheme.titleLarge),
          ),
          _TarjetaPractica(
            icono: Icons.cloud,
            titulo: 'Práctica 8: Clima',
            subtitulo: 'Consumir la API de Open-Meteo',
            onTap: () => Navigator.pushNamed(context, '/clima'),
          ),
          _TarjetaPractica(
            icono: Icons.newspaper,
            titulo: 'Práctica 8 y 9: Noticias',
            subtitulo: 'API de noticias + Navigator con parámetros',
            onTap: () => Navigator.pushNamed(context, '/noticias'),
          ),
          _TarjetaPractica(
            icono: Icons.person,
            titulo: 'Práctica 9: Perfil',
            subtitulo: 'Pasar varios parámetros con arguments',
            onTap: () => Navigator.pushNamed(
              context,
              '/perfil',
              arguments: {
                'usuario': widget.usuario,
                'horaIngreso': _horaIngreso,
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TarjetaPractica extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _TarjetaPractica({
    required this.icono,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icono)),
        title: Text(titulo),
        subtitle: Text(subtitulo),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
