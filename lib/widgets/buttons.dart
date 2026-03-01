import 'package:flutter/material.dart';

class BotonMenu extends StatelessWidget{

  final String texto;
  final VoidCallback alPresionar;
  final Color color;
  const BotonMenu({
       super.key,
       required this.texto,
       required this.alPresionar,
       this.color=Colors.blueGrey
  });
   @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: SizedBox(
      width: double.infinity,
      height: 89,
      child: ElevatedButton(onPressed: alPresionar, child: 
        Text(
          texto,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          )
      ),
    ),
    );
    
  }
}