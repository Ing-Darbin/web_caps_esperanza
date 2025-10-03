import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class ContactoPage extends StatelessWidget {
  const ContactoPage({super.key});

  Future<void> _launchMapUrl() async {
    final Uri mapUrl = Uri.parse('https://maps.app.goo.gl/CJbiAAiJv5if6tfo6');
    if (!await launchUrl(mapUrl, mode: LaunchMode.externalApplication)) {
      debugPrint('No se pudo abrir el mapa: $mapUrl');
    }
  }

  Widget _buildContactInfoItem({
    IconData? iconData,
    String? imagePath,
    required String text,
    String? subtitle,
  }) {
    Widget iconWidget;
    const double iconSize = 36.0;

    if (imagePath != null) {
      iconWidget = Image.asset(imagePath, width: iconSize, height: iconSize);
    } else if (iconData != null) {
      Color iconColor = Colors.white;
      if (iconData == Icons.access_time) {
        iconColor = Colors.amber[400] ?? Colors.white;
      } else if (iconData == Icons.facebook) {
        iconColor = Colors.blueAccent;
      }
      iconWidget = Icon(iconData, color: iconColor, size: iconSize);
    } else {
      iconWidget = const SizedBox(width: iconSize);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment:
            subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 17,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    int maxLines = 1,
    IconData? prefixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        maxLines: maxLines,
        style: const TextStyle(color: Colors.black87, fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54, fontSize: 18),
          prefixIcon:
              prefixIcon != null
                  ? Icon(prefixIcon, color: Colors.black54)
                  : null,
          filled: true,
          fillColor: Colors.white,
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF826b48), width: 1.5),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF1976D2), width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Contacto'),
      endDrawer: const AppDrawer(currentPageTitle: 'Contacto'),
      backgroundColor: const Color(0xFF826b48),
      bottomNavigationBar: const AppFooter(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Ponte en Contacto',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16.0),
                const Text(
                  '¿Tienes preguntas o necesitas asistencia? Estamos aquí para ayudarte. Contáctanos a través de los siguientes medios o envíanos un mensaje directamente.',
                  style: TextStyle(
                    fontSize: 19,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40.0),
                LayoutBuilder(
                  builder: (context, constraints) {
                    bool useTwoColumns = constraints.maxWidth > 650;

                    List<Widget> contactItems = [
                      _buildContactInfoItem(
                        iconData: Icons.access_time,
                        text: 'Horario de Atención',
                        subtitle: 'L-V: 8:00-11:30 am, 2:00-6:00 pm',
                      ),
                      _buildContactInfoItem(
                        imagePath: 'assets/images/whatsapp.png',
                        text: 'WhatsApp',
                        subtitle: '7827-9681',
                      ),
                      _buildContactInfoItem(
                        imagePath: 'assets/images/correo.png',
                        text: 'Correo Electrónico',
                        subtitle: 'feyesperanzacaps53@gmail.com',
                      ),
                      _buildContactInfoItem(
                        iconData: Icons.facebook,
                        text: 'Facebook',
                        subtitle: 'Caps Esperanza',
                      ),
                      _buildContactInfoItem(
                        imagePath: 'assets/images/localizacion.png',
                        text: 'Dirección',
                        subtitle:
                            'Empalme de Quezalguaque, 200 metros al Oeste, Las Mercedes, Quezalguaque, León, Nicaragua.',
                      ),
                    ];

                    if (useTwoColumns) {
                      List<Widget> column1Children = [];
                      List<Widget> column2Children = [];
                      for (int i = 0; i < contactItems.length; i++) {
                        if (i.isEven) {
                          column1Children.add(contactItems[i]);
                        } else {
                          column2Children.add(contactItems[i]);
                        }
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: column1Children,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: column2Children,
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Column(children: contactItems);
                    }
                  },
                ),
                const SizedBox(height: 40.0),
                const Divider(color: Colors.white38, thickness: 1),
                const SizedBox(height: 40.0),
                const Text(
                  'Envíanos un Mensaje',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24.0),
                _buildTextField(
                  label: 'Nombre Completo',
                  prefixIcon: Icons.person_outline,
                ),
                _buildTextField(
                  label: 'Correo Electrónico',
                  prefixIcon: Icons.email_outlined,
                ),
                _buildTextField(
                  label: 'Asunto',
                  prefixIcon: Icons.subject_outlined,
                ),
                _buildTextField(
                  label: 'Tu Mensaje',
                  maxLines: 5,
                  prefixIcon: Icons.message_outlined,
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF826b48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 20,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  onPressed: () {
                    // Lógica de envío de mensaje
                  },
                  child: const Text('Enviar Mensaje'),
                ),
                const SizedBox(height: 30.0),
                const Divider(color: Colors.white38, thickness: 1),
                const SizedBox(height: 30.0),
                const Text(
                  'También nos puedes localizar a través de Google Maps',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20.0),
                // WIDGET MODIFICADO PARA USAR LA IMAGEN
                Tooltip(
                  message: 'Haz clic para abrir en Google Maps',
                  child: InkWell(
                    onTap: _launchMapUrl,
                    borderRadius: BorderRadius.circular(
                      20.0,
                    ), // Para que el splash coincida con el borde
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        20.0,
                      ), // Bordes redondeados
                      child: Image.asset(
                        'assets/images/mapa_ubicacion.png', // Tu nueva imagen
                        width: 300, // Ancho de la imagen
                        height: 200, // Alto de la imagen
                        fit:
                            BoxFit
                                .cover, // Para que la imagen cubra el espacio sin distorsionarse
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
