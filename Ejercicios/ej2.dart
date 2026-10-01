/*
Agafeu dues llistes, per exemple:

a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89]

b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]


i escriviu un programa que retorni una llista que contingui només els elements comuns entre ells (sense duplicats). Assegureu-vos que el programa funcioni en dues llistes de mides diferents.


*/

void main() {
  List<int> a = [1, 1, 2, 3, 5, 21, 34, 55, 87, 89, 111];
  List<int> b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 87, 111];
  List<int> comun = [];

  for (var i in a) {
    for (var j in b) {
      if (i == j) {
        comun.add(i);
      }
    }
  }
  print(comun.toList());
}
