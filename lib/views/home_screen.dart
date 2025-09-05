import 'package:flutter/material.dart';
import 'image_section.dart';
import 'title_section.dart';
import 'button_section.dart';
import 'text_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lugares turísticos")),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            ImageSection(image: 'assets/images/mapi.jpeg'),
            TitleSection(name: 'Machupicchu', location: 'Cusco, Perú'),
            ButtonSection(),
            TextSection(
              description:
                  'Machu Picchu es considerada, al mismo tiempo, obra maestra de la arquitectura y la ingeniería. '
                  'Sus peculiares características arquitectónicas y paisajísticas, y el velo de misterio que ha '
                  'tejido a su alrededor buena parte de la literatura publicada sobre el sitio, lo han convertido '
                  'en uno de los destinos turísticos más famosos del planeta, así como una de las siete maravillas '
                  'del mundo moderno.',
            ),
          ],
        ),
      ),
    );
  }
}
