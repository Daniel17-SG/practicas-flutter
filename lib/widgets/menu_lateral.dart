import 'package:flutter/material.dart';

/// Menú hamburguesa (Drawer) compartido por toda la app.
class MenuLateral extends StatelessWidget {
  final String usuario;
  final DateTime horaIngreso;

  const MenuLateral({
    super.key,
    required this.usuario,
    required this.horaIngreso,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario),
            accountEmail: Text('$usuario@tecnologico.mx'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                usuario[0].toUpperCase(),
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Inicio'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.cloud),
            title: const Text('Clima (Práctica 8)'),
            onTap: () {
              Navigator.pop(context); // cierra el menú
              Navigator.pushNamed(context, '/clima');
            },
          ),
          ListTile(
            leading: const Icon(Icons.newspaper),
            title: const Text('Noticias (Prácticas 8 y 9)'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/noticias');
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Mi perfil (Práctica 9)'),
            onTap: () {
              Navigator.pop(context);
              // PRÁCTICA 9: varios parámetros con un Map
              Navigator.pushNamed(
                context,
                '/perfil',
                arguments: {
                  'usuario': usuario,
                  'horaIngreso': horaIngreso,
                },
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Cerrar sesión'),
            onTap: () {
              // Borra todo el historial y regresa al login
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false);
            },
          ),
        ],
      ),
    );
  }
}
