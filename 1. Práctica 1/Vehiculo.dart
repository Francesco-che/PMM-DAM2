import 'User.dart';

abstract class Vehiculo with GPSLocation {
  String id;
  int porcentajeBateria;
  bool enUso = false;
  double precioPorMinuto;

  Vehiculo(this.id, this.porcentajeBateria, this.enUso, this.precioPorMinuto);
}
