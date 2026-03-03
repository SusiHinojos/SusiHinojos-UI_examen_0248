import 'package:flutter/material.dart';
// ESTOS SON LOS IMPORT QUE TE FALTAN:
// Deben apuntar a la carpeta 'mispantallas' que se ve en tu imagen
import 'package:myapp/mispantallas/Inicio.dart'; 
import 'package:myapp/mispantallas/pantalla2.dart';
import 'package:myapp/mispantallas/pantalla3.dart';

void main() {
  runApp(const MiParqueMagico());
}

class MiParqueMagico extends StatelessWidget {
  const MiParqueMagico({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jardin de las maravillas',
      // Ruta inicial
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/pantalla2': (context) => const Pantalla2(),
        '/pantalla3': (context) => const Pantalla3(),
      },
    );
  }
}