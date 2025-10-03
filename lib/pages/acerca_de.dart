import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class AcercaDePage extends StatelessWidget {
  const AcercaDePage({super.key});

  Widget _buildTeamMemberCard({
    required String imagePath,
    required String name,
    required String role,
  }) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.all(8.0),
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      child: SizedBox(
        width: 200,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Image.asset(
              imagePath,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 220,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.person, size: 50, color: Colors.grey),
                  ),
                );
              },
            ),
            Container(
              width: double.infinity,
              color: const Color.fromRGBO(0, 0, 0, 0.6),
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 12.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    role,
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String imageAssetPath,
    required String title,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imageAssetPath,
            width: 45,
            height: 45,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(width: 45, height: 45);
            },
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/mision.png',
              width: 100,
              height: 100,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              "NUESTRA MISIÓN: AGUA Y\nESPERANZA PARA LA COMUNIDAD",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            "Nuestra misión es garantizar el acceso equitativo y continuo a agua potable de calidad para todos los hogares en nuestra comunidad. Trabajamos con fe y esperanza para fortalecer nuestra red, mejorar la calidad de vida de cada familia y asegurar un futuro más saludable para todos.",
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.white, fontSize: 20, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildValoresSection(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: 2, thickness: 1, color: Colors.white38),
        _buildSectionHeader(
          context,
          imageAssetPath: 'assets/images/nuestros valores.png',
          title: "Nuestros Valores",
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "Nuestros principios son la base de todo lo que hacemos: Compromiso Comunitario: Nuestra prioridad es el bienestar de nuestra gente. Transparencia: Creemos en una comunicación abierta y honesta. Responsabilidad: Asumimos la responsabilidad de proveer un servicio confiable. Fe y Esperanza: Nuestros valores fundacionales, que nos motivan a trabajar con optimismo para construir una comunidad más fuerte y unida.",
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.white, fontSize: 20, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildHistorySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/Historia.png',
              width: 100,
              height: 100,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              "NUESTRA HISTORIA: UNA\nCOMUNIDAD EN ACCIÓN",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            "CAPS Fe y Esperanza nace en 1986 con pocos abonados apenas eran 80 personas al pasar de los años ha venidos creciendo enormemente, inicialmente no teníamos lugar propio y tampoco contábamos con personal tecnificado, ahora eso ha cambiado y hoy contamos con 2 pozos, bomba de 15hp y 7.5hp, con tanque de 25 mil galones c/u, una oficina y un personal profesional en la rama administrativa y técnica para sostener el proyecto que ha beneficiado a más de 750 familias y no es solo una organización, es el resultado de la visión y el esfuerzo de un grupo de personas, ante la necesidad de un acceso estable a un recurso tan vital, decidieron unirse. Lo que comenzó como un pequeño grupo de voluntarios, con el tiempo se transformó en un proyecto comunitario formal.Apesar de que han pasado muchas directivas desde que inicio hasta el dia de hoy se ha sostenido y hoy en la actualidad, se ha logrado crear un CAPS devidamente autorizado y formalizado, contamos con el respaldo de el UMAS - ANA y con el respaldo de ENACAL. Tenemos RUC y nuestra presencia en la organizacion de los CAPS a nivel local y nacional.",
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.white, fontSize: 20, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementItem(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/nuestros logros.png',
            width: 20,
            height: 20,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isWideScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Acerca de'),
      endDrawer: const AppDrawer(currentPageTitle: 'Acerca de'),
      backgroundColor: const Color(0xFF826b48),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Acerca de CAPS Fe y Esperanza",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const Text(
              "(Comité de Agua Potable y Saneamiento)",
              style: TextStyle(fontSize: 25, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            isWideScreen
                ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildMissionSection(context),
                          const SizedBox(height: 24),
                          _buildValoresSection(context),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(child: _buildHistorySection(context)),
                  ],
                )
                : Column(
                  children: [
                    _buildMissionSection(context),
                    const SizedBox(height: 24),
                    _buildValoresSection(context),
                    const SizedBox(height: 24),
                    _buildHistorySection(context),
                  ],
                ),
            const SizedBox(height: 30),
            const Divider(height: 2, thickness: 1, color: Colors.white38),
            _buildSectionHeader(
              context,
              imageAssetPath: 'assets/images/conoce nuestro equipo.png',
              title: "Conoce a Nuestro Equipo",
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 16.0,
              runSpacing: 16.0,
              alignment: WrapAlignment.center,
              children: [
                _buildTeamMemberCard(
                  imagePath: 'assets/images/napoleon ramirez.png',
                  name: 'Napoleón Ramírez',
                  role: 'Presidente y representante legal',
                ),
                _buildTeamMemberCard(
                  imagePath: 'assets/images/ariel ramirez.png',
                  name: 'Ariel Ramírez',
                  role: 'Secretario Contador',
                ),
                _buildTeamMemberCard(
                  imagePath: 'assets/images/santiago salgado.png',
                  name: 'Santiago Salgado',
                  role: 'Tesorero y Cajero',
                ),
                _buildTeamMemberCard(
                  imagePath: 'assets/images/modesto hernandez.png',
                  name: 'Modesto Hernandez',
                  role: 'Bombero',
                ),
                _buildTeamMemberCard(
                  imagePath: 'assets/images/francisco silva.png',
                  name: 'Francisco Silva',
                  role: 'Fontanero y Lector',
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Divider(height: 2, thickness: 1, color: Colors.white38),
            _buildSectionHeader(
              context,
              imageAssetPath: 'assets/images/nuestros logros.png',
              title: "Nuestros Logros",
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "El trabajo duro ha dado frutos. Estos son algunos de nuestros logros más importantes:",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildAchievementItem(
                    context,
                    "13 horas continuas de agua potable para la comunidad cada día.",
                  ),
                  _buildAchievementItem(
                    context,
                    "Presencia activa en 9 sectores distribuidos en la zona.",
                  ),
                  _buildAchievementItem(
                    context,
                    "Instalación de nuevas conexiones para asegurar que más familias tengan acceso al agua.",
                  ),
                  _buildAchievementItem(
                    context,
                    "Solución rápida de fugas y fallas en la red.",
                  ),
                  _buildAchievementItem(
                    context,
                    "Un servicio creado por y para la comunidad, basado en la confianza y el compromiso.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: const AppFooter(),
    );
  }
}
