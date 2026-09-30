class Cuadrat {
  double _costat;

  Cuadrat(double costatpar) : this._costat = costatpar;

  double get costat {
    return costat;
  }

  double get area {
    return costat * costat;
  }

  set costat(double costatpar) {
    costat = costatpar;
  }
}

// pregunta de examen: Los getters y setters estan definidos por defecto
main() {
  Cuadrat cuadrat = Cuadrat(5.0);
}
