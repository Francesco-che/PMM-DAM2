import 'package:flutter/material.dart';

class HomePageTemp extends StatelessWidget {
final elements = ['Element 1', 'Element 2', 'Element 3', 'Element 4'];

HomePageTemp({super.key});

  //const HomePageTemp({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Components Temp'),
      ),
      body: ListView(
        children: _crearElementsCurt(),
      ),
    );
  }

  List<Widget> _crearElements() {
  List<Widget> llista = [];
  for (String element in elements) {
    final tempWidget = ListTile(
      title: Text(element),
    );
    llista..add(tempWidget)
          ..add(Divider());
  }
  return llista;
}

List<Widget> _crearElementsCurt() {
  var widgets = elements.map((element) {
    return Column(
      children: [
        ListTile(
          title: Text(element),
          subtitle: Text("SubElemento"),
          leading: Icon(
            Icons.star,
            size: 30.0,
            color: const Color.fromARGB(255, 3, 48, 172),
          ),
          trailing: Icon(Icons.alarm),
          onTap: () {
            print("Presionado: $element");
          },
        ),
        Divider(), // Separa cada ListTile con una línea
      ],
    );
  });
  return widgets.toList();
}
}