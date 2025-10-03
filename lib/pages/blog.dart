import 'package:flutter/material.dart';
import 'package:web_caps_esperanza/widgets/custom_app_bar.dart';
import 'package:web_caps_esperanza/widgets/app_footer.dart';
import 'package:web_caps_esperanza/widgets/app_drawer.dart';

class BlogPage extends StatelessWidget {
  const BlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding =
        screenWidth > 960
            ? (screenWidth > 1100 ? (screenWidth - 1050) / 2 : 20.0)
            : (screenWidth > 800 ? (screenWidth - 760) / 2 : 20.0);

    bool useHorizontalLayout = screenWidth > 960;

    List<Widget> blogArticles = [
      _BlogArticleItem(
        imagePath: 'assets/images/5 tips para ahorrar agua.png',
        title: '5 consejos sencillos para ahorrar agua',
        content:
            'Descubre cómo puedes reducir tu consumo de agua con hábitos simples y contribuir a la conservación de este recurso vital para nuestra comunidad.',
        date: 'Fecha: 29 de agosto de 2025',
        screenWidth: screenWidth,
      ),
      _BlogArticleItem(
        imagePath: 'assets/images/tanque.png',
        title: 'Nuevas y mejoras en el sector 3 Santa Rosa',
        content:
            'Celebramos la finalización de nuestro último proyecto de mejoramiento del sistema. Conoce cómo la profundización de tuberías ha mejorado el servicio de agua en el sector de Santa Rosa.',
        date: 'Fecha: 25 de agosto de 2025',
        screenWidth: screenWidth,
      ),
      _BlogArticleItem(
        imagePath: 'assets/images/covertura.png',
        title: 'Ampliacion en el sector 4 del empalme',
        content:
            'Con el crecimiento de la poblacion nos hemos ensanchado mas obtieniendo covertura de unas 10 familias mas con el beneficio del vital liquido.',
        screenWidth: screenWidth,
      ),
    ];

    return Scaffold(
      appBar: const CustomAppBar(currentPageTitle: 'Blog'),
      endDrawer: const AppDrawer(currentPageTitle: 'Blog'),
      backgroundColor: const Color(0xFF826b48),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 30.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenidos a nuestro blog.',
              style: TextStyle(
                fontSize: screenWidth > 600 ? 40 : 32,
                fontWeight: FontWeight.bold,
                color: Colors.white, // CAMBIADO A BLANCO
              ),
            ),
            const SizedBox(height: 28.0),
            Text(
              'Este es un espacio para compartir noticias y actualidades de nuestras gestiones, trabajos realizados y futuros proyectos. aqui puedes comentar y aportar para el mejoramiento de nuestros servicio vital.',
              style: TextStyle(
                fontSize: screenWidth > 900 ? 18 : 16,
                color: Colors.white, // CAMBIADO A BLANCO
                height: 1.6,
              ),
            ),
            const SizedBox(height: 60.0),
            Text(
              'Entradas destacadas:',
              style: TextStyle(
                fontSize: screenWidth > 600 ? 28 : 24,
                fontWeight: FontWeight.w600,
                color: Colors.white, // CAMBIADO A BLANCO
              ),
            ),
            const SizedBox(height: 20.0),
            if (useHorizontalLayout)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    blogArticles.asMap().entries.map((entry) {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: entry.key == 0 ? 0 : 8.0,
                            right:
                                entry.key == blogArticles.length - 1 ? 0 : 8.0,
                          ),
                          child: entry.value,
                        ),
                      );
                    }).toList(),
              )
            else
              Column(
                children:
                    blogArticles
                        .map(
                          (article) => Padding(
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: article,
                          ),
                        )
                        .toList(),
              ),
            const SizedBox(height: 40.0),
            Center(
              child: Text(
                'Cuidemos el agua ya que es un recurso que vale oro, sin agua no podemos vivir.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth > 600 ? 16 : 14,
                  fontStyle: FontStyle.italic,
                  color:
                      Colors
                          .white70, // CAMBIADO A BLANCO CON ALGO DE TRANSPARENCIA
                ),
              ),
            ),
            const SizedBox(height: 30.0),
          ],
        ),
      ),
      bottomNavigationBar: const AppFooter(),
    );
  }
}

class _BlogArticleItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final String content;
  final String? date;
  final double screenWidth;

  const _BlogArticleItem({
    required this.imagePath,
    required this.title,
    required this.content,
    this.date,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = Image.asset(
      imagePath,
      width: 160,
      height: 140,
      fit: BoxFit.cover,
      errorBuilder:
          (context, error, stackTrace) => Container(
            width: 160,
            height: 140,
            color: Colors.grey[300],
            child: const Center(
              child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
            ),
          ),
    );

    Widget titleWidget = Text(
      title,
      style: TextStyle(
        fontSize: screenWidth > 700 ? 18 : 16,
        fontWeight: FontWeight.bold,
        color: const Color(
          0xFFC60909,
        ), // Se mantiene color oscuro sobre fondo de tarjeta blanco
      ),
      // No maxLines ni overflow para mostrar el título completo
    );

    Widget contentWidget = Text(
      content,
      style: TextStyle(
        fontSize: screenWidth > 700 ? 14 : 12,
        color:
            Colors
                .black87, // Se mantiene color oscuro sobre fondo de tarjeta blanco
        height: 1.5,
      ),
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
    );

    Widget? dateWidget =
        date != null
            ? Text(
              date!,
              style: TextStyle(
                fontSize: screenWidth > 700 ? 12 : 10,
                color:
                    Colors
                        .black54, // Se mantiene color oscuro sobre fondo de tarjeta blanco
                fontStyle: FontStyle.italic,
              ),
            )
            : null;

    Widget buttonWidget = Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: () {
          // TODO: Implementar navegación
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4CAF50),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: TextStyle(
            fontSize: screenWidth > 700 ? 14 : 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: const Text('Leer mas >>', style: TextStyle(color: Colors.white)),
      ),
    );

    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 5.0),
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 420, // Altura fija para la tarjeta
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                imageWidget,
                const SizedBox(width: 12.0),
                Expanded(child: titleWidget),
              ],
            ),
            const SizedBox(height: 10.0),
            contentWidget,
            if (dateWidget != null) ...[
              const SizedBox(height: 8.0),
              dateWidget,
            ],
            const Spacer(),
            buttonWidget,
          ],
        ),
      ),
    );
  }
}
