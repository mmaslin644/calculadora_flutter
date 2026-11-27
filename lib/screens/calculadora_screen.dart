import 'package:flutter/material.dart';

import '../models/calculadora_model.dart';//Se importa desde la carpeta 'models

//Pantalla principal de la calculadora (estructura inicial temporal)


class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  final CalculadoraModel _modelo = CalculadoraModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora'),
          
      ),
      body: Column(
        children:[
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight, 
              padding: const EdgeInsets.all(24),
              child: Text(
                  _modelo.output,
                  style: const TextStyle(
                    fontSize: 54, 
                    fontWeight: FontWeight.bold
                    ),
                  ),
                ),
             ),
          ],
       ),
    );
  }
}
  
                 
 