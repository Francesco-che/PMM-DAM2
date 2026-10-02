/*
Resol els següents enunciats mitjançant Dart. Pots executar-ho en la plataforma que desitgis.

Agafeu una llista, per exemple aquesta:

a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]

i escriviu un programa que imprimeixi tots els elements de la llista que siguin inferiors a 5.


*/
void main() {
  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];

  for (int i = 0; i < a.length; i++) {
    if (a[i] < 5) {
      print(a[i]);
    }
  }
}
