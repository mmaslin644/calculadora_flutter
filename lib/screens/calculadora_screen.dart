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
              color: _modelo.esResultado 
                  ? const Color(0xFFFF3CD)//FONDO CLARO DORADO AL DAR EL RESULTADO
                  : Colors.transparent,//FONDO TRANSPARENTE CUANDO NO HAY RESULTADO
              alignment: Alignment.bottomRight, 
              padding: const EdgeInsets.all(24),
              child: Text(
                  _modelo.output,
                  style:  TextStyle(
                    fontSize: 54, 
                    fontWeight: FontWeight.bold,
                    color: _modelo.esResultado 
                    ? const Color(0xFF1E1F26)
                    : _modelo.colorPantalla,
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
                        backgroundColor: _modelo.esResultado
                          ? const Color(0xFFFFD166)//Color claro/dorado) //FONDO CLARO
                        : (texto == 'C' 
                         ? const Color(0xFF4E505F)
                         : const Color(0xFF2E2F38)),
                        foregroundColor: _modelo.esResultado
                          ? const Color(0xFF1E1F26)//Color oscuro) //TEXTO OSCURO
                          : Colors.white,//TEXTO BLANCO
                          padding: const EdgeInsets.all(22),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            if('0123456789'.contains(texto)){
                              _modelo.esResultado = false;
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
                              _modelo.esResultado = false;
                              _modelo.colorPantalla = Colors.black;
                            }else if(texto == '.'){
                              _modelo.esResultado = false;  
                              if(_modelo.limpiarPantalla){
                                _modelo.output = '0.';
                                _modelo.limpiarPantalla = false;
                              } else if( !_modelo.output.contains('.')){
                                _modelo.output += '.';

                             }  _
                                
                            }else if('+-*/^√' .contains(texto)){
                              _modelo.esResultado = false;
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
                            } else if (texto == '=') {
                                double num2 = double.tryParse(_modelo.output) ?? 0;
                                double res = 0;

                                if(_modelo.operacion == '+'){
                                  res = _modelo.num1 + num2;
                                } else if(_modelo.operacion == '-'){
                                  res = _modelo.num1 - num2;
                                } else if(_modelo.operacion == '*'){
                                  res = _modelo.num1 * num2;
                                } else if(_modelo.operacion == '/'){
                                  if(num2 == 0){
                                    _modelo.output = 'Error: División por cero';
                                    _modelo.operacion = '';
                                    _modelo.limpiarPantalla = true; 
                                    _modelo.esResultado = true;
                                    return;
                                  }
                                  res = _modelo.num1 / num2;

                                } else if(_modelo.operacion == '^'){
                                  res = math.pow(_modelo.num1, num2).toDouble();
                                } else if(_modelo.operacion == '√'){
                                  if(num2 < 0){
                                    _modelo.output = 'Error: Raíz cuadrada de número negativo';
                                    _modelo.operacion = '';
                                    _modelo.limpiarPantalla = true; 
                                    _modelo.esResultado = true;
                                    return;
                                  }
                                  res = math.sqrt(num2);
                                }

                                _modelo.output = res.toString();
                                _modelo.operacion = '';
                                _modelo.esResultado= false;
                                
                                _modelo.limpiarPantalla = true;
                                
                             

                     
                       
                    }else if (texto == '=') {
                        double num2 = double.tryParse(_modelo.output) ?? 0;
                        double res = 0;

                        if(_modelo.operacion == '+'){
                          res = _modelo.num1 + num2;
                        } else if(_modelo.operacion == '-'){
                          res = _modelo.num1 - num2;
                        } else if(_modelo.operacion == '*'){
                          res = _modelo.num1 * num2;
                        } else if(_modelo.operacion == '/'){
                          if(num2 == 0){
                            _modelo.output = 'Error: División por cero';
                            _modelo.operacion = '';
                            _modelo.limpiarPantalla = true;
                            _modelo.esResultado = true; 
                            return;
                          }
                          res = _modelo.num1 / num2;
                        } else if(_modelo.operacion == '^'){
                          res = math.pow(_modelo.num1, num2).toDouble();
                        } else if(_modelo.operacion == '√'){
                          if(num2 < 0){
                            _modelo.output = 'Error: Raíz cuadrada de número negativo';
                            _modelo.operacion = '';
                            _modelo.limpiarPantalla = true;
                            _modelo.esResultado = true; 
                            return;
                          }
                          res = math.sqrt(num2);
                        }

                        _modelo.output = res.toString();
                        _modelo.operacion = '';
                        _modelo.limpiarPantalla = true;
                        _modelo.esResultado = true;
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
