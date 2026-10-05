import '../User/User.dart';
import '../mixins/GPSLocation.dart';

abstract class Vehiculo with GPSLocation {
  String id;
  int porcentajeBateria;
  bool enUso = false;
  double precioPorMinuto;

  Vehiculo(this.id, this.porcentajeBateria, this.enUso, this.precioPorMinuto);

  String estatBateria() {
    return switch (porcentajeBateria) {
      >= 80 => "Alta",
      >= 20 && <= 79 => "Media",
      < 20 => "Crítica (Requiere carga)",
      _ => "El porcentaje de batería no esta dentro de los limites establecidos",
    };
  }

  double calcularCosteReserva(int minutos, [User? usuario]);
}
