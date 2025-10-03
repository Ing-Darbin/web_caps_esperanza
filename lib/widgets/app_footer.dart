import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 26.0),
      child: Column(
        mainAxisSize:
            MainAxisSize
                .min, // Para que el footer no ocupe toda la altura si está en un Column
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Wrap(
            // Usamos Wrap para manejar múltiples ítems de contacto y que se centren
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12.0, // Espacio horizontal entre ítems
            runSpacing: 8.0, // Espacio vertical si los ítems se envuelven
            children: [
              const Icon(Icons.access_time, color: Colors.white, size: 28),
              const SizedBox(width: 4),
              const Text(
                'L-V: 8:00-11:30 am, 2:00-6:00 pm',
                style: TextStyle(color: Colors.white, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(width: 10), // Espaciador visual
              Image.asset('assets/images/whatsapp.png', height: 28, width: 28),
              const SizedBox(width: 4),
              const Text(
                '7827-9681',
                style: TextStyle(color: Colors.white, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(width: 10), // Espaciador visual
              const Icon(Icons.facebook, color: Colors.blueAccent, size: 28),
              const SizedBox(width: 4),
              const Text(
                'Caps Esperanza',
                style: TextStyle(color: Colors.white, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(width: 10), // Espaciador visual
              Image.asset(
                'assets/images/correo.png',
                width: 28, // Ajustado para consistencia
                height: 28, // Ajustado para consistencia
              ),
              const SizedBox(width: 4),
              const Text(
                'feyesperanzacaps53@gmail.com',
                style: TextStyle(color: Colors.white, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '© ${DateTime.now().year} Caps Fe y Esperanza, ¡todo los derechos reservados y los izquierdos también!',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
