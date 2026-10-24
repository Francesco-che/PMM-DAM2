import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class _MenuProvider {
  List<dynamic> opciones = [];

  Future<List<dynamic>> carregarDades() async {
    // 1. Lee el archivo JSON
    final resp = await rootBundle.loadString('data/menu_opts.json');

    // 2. Decodifica el JSON
    Map dataMap = json.decode(resp);

    // 3. Accedemos a 'rutes' (tal cual está en el JSON)
    // El operador '?? []' asegura que si la clave fallase, devuelva una lista vacía en lugar de null
    opciones = dataMap['rutes'] ?? [];

    return opciones;
  }
}

final menuProvider = _MenuProvider();