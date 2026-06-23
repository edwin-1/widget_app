import 'package:flutter/material.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slides = <SlideInfo>[
  SlideInfo('Busca la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', '/assets/images/1.png'),
  SlideInfo('Entrega la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', '/assets/images/2.png'),
  SlideInfo('Disfruta la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', '/assets/images/3.png'),
];



class AppToturialScreen extends StatelessWidget {

  static const name = 'toturial_screen';

  const AppToturialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const BouncingScrollPhysics(),
        children: slides.map(
          (slidesData) => _Slide(
            title: slidesData.title, 
            caption: slidesData.caption, 
            imageUrl: slidesData.imageUrl
          ),
        ).toList()
      ),
    );
  }
}

class _Slide extends StatelessWidget {

  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({
    required this.title,
    required this.caption, 
    required this.imageUrl
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          children: [
            Image(image: AssetImage(imageUrl))
          ],
        ),
      ),
    );
  }
}