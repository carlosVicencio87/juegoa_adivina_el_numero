import 'package:app_pruebas_inicio/widgets/buttons.dart';
import 'package:flutter/material.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key})
  
  @override
  Widget build(BuildContext context) {
     // 2. Definimos la función de cambio de pantalla AQUÍ (dentro de la clase, pero fuera de initState)
  void _cambioPantalla() {
    // Verificamos que el widget siga en pantalla antes de navegar
      Navigator.pushReplacementNamed(context, '/game');
    
  }
    // TODO: implement build
    return Scaffold(
              appBar: AppBar(
                    title: const Text(
                          "Selecciona el nivel de dificultad",
                          style: TextStyle(
                            fontSize: 28, 
                            fontWeight: FontWeight.bold
                          ),
                  ),
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    BotonMenu(texto: 'FACIL', alPresionar:()=> _cambioPantalla()),

                    const SizedBox(height: 15),

                    
                  ],
                ),
              ),
    );
    
  }
}