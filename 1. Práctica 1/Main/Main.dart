/**
 * @author Francesco Direnzo
 * PMM | DAM2
 * Práctica 1 - Bases de Dart
 */

import '../Vehiculos/Coche.dart';
import '../Vehiculos/Patinete.dart';
import '../User/User.dart';
import '../Vehiculos/Vehiculo.dart';

void main() {
  List<Vehiculo> flota = [
    Patinete("P1", 90, false, 3.5, 60),
    Patinete("P2", 45, true, 2.7, 60),
    Patinete("P3", 10, true, 3.1, 55),
    Coche("C1", 60, false, 6.2, 4, true),
    Coche("C2", 50, true, 7.0, 4, true),
  ];

  flota[0].actualitzarUbicacion(27.1234, 33.0987);
  flota[1].actualitzarUbicacion(22.1234, 37.0987);
  flota[2].actualitzarUbicacion(15.1234, 45.0987);
  flota[3].actualitzarUbicacion(27.384, 23.0942);
  flota[4].actualitzarUbicacion(11.1234, 12.754);

  Vehiculo vehiculoConMasBateria = flota.reduce((actual, siguiente) {
    if (actual.porcentajeBateria > siguiente.porcentajeBateria) {
      return actual;
    } else {
      return siguiente;
    }
  });

  print("1. ----------------------------------------------");
  print(
    "Vehiculo con más batería: [${vehiculoConMasBateria.id}] ${vehiculoConMasBateria.porcentajeBateria}% de batería",
  );
  print("\n2. ----------------------------------------------");
  // metodos clase Iterable
  //   • first: Devuelve el primer elemento.
  //   • last: Devuelve el último elemento.
  //   • length: Devuelve el número de elementos.
  //   • isEmpty / isNotEmpty: Indican si la colección está vacía o no.
  //   • iterator: Devuelve un objeto Iterator para recorrerlo manualmente mediante moveNext() y current.
  Iterable vehiculosDisponibles = flota.where(
    (vehiculo) => vehiculo.porcentajeBateria > 20 && !vehiculo.enUso,
  );
  print(
    "Vehiculos disponibles con más de 20% de batería ${vehiculosDisponibles.map((vehiculo) => vehiculo.id).toList()}",
  );
  print("\n3.----------------------------------------------");
  User usuario1 = new User(
    "u1",
    "Francesco Direnzo",
    700,
    "francesco@gmail.com",
    true,
  );
  Patinete patineteReservado1 =
      flota[2] as Patinete; // esto es para que no se guarde como vehiculo
  patineteReservado1.enUso = true;

  double costeReserva = patineteReservado1.calcularCosteReserva(15, usuario1);
  print(
    "Coste de reserva de 15m para usuario 1: $costeReserva€ | descuento VIP(-10%): ${usuario1.esVIP}",
  );
  patineteReservado1.actualitzarUbicacion(44.444, 45.5555);
  var (lat, long) = patineteReservado1.obtenerCoordenadas();
  print("Coordenadas actualizadas [lat: $lat] [long: $long]");

  print("\n4.----------------------------------------------");
  try {
    usuario1.recargarSaldo(-10.0);
  } catch (e) {
    print("Error al recargar saldo: $e");
  }
}
