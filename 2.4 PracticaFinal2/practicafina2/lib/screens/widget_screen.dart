import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class WidgetScreen extends StatefulWidget {
  const WidgetScreen({super.key});

  @override
  State<WidgetScreen> createState() => _WidgetScreenState();
}

class _WidgetScreenState extends State<WidgetScreen> {
  double _rotacion = 0.0;
  DateTime _fecha = DateTime.now();

  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Transform.rotate(
          angle: _rotacion,
          child: const Icon(Icons.star, size: 50, color: Colors.deepPurple),
        ),
        Slider(
          value: _rotacion,
          min: 0,
          max: 6.28, // 360 grados en radianes
          onChanged: (valor) => setState(() => _rotacion = valor),
        ),
      ],
    );
  }
}