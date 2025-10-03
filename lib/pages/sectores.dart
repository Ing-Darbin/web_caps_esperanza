import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class SectoresPage extends StatelessWidget {
  const SectoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double textHorizontalPadding =
        screenWidth > 900 ? (screenWidth - 960) / 2 : 40.0;
    const double imageSidePadding = 15.0; // Padding lateral para la imagen

    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Sectores'),
      endDrawer: const AppDrawer(currentPageTitle: 'Sectores'),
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
                const SizedBox(height: 70.0),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: textHorizontalPadding,
                  ),
                  child: Text(
                    'Nuestra cobertura: Sectores Atendidos por\nCAPS Fe y Esperanza',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 46,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                      shadows: [
                        Shadow(
                          blurRadius: 1,
                          color: Colors.black.withOpacity(0.50),
                          offset: const Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: textHorizontalPadding,
                  ),
                  child: Text(
                    'En CAPS Fe y Esperanza, estamos comprometidos a garantizar el acceso continuo a agua potable en la comunidad de Las Mercedes y sus alrededores. Atendemos activamente a 9 sectores clave, asegurando un servicio confiable para cada hogar. A continuación, puedes visualizar y consultar los sectores que cubrimos.',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.5,
                      // height: 1.5, // Eliminado para reducir posible espacio de la caja de texto
                    ),
                  ),
                ),
                // No hay SizedBox explícito aquí entre el texto y la imagen/padding de imagen
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: imageSidePadding,
                  ),
                  child: Image.asset(
                    'assets/images/lista-sectores.png',
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                    height: 500.0,
                    errorBuilder:
                        (context, error, stackTrace) => const Center(
                          child: Text(
                            'Error al cargar la imagen (lista-sectores.png).',
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                            ),
                          ),
                        ),
                  ),
                ),
                const SizedBox(height: 100.0),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppFooter(),
    );
  }
}
