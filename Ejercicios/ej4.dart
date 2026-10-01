/* 
Implementa una funció que pren com a entrada tres variables i retorna la més gran de les tres. Feu això sense utilitzar la funció Dart max().

L’objectiu d’aquest exercici és pensar en alguns elements interns que Dart normalment té cura de nosaltres. Tot el que necessiteu són algunes variables i declaracions if!
Altres exemples: https://www.geeksforgeeks.org/dart-finding-minimum-and-maximum-value-in-a-list/

*/
import 'dart:io';

void main() {
  stdout.write('Escribe el primer número: ');
  int a = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Escribe el segundo número: ');
  int b = int.parse(stdin.readLineSync() ?? '0');
  stdout.write('Escribe el tercer número: ');
  int c = int.parse(stdin.readLineSync() ?? '0');

  int numMayor = mayorDe3(a, b, c);
  print("El numero mayor es $numMayor");
}

int mayorDe3(int a, int b, int c) {
  var lista = [a, b, c];

  var maxNumLista = lista[0];
  for (int i = 0; i < lista.length; i++) {
    if (lista[i] > maxNumLista) {
      maxNumLista = lista[i];
    }
  }
  return maxNumLista;
}
