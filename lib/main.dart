import 'package:flutter/material.dart';
import 'pages/inicio.dart'; // Asegúrate de importar tu página principal

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caps Fe y Esperanza',
      home: const InicioPage(), // Cambia aquí a tu página principal
      debugShowCheckedModeBanner: false,
    );
  }
}
