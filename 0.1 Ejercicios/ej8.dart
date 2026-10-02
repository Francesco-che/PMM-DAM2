/*
*Escriu un programa que donada una longitud (expressada numericament int), generi una contrasenya segura de la longitud esmentada totalment aleatòria amb caràcters alfanumèrics. 
*/
import 'dart:math';

void main() {
  int longitudPassword = 15;
  String password = generarCadenaAleatoria(longitudPassword);

  print(password);
}

String generarCadenaAleatoria(int longitud) {
  const caracteres =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();

  return List.generate(
    longitud,
    (index) => caracteres[random.nextInt(caracteres.length)],
  ).join('');
}
