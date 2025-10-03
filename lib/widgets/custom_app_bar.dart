import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/widgets/nav_button.dart';
import 'package:web_caps_esperanza/pages/inicio.dart';
import 'package:web_caps_esperanza/pages/acerca_de.dart';
import 'package:web_caps_esperanza/pages/servicios.dart';
import 'package:web_caps_esperanza/pages/sectores.dart';
import 'package:web_caps_esperanza/pages/blog.dart';
import 'package:web_caps_esperanza/pages/contacto.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String currentPageTitle;

  const CustomAppBar({super.key, required this.currentPageTitle});

  void _navigateTo(BuildContext context, Widget page) {
    final currentRoute = ModalRoute.of(context);
    bool isSameRoute = false;

    if (currentRoute?.settings.name != null) {
      isSameRoute = currentRoute!.settings.name == page.runtimeType.toString();
    } else if (currentRoute is MaterialPageRoute &&
        currentRoute.builder(context).runtimeType == page.runtimeType) {
      isSameRoute = true;
    }

    if (!isSameRoute) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => page,
          settings: RouteSettings(name: page.runtimeType.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        bool isWideScreen =
            constraints.maxWidth > 800; // Breakpoint para responsividad

        List<Widget> wideScreenNavActions = [
          NavButton(
            'Inicio',
            selected: currentPageTitle == 'Inicio',
            onPressed: () => _navigateTo(context, const InicioPage()),
          ),
          NavButton(
            'Servicios',
            selected: currentPageTitle == 'Servicios',
            onPressed: () => _navigateTo(context, const ServiciosPage()),
          ),
          NavButton(
            'Sectores',
            selected: currentPageTitle == 'Sectores',
            onPressed: () => _navigateTo(context, const SectoresPage()),
          ),
          NavButton(
            'Blog',
            selected: currentPageTitle == 'Blog',
            onPressed: () => _navigateTo(context, const BlogPage()),
          ),
          NavButton(
            'Acerca de',
            selected: currentPageTitle == 'Acerca de',
            onPressed: () => _navigateTo(context, const AcercaDePage()),
          ),
          NavButton(
            'Contacto',
            selected: currentPageTitle == 'Contacto',
            onPressed: () => _navigateTo(context, const ContactoPage()),
          ),
          const SizedBox(width: 8),
          Image.asset('assets/images/busqueda.png', height: 32, width: 32),
        ];

        return Container(
          color: const Color(0xFF424242), // GRIS OSCURO SÓLIDO
          padding: EdgeInsets.symmetric(
            horizontal: isWideScreen ? 32 : 16,
            vertical: 10,
          ),
          child: Row(
            children: [
              Image.asset('assets/images/logo.png', height: 48),
              const SizedBox(width: 12),
              const Text(
                'CAPS \n FE Y ESPERANZA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(), // Empuja los elementos siguientes a la derecha
              if (isWideScreen)
                ...wideScreenNavActions // Muestra los botones de navegación y búsqueda en pantalla ancha
              else
                Row(
                  // En pantalla estrecha, muestra el icono de búsqueda y el menú hamburguesa a la derecha
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/busqueda.png',
                      height: 32,
                      width: 32,
                    ),
                    const SizedBox(width: 0),
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      tooltip: 'Abrir menú de navegación',
                      onPressed: () {
                        Scaffold.of(
                          context,
                        ).openEndDrawer(); // Cambiado para abrir desde la derecha
                      },
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}
