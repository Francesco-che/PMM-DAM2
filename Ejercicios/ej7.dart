/**
 * Escriviu un programa (mitjançant funcions!) Que donada una cadena llarga que contingui diverses paraules (en format string), torni a imprimir a l'usuari la mateixa cadena, però amb les paraules en ordre invers. Per exemple:

	El meu nom és Jaume

	Jaume és nom meu El
 */
void main() {
  String nombre = "Me llamo Francesco";
  String nombreInvertido = invertirPalabras(nombre);

  print(nombreInvertido);
}

String invertirPalabras(String texto) {
  List<String> palabra = texto.split(' ');
  return palabra.reversed.join(' ');
}
