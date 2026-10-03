import 'Vehiculo.dart';
import 'User.dart';

class Patinete extends Vehiculo {
  int velocidadMaxima;

  @override
  double calcularCostReserva(int minuts, [User? usuario]) {
    double coste = minuts * precioPorMinuto;
    if (usuario != null && usuario.esVIP == true) {
      coste = coste * 0.90;
    }
    
    return coste;
  }
}
