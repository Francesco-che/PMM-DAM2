void pintarCuadricula(int tamano) {
  print('Cuadricula de $tamano por $tamano:\n');

  for (int i = 0; i < tamano; i++) {
    print(' ---' * tamano);
    print('|   ' * (tamano + 1));
  }
  print(' ---' * tamano);
}

void main() {
  pintarCuadricula(4);
}