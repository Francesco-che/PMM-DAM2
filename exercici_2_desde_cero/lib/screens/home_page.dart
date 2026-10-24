import 'package:flutter/material.dart';
import 'package:exercici_2_desde_cero/providers/menu_providers.dart';
import 'package:exercici_2_desde_cero/utils/icono_string_utils.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Components'),
      ),
      body: _llista(),
    );
  }

  Widget _llista() {
    return FutureBuilder(
      future: menuProvider.carregarDades(),
      builder: (BuildContext context, AsyncSnapshot<List<dynamic>> snapshot) {
        
        // 1. SI HAY UN ERROR, LO MOSTRAMOS EN PANTALLA
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error al cargar: ${snapshot.error}', 
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        // 2. SI AÚN NO HAY DATOS, MOSTRAMOS UN CIRCULITO DE CARGA
        if (!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // 3. SI TODO HA IDO BIEN, DIBUJAMOS LA LISTA PASANDO EL CONTEXT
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
        title: Text(element['texte'].toString()), 
        leading: getIcon(element['icona']), // Carga el icono dinámico desde el JSON
        trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.blue),
        onTap: () {
          // Navega a la ruta indicada en el JSON
          Navigator.pushNamed(context, element['ruta']);
        },
      );

      elements
        ..add(widgetTemp)
        ..add(const Divider());
    });

    return elements;
  }
}