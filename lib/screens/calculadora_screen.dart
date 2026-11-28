import 'package:flutter/material.dart';
import 'dart:math'as math;

import '../models/calculadora_model.dart';//Se importa desde la carpeta 'models

//Pantalla principal de la calculadora 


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
          //pantalla de salida
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight, 
              padding: const EdgeInsets.all(24),
              child: Text(
                  _modelo.output,
                  style:  TextStyle(
                    fontSize: 54, 
                    fontWeight: FontWeight.bold,
                    color: _modelo.colorPantalla,
                    ),
                  ),
                ),
             ),
          //teclado
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: _modelo.teclado.map((fila) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: fila.map((texto){
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: texto == 'C' 
                         ? const Color(0xFF4E505F)
                         : const Color(0xFF2E2F38),
                        foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(22),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                     
                    if('0123456789'.contains(texto)){
                      if(_modelo.output == '0' || _modelo.limpiarPantalla){      
                        _modelo.output =texto;
                        _modelo.limpiarPantalla =false;                        
                      } else {  
                          _modelo.output += texto;
                        
                      }
                    } else if(texto == 'C'){
                      _modelo.output = '0';
                      _modelo.num1 = 0;
                      _modelo.operacion = '';
                      _modelo.limpiarPantalla = false;
                      _modelo.colorPantalla = Colors.black;
                    }else if(texto == '.'){
                      if(_modelo.limpiarPantalla){
                        _modelo.output = '0.';
                        _modelo.limpiarPantalla = false;
                      }else if (!_modelo.output.contains('.')){
                        _modelo.output += '.';
                      }
                    }else if('+-*/'.contains(texto)){
                      _modelo.num1 = double.tryParse(_modelo.output) ?? 0;
                      _modelo.operacion = texto;
                      _modelo.limpiarPantalla = true;

                      if(texto == '+'){
                        _modelo.colorPantalla = Colors.red;
                      } else if(texto == '-'){
                        _modelo.colorPantalla = Colors.blue;
                      } else if(texto == '*'){
                        _modelo.colorPantalla = Colors.green;
                      } else if(texto == '/'){
                        _modelo.colorPantalla = Colors.orange;
                      } else if(texto == '^'){
                        _modelo.colorPantalla = Colors.purple;
                      } else if(texto == '√'){
                        _modelo.colorPantalla = Colors.teal;
                      }
                       
                    }
                  });
                },
                child: Text(
                  texto,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                   ),
                 ),
                ),
               ),
              );
            }).toList(),
           );
          }).toList(),
         ),
        ),
      ],
    ),
  );
}
}
