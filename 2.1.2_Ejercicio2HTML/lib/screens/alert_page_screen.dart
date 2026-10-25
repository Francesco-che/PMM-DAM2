import 'package:flutter/material.dart';

class AlertPage extends StatelessWidget {
  const AlertPage({super.key});

  void _mostrarAlert(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
          title: const Text('Títol de l\'alerta'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Aquest és el contingut de l\'alerta personalitzable.'),
              FlutterLogo(size: 50.0),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel·lar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Ok'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Alert'),
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 255, 143, 15),
            foregroundColor: Colors.white,
            shape: const StadiumBorder(),
          ),
          onPressed: () => _mostrarAlert(context),
          child: const Text('Botó Àlerta'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.pop(context); // Regresa a la pantalla anterior
        },
      ),
    );
  }
}