import 'package:flutter/material.dart';
import 'package:app_pruebas_inicio/models/nivel_configuracion.dart';
import 'package:app_pruebas_inicio/widgets/buttons.dart';

class GameScreen extends StatefulWidget {
  final GameConfig config;

  const GameScreen({super.key, required this.config});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  Color colorMayor = Colors.grey;
  Color colorMenor = Colors.grey;

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.blueAccent,

      appBar: AppBar(
        title: Text("Dificultad: ${widget.config.nivel}"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child:   Column(
            children: [
              const SizedBox(height: 30),          
              Text(
                "Ingresa un número entre "
                "${widget.config.rangoMin} y ${widget.config.rangoMax}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 40),

              /// 🔼🔽 Indicadores
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /// Menor
                  Container(
                    width: 115,
                    height: 115,
                    decoration: BoxDecoration(
                      color: colorMenor,
                      borderRadius: BorderRadius.circular(34),
                    ),
                    child: const Center(
                      child: Text(
                        "<",
                        style: TextStyle(
                          fontSize: 34,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
 
                  /// Mayor
                  Container(
                    width: 115,
                    height: 115,
                    decoration: BoxDecoration(
                      color: colorMayor,
                      borderRadius: BorderRadius.circular(34),
                    ),
                    child: const Center(
                      child: Text(
                        ">",
                        style: TextStyle(
                          fontSize: 34,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 40),

              /// 🔢 Input
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Ingresa tu número",
                ),
              ),

              const SizedBox(height: 20),

              BotonMenu(texto: 'PROBAR', alPresionar:(){
                  // Esto muestra el "Toast" (SnackBar) en la parte inferior
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Has seleccionado el nivel FÁCIL"),
                      duration: Duration(seconds: 2),
                      backgroundColor: Colors.blueAccent,
                    ),
                  );
                },
              ),
            ],
        ),
        )
      
      ),
    );
  }
}