class User {
  String _id;
  String _nombreCompleto;
  double _saldo;
  String correo;
  bool esVIP;

  User.nuevo({
    required String id,
    required String nombreCompleto,
    required this.correo,
  }) : _id = id,
       _nombreCompleto = nombreCompleto,
       _saldo = 0.0,
       esVIP = false;

  User(this._id, this._nombreCompleto, this._saldo, this.correo, this.esVIP);

  double get saldo => _saldo;
  String get id => _id;

  void recargarSaldo(double cantidad) {
    if (cantidad <= 0) {
      print("Error: La cantidad no puede ser menor o igual a 0");
    }
    _saldo = _saldo + cantidad;
  }
}

mixin GPSLocation {
  double latitud = 0.0;
  double longitud = 0.0;

  void actualitzarUbicacion(double lat, double long) {
    latitud = lat;
    longitud = long;
  }

  (double, double) obtenerCoordenadas() {
    return (latitud, longitud);
  }
}