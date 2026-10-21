import 'package:ejercicio2/providers/menu_providers.dart';
import 'package:ejercicio2/screens/alert_page.dart'; // 1. Importamos alert_page.dart
import 'package:ejercicio2/utils/icono_string_utils.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Components")),
      body: _llista(),
    );
  }
}

Widget _llista() {
  return FutureBuilder(
    future: menuProvider.CarregarDades(),
    initialData: const [],
    builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
      print('builder');
      print(snapshot.data);
      return ListView(
        children: _llistaElements(context, snapshot.data),
      );
    },
  );
}

List<Widget> _llistaElements(BuildContext context, List<dynamic>? data) {
  final List<Widget> elements = [];
  
  data?.forEach((element) {
    final widgetTemp = ListTile(
      title: Text(element['texte']),
      leading: getIcon(element['icona']),
      trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.blue),
      onTap: () {
        // Comentamos la navegación estática del punto 24:
        // final route = MaterialPageRoute(builder: (context) => AlertPage());
        // Navigator.push(context, route);

        // Añadimos la navegación por ruta con nombre del punto 25:
        Navigator.pushNamed(context, element['ruta']);
      },
    );
    elements
      ..add(widgetTemp)
      ..add(const Divider());
  });
  
  return elements;
}