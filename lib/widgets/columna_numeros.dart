import 'package:flutter/material.dart';

class ColumnaNumeros extends StatelessWidget {

  final String titulo;
  final List<int> lista;

  const ColumnaNumeros({
    super.key,
    required this.titulo,
    required this.lista,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 250, // 👈 ALTURA LIMITADA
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

          /// SCROLL SOLO INTERNO
          Expanded(
            child: ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                return Text(
                  "${lista[index]}",
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 18,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}