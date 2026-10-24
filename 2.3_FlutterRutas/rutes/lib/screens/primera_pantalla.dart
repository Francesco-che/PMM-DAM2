import 'package:flutter/material.dart';
import 'package:rutes/screens/segona_pantalla.dart';

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaState();
}

class _PrimeraPantallaState extends State<PrimeraPantalla> {
  String texte = 'Bienvenido a la Primera Pantalla!!!11 🗣️';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Primera Pantalla')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(texte),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SegonaPantalla(texte: texte),
                  ),
                ).then((value) {
                  texte = value;
                  setState(() => texte = value);
                });
              },
              child: const Text('Ir a la Segona Pantalla'),
            ),
          ],
        ),
      ),
    );
  }
}
