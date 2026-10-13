import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final estil = TextStyle(fontSize: 20);
  int contador = 0;
  
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Has presionado el boton tantas veces: ', style: estil),
            Text('$contador', style: estil),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          int contador = 0;
          contador++;
          setState(() {});
          print('Boton presionado $contador veces');
        },
      ),
    );
  }
}
