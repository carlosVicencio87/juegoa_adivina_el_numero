import 'dart:math';
import 'package:flutter/material.dart';
import 'package:app_pruebas_inicio/widgets/columna_numeros.dart';
import 'package:app_pruebas_inicio/widgets/columna_historial.dart';

import 'package:flutter/services.dart';
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}
class Intento {
  final int numero;
  final TipoResultado tipo;

  Intento(this.numero, this.tipo);
}

enum TipoResultado {
  correcto,
  mayor,   // debe subir
  menor,   // debe bajar
}
class _GameScreenState extends State<GameScreen> {

  /// 🎚 DIFICULTAD CONTROLADA POR SLIDER
  double dificultad = 1;

  int rangoMin = 1;
  int rangoMax = 10;
  int intentosRestantes = 5;

  late int numeroSecreto;

  final TextEditingController controller = TextEditingController();

  List<int> listaMenores = [];
  List<int> listaMayores = [];
  //List<int> historial = [];
  List<Intento> historial = [];
  @override
  void initState() {
    super.initState();
    _configurarJuego();
  }

  void _configurarJuego() {
    rangoMin = 1;  
    setState(() {
      switch (dificultad.toInt()) {
        case 1:
          rangoMax = 10;
          intentosRestantes = 5;
          break;
        case 2:
          rangoMax = 20;
          intentosRestantes = 8;
          break;
        case 3:
          rangoMax = 50;
          intentosRestantes = 12;
          break;
        case 4:
          rangoMax = 100;
          intentosRestantes = 20;
          break;
      }

      numeroSecreto =Random().nextInt(rangoMax - rangoMin + 1) + rangoMin;
      print("Dificultad: $nombreDificultad");
      print("Rango: $rangoMin - $rangoMax");
      print("Intentos: $intentosRestantes");
      print("Número secreto: $numeroSecreto");
      listaMenores.clear();
      listaMayores.clear();      
    });
  }

 void _verificarNumero(int numero) {
  if (intentosRestantes <= 0) return;

  setState(() {
    intentosRestantes--;
    
    print("Jugador ingresó: $numero");
    print("Número secreto: $numeroSecreto");

    if (numero < numeroSecreto) {
      listaMayores.add(numero);
      historial.add(Intento(numero, TipoResultado.mayor));
      print("Resultado: Es menor");
    } else if (numero > numeroSecreto) {
      listaMenores.add(numero);
      historial.add(Intento(numero, TipoResultado.menor));
      print("Resultado: Es mayor");
    } else {
      historial.add(Intento(numero, TipoResultado.correcto));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("¡Numero adividado!")),
      );

      _configurarJuego();
    }

    print("Intentos restantes: $intentosRestantes");
  });

  controller.clear();
}
  String get nombreDificultad {
    switch (dificultad.toInt()) {
      case 1:
        return "Fácil";
      case 2:
        return "Normal";
      case 3:
        return "Difícil";
      case 4:
        return "Extremo";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,

      appBar: AppBar(
        title: const Text("Adivina el Número"),
        centerTitle: true,
      ),

      body:
       Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [            
            
            
            /// INPUT + INTENTOS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 150,
                  child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    labelText: "Número",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onSubmitted: (value) {
                    if (value.isEmpty) return;

                    int? numero = int.tryParse(value);
                    if (numero == null) return;

                    if (numero >= rangoMin && numero <= rangoMax) {
                      _verificarNumero(numero);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Número fuera de rango!")),
                      );                      
                    }
                  },
                ),),
                
                Container(
                  margin: const EdgeInsets.only(left: 25),
                  child: Text(
                    "Intentos restantes:\n$intentosRestantes",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            
            /// COLUMNAS
           Flexible(
              child: Padding(
                padding: const EdgeInsets.only(top: 43),
                child: Row(
                  children: [

                    Expanded(
                      child: ColumnaNumeros(
                        titulo: "Menor que",
                        lista: listaMenores,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ColumnaNumeros(
                        titulo: "Mayor que",
                        lista: listaMayores,
                      ),
                    ),

                    const SizedBox(width: 10),

                   Expanded(
                      child: ColumnaHistorial(
                        titulo: "Historial",
                        lista: historial,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            /// SLIDER DIFICULTAD
            Flexible(child:Padding(padding: const EdgeInsets.only(top:25),
              child:Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    nombreDificultad,
                    style: const TextStyle(color: Colors.white),
                  ),
                  Slider(
                    value: dificultad,
                    min: 1,
                    max: 4,
                    divisions: 3,
                    onChanged: (value) {
                      dificultad = value;
                      _configurarJuego();
                    },
                  ),
                ],
              )                       
            )
            )
          
          ],
            ),
          ),
    );
  }

  
}