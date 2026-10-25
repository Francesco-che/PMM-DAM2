import 'package:flutter/material.dart';

// Mapa privado con la relación entre la clave del JSON y el IconData de Flutter
final _icons = <String, IconData>{
  'add_alert': Icons.add_alert,
  'accessibility': Icons.accessibility,
  'folder_open': Icons.folder_open,
  'donut_large': Icons.card_giftcard,
  'input': Icons.input,
  'tune': Icons.tune,
  'list': Icons.list,
};

// Función pública que recibe el nombre del icono en String y retorna un Widget Icon
Icon getIcon(String nomIcona) {
  return Icon(
    _icons[nomIcona] ?? Icons.folder_open, // Icono por defecto por si la clave no existe
    color: const Color.fromARGB(255, 3, 48, 172),
  );
}