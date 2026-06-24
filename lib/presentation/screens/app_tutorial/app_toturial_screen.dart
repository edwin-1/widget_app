import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slides = <SlideInfo>[
  SlideInfo('Busca la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', 'assets/images/1.png'),
  SlideInfo('Entrega la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', 'assets/images/2.png'),
  SlideInfo('Disfruta la comida', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.', 'assets/images/3.png'),
];



class AppToturialScreen extends StatefulWidget {

  static const name = 'toturial_screen';

  const AppToturialScreen({super.key});

  @override
  State<AppToturialScreen> createState() => _AppToturialScreenState();
}

class _AppToturialScreenState extends State<AppToturialScreen> {

  late final PageController pageviewController = PageController();
  bool endReached = false;

  @override
  void initState() {
    super.initState();

    pageviewController.addListener((){
      
      final page = pageviewController.page ?? 0;
      if( !endReached && page >= (slides.length - 1.5)){
        setState(() {
          endReached = true;
        });
      }

    });
  }

  @override
  void dispose() {
    pageviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          PageView(
            controller: pageviewController,
            physics: const BouncingScrollPhysics(),
            children: slides.map(
              (slidesData) => _Slide(
                title: slidesData.title, 
                caption: slidesData.caption, 
                imageUrl: slidesData.imageUrl
              ),
            ).toList()
          ),

          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              child: const Text('salir'),
              onPressed: () => context.pop(),
            )
          ),

          endReached ?
           Positioned(
            right: 30,
            bottom: 30,
            child: FadeInRight(
              from: 15,
              delay: const Duration(seconds: 1),
              child: FilledButton(
                onPressed: () => context.pop(), 
                child: const Text('Comenzar')
              ),
            )
          ): const SizedBox()

        ],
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

    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodyLarge;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(imageUrl)),
            SizedBox(height: 20),
            Text(title, style: titleStyle),
            SizedBox(height: 10),
            Text(caption, style:captionStyle)
          ],
        ),
      ),
    );
  }
}