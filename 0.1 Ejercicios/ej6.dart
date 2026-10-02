import 'dart:math';

/**
 * Realitza un programa que generi un nombre aleatori entre 1 i 100, i seguidament comprovi si aquest nombre és primer o no. Pots fer servir la llibreria import 'dart:math';
 */
void main() {
  final random = Random();
  int numeroAleatorio = random.nextInt(100) +1;
  int contador = 0;

  for (int i = 1; i <= numeroAleatorio; i++) {
    if (numeroAleatorio % i == 0) {
      contador++;
    }
}

  if (contador == 2) {
    print("El número $numeroAleatorio es primo");
  } else {
    print("El número $numeroAleatorio no es primo");
  }
}
