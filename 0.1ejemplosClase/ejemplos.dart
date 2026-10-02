class Persona {
  late String nom, cognom;

  Persona(String nom, String cognom) {
    this.nom = nom;
    this.cognom = cognom;
  }
  @override
  String toString() {
    return "Nom: $nom, Cognom: $cognom";
  }
}

class PersonaAmbEdat() {
  String? nom, cognom;
  int? edat;

  PersonaAmbEdat(this.nom, this.cognom, this.edat);

  PersonaAmbEdat.nomSenseEdat(this.nom, this.cognom);

  PersonaAmbEdat.parametresNombrats({
    required String nom,
    required String cognom,
    int? edat,
  }) {
    this.nom = nom;
    this.cognom = cognom;
    this.edat = edat;
  }
}

void main() {
  Persona persona1 = new Persona("Joan", "Garcia");
  print(persona1);

  PersonaAmbEdat persona2 = PersonaAmbEdat.nomSenseEdat("Maria", "Lopez");
  PersonaAmbEdat persona3 = PersonaAmbEdat.parametresNombrats(
    nom: "Pere",
    cognom: "Figo",
    edat: 30,
  );
  print(persona2);
  print(persona3);
}
