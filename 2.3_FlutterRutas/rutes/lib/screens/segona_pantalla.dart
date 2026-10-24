import 'package:flutter/material.dart';

class SegonaPantalla extends StatefulWidget {
  final String texte;
  
  const SegonaPantalla({super.key, required this.texte});

  @override
  State<SegonaPantalla> createState() => _SegonaPantallaState();
}

class _SegonaPantallaState extends State<SegonaPantalla> {
  late TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.texte);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Segona Pantalla')),
      body: Center(
        child: Column(
          children: [
            TextField(controller: _controller),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, _controller.text);
              },
              child: const Text('Tornar a la Primera Pantalla'),
            ),
          ],
        ),
      ),
    );
  }
}
