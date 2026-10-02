Class Personatge{
  String nom;
  bool? malvat;

  Personatge(this.nom);

  @override
  String toString() {
    return "Nom: $nom, Malvat: $malvat";
  }
}

class Heroi extends Personatge {
  Heroi(String nom) : super(nom) {
    malvat = false;
  }

}

class Enemic extends Personatge {
  int malicia = 50;
  Enemic(String nom) : super(nom) {
    malvat = true;
  }
}

main(){
  Heroi heroi1 = Heroi("Superman");
  Enemic enemic1 = Enemic("Lex Luthor");
  print(heroi1);
  print(enemic1);
}
