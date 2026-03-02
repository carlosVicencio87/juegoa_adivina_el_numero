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
              const SizedBox(height: 10),
             

              Text(
                "Intentos restantes: ",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.yellow,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  /// 🔽 MENOR
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: colorMenor,
                      borderRadius: BorderRadius.circular(30),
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

                  const SizedBox(width: 20),

                  /// 🔢 INPUT EN MEDIO
                  SizedBox(
                    width: 120,
                    child: TextField(
                      controller: controller,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "?",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  /// 🔼 MAYOR
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: colorMayor,
                      borderRadius: BorderRadius.circular(30),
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