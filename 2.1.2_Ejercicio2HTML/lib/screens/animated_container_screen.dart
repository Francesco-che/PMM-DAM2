import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedContainerScreen extends StatefulWidget {
  const AnimatedContainerScreen({super.key});

  @override
  State<AnimatedContainerScreen> createState() => _AnimatedContainerScreenState();
}

class _AnimatedContainerScreenState extends State<AnimatedContainerScreen> {
  double _width = 50.0;
  double _height = 50.0;

  // Color _color = Colors.pink; // hice un pequeño cambio para que se haga un gradiente aleatorio en vez de un color solido.

  Color _color1 = Colors.pink;
  Color _color2 = Colors.purple;

  Alignment _begin = Alignment.topLeft;
  Alignment _end = Alignment.bottomRight;


  BorderRadiusGeometry _borderRadius = BorderRadius.circular(8.0);

  void _randomContainer() {
    final random = Random();

    final alignments = [
      Alignment.topLeft,
      Alignment.topRight,
      Alignment.bottomLeft,
      Alignment.bottomRight,
      Alignment.centerLeft,
      Alignment.centerRight,
    ];

    setState(() {
      _width = random.nextInt(300).toDouble() + 50;
      _height = random.nextInt(300).toDouble() + 50; // para que no aparezca muy pequeño
      _color1 = Color.fromRGBO(
        random.nextInt(255),
        random.nextInt(255),
        random.nextInt(255),
        1,
      );
      _color2 = Color.fromRGBO(
        random.nextInt(255),
        random.nextInt(255),
        random.nextInt(255),
        1,
      );

      _begin = alignments[random.nextInt(alignments.length)];
      _end = alignments[random.nextInt(alignments.length)];

      _borderRadius = BorderRadius.circular(random.nextInt(100).toDouble());
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contenidor Animat'),
        
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 1000),
          curve: Curves.fastOutSlowIn,
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            borderRadius: _borderRadius,
            gradient: LinearGradient(
              begin: _begin,
              end: _end,
              colors: [_color1, _color2],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _randomContainer,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}