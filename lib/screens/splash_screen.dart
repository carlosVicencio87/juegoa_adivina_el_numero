import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// 1. La constante fuera de la clase para que sea fácil de encontrar
const tiempoDuracion = Duration(seconds: 5);

class _SplashScreenState extends State<SplashScreen> {
  
  // 2. Definimos la función de cambio de pantalla AQUÍ (dentro de la clase, pero fuera de initState)
  void _cambioPantalla() {
    // Verificamos que el widget siga en pantalla antes de navegar
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/game');
    }
  }

  @override
  void initState() {
    super.initState();
    // 3. El Timer solo llama a la función que creamos arriba
    Timer(tiempoDuracion, _cambioPantalla);
  }

  @override
  Widget build(BuildContext context) { // 4. El build va solito, no dentro de initState
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Adivina el número",
              style: TextStyle(
                fontSize: 28, 
                fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 20),
            // Asegúrate de que tu carpeta sea 'srcs' o 'assets' según tu pubspec.yaml
            Image.asset(
              'assets/logo_demo.png',
              width: 150, // Lo subí a 150 porque 40 es muy pequeñito
            ),
          ],
        ),
      ),
    );
  }
}