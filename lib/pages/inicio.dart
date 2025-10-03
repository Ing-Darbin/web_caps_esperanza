import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/pages/servicios.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Inicio'),
      endDrawer: const AppDrawer(currentPageTitle: 'Inicio'),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/fondo.png', fit: BoxFit.cover),
          Container(color: const Color.fromRGBO(0, 0, 0, 0.3)),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'BIENVENIDOS A\nCAPS FE Y ESPERANZA',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 58,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF05ACBE),
                          shadows: const [
                            Shadow(
                              blurRadius: 6,
                              color: Colors.black,
                              offset: Offset(3, 3),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                      const Text(
                        '“Con cada gota de agua, sembramos esperanza.”',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDF7E23),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        onPressed: () {
                          final currentRoute = ModalRoute.of(context);
                          bool isSameRoute = false;
                          if (currentRoute?.settings.name != null) {
                            isSameRoute =
                                currentRoute!.settings.name ==
                                const ServiciosPage().runtimeType.toString();
                          } else if (currentRoute is MaterialPageRoute &&
                              currentRoute.builder(context).runtimeType ==
                                  const ServiciosPage().runtimeType) {
                            isSameRoute = true;
                          }
                          if (!isSameRoute) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ServiciosPage(),
                                settings: RouteSettings(
                                  name:
                                      const ServiciosPage().runtimeType
                                          .toString(),
                                ),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          'Conoce Nuestros Servicios',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32.0),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 32.0,
                    horizontal: 16.0,
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: const [
                      _InfoCard(
                        imagePath: 'assets/images/sectores atendido.png',
                        title: 'Sectores atendidos',
                        description:
                            'Presencia activa en\n9 sectores distribuidos en la comunidad',
                        color: Color(0xFFFFFFFF),
                      ),
                      _InfoCard(
                        imagePath: 'assets/images/reparaciones.png',
                        title: 'Reparaciones',
                        description:
                            'Confiabilidad en soluciones rápidas de fugas y fallas en la red',
                        color: Color(0xFFFFFFFF),
                      ),
                      _InfoCard(
                        imagePath: 'assets/images/abastecimiento.png',
                        title: 'Abastecimiento diario',
                        description:
                            'Distribuimos el agua por 13 horas continuas hacia todos los sectores de nuestra  comunidad.',
                        color: Color(0xFFFFFFFF),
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

class _InfoCard extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final String title;
  final String description;
  final Color color;

  const _InfoCard({
    this.icon,
    this.imagePath,
    required this.title,
    required this.description,
    required this.color,
    super.key,
  }) : assert(icon != null || imagePath != null);

  @override
  Widget build(BuildContext context) {
    Widget displayWidget;
    if (imagePath != null) {
      displayWidget = Image.asset(
        imagePath!,
        width: 170, // Aumentado
        height: 170, // Aumentado
        fit: BoxFit.contain,
      );
    } else if (icon != null) {
      displayWidget = Icon(icon!, size: 80, color: color); // Aumentado
    } else {
      displayWidget = const SizedBox(width: 170, height: 170); // Aumentado
    }

    return Container(
      width: 320, // Aumentado
      padding: const EdgeInsets.all(20), // Aumentado
      decoration: BoxDecoration(
        color: Colors.lightGreen[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          displayWidget,
          const SizedBox(height: 20), // Aumentado
          Text(
            title,
            style: TextStyle(
              fontSize: 22, // Aumentado
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12), // Aumentado
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 16,
            ), // fontSize añadido
          ),
        ],
      ),
    );
  }
}
