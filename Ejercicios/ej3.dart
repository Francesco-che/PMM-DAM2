/*
Donada una cadena de texte, imprimiu si aquesta cadena és un palíndrom o no.
*/
import 'dart:io';

void main() {
  stdout.write("Introduce una palabra: ");
  String texto = stdin.readLineSync() ?? '';

  String textoPlano = texto.toLowerCase().replaceAll(' ', ''); // texto en minuscula y sin espacios, trim() solo quita los espacios de principio y final

  if (textoPlano.isEmpty) {
    print("El texto está vacío, introduce una cadena de texto");
  }

  String textoInvertido = textoPlano
      .split('')
      .reversed
      .join(); // invierte la cadena

  if (textoPlano == textoInvertido) {
    print("El texto es palíndromo");
  } else {
    print('No es un palíndromo.');
  }
}
