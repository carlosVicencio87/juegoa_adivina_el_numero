import 'package:app_pruebas_inicio/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:app_pruebas_inicio/models/nivel_configuracion.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
      void _cambioPantalla() {
        // Verificamos que el widget siga en pantalla antes de navegar
       
          
        
      }
     return Scaffold(
              backgroundColor: Colors.blueAccent,
              appBar: AppBar(
                    centerTitle: true,             
                    title: const Text(
                          "Selecciona el nivel de dificultad",
                          style: TextStyle(
                            fontSize: 23, 
                            fontWeight: FontWeight.bold
                          ),
                  ),
              ),
              body: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 25),
                    BotonMenu(texto: 'FACIL', alPresionar:()=>  
                      Navigator.pushReplacementNamed(
                        context,
                        '/game',
                        arguments: const GameConfig(nivel: 'FACIL', 
                          intentosPermitidos: 5, 
                          rangoMin: 1, 
                          rangoMax: 10)
                      )
                    ),

                    const SizedBox(height: 25),

                    BotonMenu(texto: 'MEDIO', alPresionar:()=>   
                      Navigator.pushReplacementNamed(
                        context,
                        '/game',
                        arguments: const GameConfig(nivel: 'MEDIO', 
                          intentosPermitidos: 8,
                          rangoMin: 1, 
                          rangoMax: 20))),
                    
                    const SizedBox(height: 25),

                    BotonMenu(texto: 'AVANZADO', alPresionar:()=> 
                       Navigator.pushReplacementNamed(
                        context,
                        '/game',
                        arguments: const GameConfig(nivel: 'AVANZADO', 
                          intentosPermitidos: 15, 
                          rangoMin: 1, 
                          rangoMax: 100))),

                    const SizedBox(height: 25),

                    BotonMenu(texto: 'EXTREMO', alPresionar:()=> 
                      Navigator.pushReplacementNamed(
                        context,
                        '/game',
                        arguments: const GameConfig(nivel: 'EXTREMO', 
                          intentosPermitidos: 25, 
                          rangoMin: 1, 
                          rangoMax: 1000))),

                  ],
                ),
              ),
    );
    }
}
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key})
  
  
//   @override
//   Widget build(BuildContext context) {
//      // 2. Definimos la función de cambio de pantalla AQUÍ (dentro de la clase, pero fuera de initState)
//   void _cambioPantalla() {
//     // Verificamos que el widget siga en pantalla antes de navegar
//       Navigator.pushReplacementNamed(context, '/game');
    
//   }
//     // TODO: implement build
//     return Scaffold(
//               appBar: AppBar(
//                     title: const Text(
//                           "Selecciona el nivel de dificultad",
//                           style: TextStyle(
//                             fontSize: 28, 
//                             fontWeight: FontWeight.bold
//                           ),
//                   ),
//               ),
//               body: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     BotonMenu(texto: 'FACIL', alPresionar:()=> _cambioPantalla()),

//                     const SizedBox(height: 15),

//                     BotonMenu(texto: 'MEDIO', alPresionar:()=> _cambioPantalla()),
//                     const SizedBox(height: 15),

//                     BotonMenu(texto: 'AVANZADO', alPresionar:()=> _cambioPantalla()),

//                     const SizedBox(height: 15),

//                     BotonMenu(texto: 'EXTREMO', alPresionar:()=> _cambioPantalla()),

//                   ],
//                 ),
//               ),
//     );
    
//   }
  
// }