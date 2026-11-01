import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/* 
* Esat es una clase StatefulWidget porque tiene widgets interactivos, como el Slider y el CupertinoDatePicker, que permiten al usuario cambiar el estado de la pantalla.
* Elegí 3 widgets, de la documentacion de flutter (https://docs.flutter.dev/ui/widgets/interaction)

* Transform: Un contenedor que anima de forma automática y fluida cualquier cambio en sus propiedades (como tamaño, color o bordes) durante un tiempo predefinido, sin necesitar controladores de animación manuales.
(https://api.flutter.dev/flutter/widgets/Transform-class.html)

* CupertinoDatePicker: Un selector de fechas interactivo con el diseño visual nativo de iOS (en formato de carrete deslizable) que permite al usuario ajustar los valores de tiempo de forma táctil.
(https://pub.dev/documentation/cupertino_ui/latest/cupertino_ui/CupertinoDatePicker-class.html)

* Badge: Un indicador visual que se superpone a otro componente interactivo (como un botón o icono) para mostrar estados, alertas o contadores de notificaciones. 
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widgets Interactivos')),
      body: Column(
        children: [
          // Aclaracion: Este fragmento de Transform lo vi de la documentacion de flutter, esta un poco cambiado, no se si se considera plagio, pero antes habia hecho un ejemplo con un Slider y un icono que giraba, pero lo cambie por este ejemplo que creo que muestra mejor la clase Transform. Este es el link al codigo original (https://api.flutter.dev/flutter/widgets/Transform-class.html). Mi ejempl oera con Transform.rotate, pero me gusto mas el otro ejemplo.
          SizedBox(height: 40.0),
          ColoredBox(
            color: Colors.black,
            child: Transform(
              alignment: Alignment.topRight,
              transform: Matrix4.skewY(0.3)..rotateZ(-math.pi / 12.0),
              child: Container(
                padding: const EdgeInsets.all(15.0),
                color: const Color(0xFFE8581C),
                child: const Text('SE VENDE!!!', style: TextStyle(color: Colors.white, fontSize: 20.0)),
              ),
            ),
          ),
          SizedBox(height: 40.0),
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
          Container(
            padding: const EdgeInsets.all(16.0),
            child: Text('Fecha seleccionada: ${_fecha.day}/${_fecha.month}/${_fecha.year}'),
          ),
          SizedBox(height: 40.0),
          Badge( // al presionar el boton del icono, se muestra una snackbar con un mensaje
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
