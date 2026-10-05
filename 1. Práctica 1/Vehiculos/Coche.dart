import '../User/User.dart';
import 'Vehiculo.dart';

class Coche extends Vehiculo {
  int plazas;
  bool requiereLicencia;

  Coche(
    super.id,
    super.porcenatajeBateria,
    super.enUso,
    super.precioPorMinuto,
    this.plazas,
    this.requiereLicencia,
  );

  @override
  double calcularCosteReserva(int minutos, [User? user]) {
    double suplementoFiltroEcologico = 2.0;
    return (minutos * precioPorMinuto) + suplementoFiltroEcologico;
  }
}
