import 'package:flutter/material.dart';
import 'package:modooscuro_27/pantalla_inicio.dart';
import 'pantalla_configuracion.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _modoTema = ThemeMode.light;

  void _cambiarTema(bool modoOscuro) {
    setState(() {
      _modoTema = modoOscuro ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modo Oscuro Global',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _modoTema,
      routes: {
        '/': (context) => PantallaInicio(onCambiarTema: _cambiarTema),
        '/configuracion': (context) => PantallaConfiguracion(
              onCambiarTema: _cambiarTema,
              modoOscuroActivo: _modoTema == ThemeMode.dark,
            ),
      },
      initialRoute: '/',
    );
  }
}
