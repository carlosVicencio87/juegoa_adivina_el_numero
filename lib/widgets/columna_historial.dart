import 'package:flutter/material.dart';

import 'package:app_pruebas_inicio/screens/game_screen.dart';

class ColumnaHistorial extends StatelessWidget {
  final String titulo;
  final List<Intento> lista;

  const ColumnaHistorial({
    super.key,
    required this.titulo,
    required this.lista,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            titulo,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: lista.map((intento) {
                Color color;

                switch (intento.tipo) {
                  case TipoResultado.correcto:
                    color = Colors.green;
                    break;
                  case TipoResultado.mayor:
                  case TipoResultado.menor:
                    color = Colors.red;
                    break;
                }

                return Text(
                  "${intento.numero}",
                  style: TextStyle(
                    color: color,
                    fontSize: 18,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}