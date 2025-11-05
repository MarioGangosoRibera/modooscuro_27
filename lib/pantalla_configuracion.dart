import 'package:flutter/material.dart';

class PantallaConfiguracion extends StatefulWidget {
  final Function(bool) onCambiarTema;
  final bool modoOscuroActivo;

  PantallaConfiguracion({
    required this.onCambiarTema,
    required this.modoOscuroActivo,
  });

  @override
  _PantallaConfiguracionState createState() => _PantallaConfiguracionState();
}

class _PantallaConfiguracionState extends State<PantallaConfiguracion> {
  late bool _modoOscuro;

  @override
  void initState() {
    super.initState();
    _modoOscuro = widget.modoOscuroActivo;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Configuración')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Activar modo oscuro', style: TextStyle(fontSize: 18)),
            Switch(
              value: _modoOscuro,
              onChanged: (valor) {
                setState(() => _modoOscuro = valor);
                widget.onCambiarTema(valor); // Llamamos la función global
              },
            ),
          ],
        ),
      ),
    );
  }
}
