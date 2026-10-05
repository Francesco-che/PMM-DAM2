import 'Vehiculo.dart';
import '../User/User.dart';

class Patinete extends Vehiculo {
  int velocidadMaxima;

  Patinete(super.id, super.porcentajeBateria, super.enUso, super.precioPorMinuto, this.velocidadMaxima);

  @override
  double calcularCosteReserva(int minuts, [User? usuario]) {
    double coste = minuts * precioPorMinuto;
    if (usuario != null && usuario.esVIP == true) {
      coste = coste * 0.90;
    }
    
    return coste;
  }
}
