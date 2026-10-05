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