import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/pages/inicio.dart';
import 'package:web_caps_esperanza/pages/acerca_de.dart';
import 'package:web_caps_esperanza/pages/servicios.dart';
import 'package:web_caps_esperanza/pages/sectores.dart';
import 'package:web_caps_esperanza/pages/blog.dart';
import 'package:web_caps_esperanza/pages/contacto.dart';

class AppDrawer extends StatelessWidget {
  final String currentPageTitle;

  const AppDrawer({super.key, required this.currentPageTitle});

  void _navigateTo(BuildContext context, Widget page, String pageTitle) {
    final navigator = Navigator.of(context);

    // TEMPORALMENTE COMENTADO PARA DIAGNÓSTICO:
    // navigator.pop();

    // Intenta la navegación.
    Future.delayed(Duration.zero, () {
      navigator.pushReplacement(
        MaterialPageRoute(
          builder: (context) => page,
          settings: RouteSettings(name: page.runtimeType.toString()),
        ),
      );
    });
  }

  Widget _buildDrawerItem(
    BuildContext context,
    String title,
    Widget page,
    IconData icon,
  ) {
    final bool isSelected = currentPageTitle == title;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
        ),
      ),
      tileColor: isSelected ? Colors.grey[300] : null,
      onTap: () => _navigateTo(context, page, title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250, // Ancho del Drawer ajustado
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromRGBO(
                  0,
                  0,
                  0,
                  0.7,
                ), // Mismo color que AppBar
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 40,
                  ), // Logo más pequeño
                  const SizedBox(width: 10),
                  const Text(
                    'CAPS\nFe y Esperanza',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(context, 'Inicio', const InicioPage(), Icons.home),
            _buildDrawerItem(
              context,
              'Servicios',
              const ServiciosPage(),
              Icons.build_circle,
            ),
            _buildDrawerItem(
              context,
              'Sectores',
              const SectoresPage(),
              Icons.location_city,
            ),
            _buildDrawerItem(context, 'Blog', const BlogPage(), Icons.article),
            _buildDrawerItem(
              context,
              'Acerca de',
              const AcercaDePage(),
              Icons.info,
            ),
            _buildDrawerItem(
              context,
              'Contacto',
              const ContactoPage(),
              Icons.contact_mail,
            ),
          ],
        ),
      ),
    );
  }
}
