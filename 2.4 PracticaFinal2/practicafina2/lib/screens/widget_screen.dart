import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/* 
* Esat es una clase StatefulWidget porque tiene widgets interactivos, como el Slider y el CupertinoDatePicker, que permiten al usuario cambiar el estado de la pantalla.
* Elegí 3 widgets, de la documentacion de flutter (https://docs.flutter.dev/ui/widgets/interaction)

* Transform: 
(https://api.flutter.dev/flutter/widgets/Transform-class.html)

* Cupertino DatePicker: 
(https://pub.dev/documentation/cupertino_ui/latest/cupertino_ui/CupertinoDatePicker-class.html)

* Badge: 
(https://pub.dev/documentation/material_ui/latest/material_ui/Badge-class.html)
*/

class WidgetScreen extends StatefulWidget {
  const WidgetScreen({super.key});

  @override
  State<WidgetScreen> createState() => _WidgetScreenState();
}

class _WidgetScreenState extends State<WidgetScreen> {
  double _rotacion = 0.0;
  DateTime _fecha = DateTime.now();

  int _indiceActual = 0;

  final List<Widget> _vistas = [
    // Vista 0: El SizedBox con tu CupertinoDatePicker
    // Vista 1: El Transform con su Slider
    // Vista 2: El ListView.builder con tu Dismissible
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widgets Interactivos')),
      body: Column(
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
          SizedBox(
            height: 150,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              initialDateTime: _fecha,
              onDateTimeChanged: (DateTime nuevaFecha) {
                setState(() => _fecha = nuevaFecha);
              },
            ),
          ),
          Badge(
            label: const Text('2'),
            child: IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notificaciones leídas')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
