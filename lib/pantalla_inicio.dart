import 'package:flutter/material.dart';

class PantallaInicio extends StatelessWidget {
  final Function(bool) onCambiarTema;

  PantallaInicio({required this.onCambiarTema});

  @override
  Widget build(BuildContext context) {
    final bool esOscuro =
        Theme.of(context).brightness == Brightness.dark; // Saber el modo actual

    return Scaffold(
      appBar: AppBar(title: Text('Pantalla Principal')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              esOscuro ? 'Modo Oscuro' : 'Modo Claro',
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/configuracion');
              },
              child: Text('Ir a Configuración'),
            ),
          ],
        ),
      ),
    );
  }
}
