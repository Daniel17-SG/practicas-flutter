import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/clima_screen.dart';
import 'screens/noticias_screen.dart';
import 'screens/perfil_screen.dart';

/// PRÁCTICA 10: Unir todas las prácticas en una sola APP.
/// Aquí se registran todas las pantallas como rutas con nombre.
void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prácticas Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/clima': (context) => const ClimaScreen(),
        '/noticias': (context) => const NoticiasScreen(),
      },
      // Rutas que RECIBEN parámetros (Práctica 9)
      onGenerateRoute: (settings) {
        if (settings.name == '/home') {
          final usuario = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => HomeScreen(usuario: usuario),
          );
        }
        if (settings.name == '/perfil') {
          final datos = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => PerfilScreen(
              usuario: datos['usuario'],
              horaIngreso: datos['horaIngreso'],
            ),
          );
        }
        return null;
      },
    );
  }
}
