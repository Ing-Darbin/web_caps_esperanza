import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class ServiciosPage extends StatelessWidget {
  const ServiciosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Servicios'),
      endDrawer: const AppDrawer(currentPageTitle: 'Servicios'),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            color: const Color(0xFF826b48), // Fondo oscuro
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20.0),
                Image.asset(
                  'assets/images/servicios que ofrecemos.png',
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder:
                      (context, error, stackTrace) => const Center(
                        child: Text(
                          'Error al cargar imagen principal',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                ),
                const SizedBox(height: 20.0),
                Text(
                  'LISTA DE LOS SERVICIO QUE BRINDAMOS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Acceso al agua potable de calidad.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 30.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    spacing: 20.0,
                    runSpacing: 20.0,
                    children: const [
                      _ServiceCard(
                        imagePath: 'assets/images/abastecimiento.png',
                        title: 'Abastecimiento diario',
                        description:
                            'Brindamos 13 horas continua de agua potable para los sectores que abastecemos.',
                      ),
                      _ServiceCard(
                        imagePath: 'assets/images/reparaciones.png',
                        title: 'Reparaciones',
                        description:
                            'Diagnóstico y soluciones rápidas de fugas y fallas en la red.',
                      ),
                      _ServiceCard(
                        imagePath: 'assets/images/conecciones.png',
                        title: 'Instalaciones nuevas',
                        description:
                            'Conexiones de nuevos usuarios para beneficiar a familias con el vital líquido.',
                      ),
                      _ServiceCard(
                        imagePath: 'assets/images/reconecciones.png',
                        title: 'Reconexiones',
                        description:
                            'Reactivación del servicio suspendido por solicitud del usuario o falta de pago.',
                      ),
                      _ServiceCard(
                        imagePath: 'assets/images/mantenimiento.png',
                        title: 'Mantenimiento',
                        description:
                            'Limpieza, revisión y mejoras de todo lo que es tuberías y tanques.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      Text(
                        'Atención personalizada',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        'Horario de atención: de lunes a viernes de 8:00-11:30 am y 2:00-6:00 pm\ny también a través de nuestra línea de WhatsApp: 7827-9681',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40.0),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppFooter(),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const _ServiceCard({
    required this.imagePath,
    required this.title,
    required this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 360.0, // Altura de la tarjeta aumentada
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF00695C),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            height: 170, // Altura de la imagen aumentada ligeramente
            fit: BoxFit.contain,
            errorBuilder:
                (context, error, stackTrace) => const Center(
                  child: Icon(
                    Icons.broken_image,
                    color: Colors.white70,
                    size: 50,
                  ),
                ),
          ),
          const SizedBox(height: 12.0),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
