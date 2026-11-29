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
              ? const Color(0xFFFFC30D)//FONDO DORADO
            :Colors.transparent, //FONDO TRANSPARENTE
              alignment: Alignment.bottomRight, 
              padding: const EdgeInsets.all(24),
              child: Text(
                  _modelo.output,
                  style:  TextStyle(
                    fontSize: 54, 
                    fontWeight: FontWeight.bold,
                    color: _modelo.esResultado
                      ? const Color(0xFF1E1F26)
                      :_modelo.colorPantalla,
                    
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
                          ? const Color(0xFFFFD166)//color dorado al dar resultado
                          : _modelo.colorbotnes),
                        foregroundColor: _modelo.esResultado
                          ? const Color(0xFF1E1F26)
                          : Colors.white,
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
                              _modelo.output = texto;
                              _modelo.limpiarPantalla= false;

                            }else{
                              _modelo.output +=texto;
                            }
                          }else if(texto == 'C'){
                            _modelo.output= '0';
                            _modelo.num1=0;
                            _modelo.operacion= '';
                            _modelo.limpiarPantalla=false;
                            _modelo.esResultado = false;
                            _modelo.colorPantalla= Colors.black;
                            _modelo.colorbotnes = const Color(0xFF2E2F38);
                          
                          } else if (texto == '.') {
                            _modelo.esResultado = false;  
                            if (_modelo.limpiarPantalla) {
                                 _modelo.output = '0.';
                                 _modelo.limpiarPantalla = false;
                             } else if (!_modelo.output.contains('.')) {
                               _modelo.output += '.';
                             }  
                          } else if ('+-*/'.contains(texto)) {
                            _modelo.esResultado= false;
                            _modelo.num1= double.tryParse(_modelo.output) ?? 0;
                            _modelo.operacion = texto;
                            _modelo.limpiarPantalla = true;

                            if(texto=='+'){
                              _modelo.colorPantalla= Colors.red;
                              _modelo.colorbotnes=Colors.cyan;
                            }else if(texto == '-') {
                              _modelo.colorPantalla=Colors.blue;
                              _modelo.colorbotnes= Colors.cyan;
                            }else if(texto=='*'){
                              _modelo.colorPantalla=Colors.green;
                              _modelo.colorbotnes= Colors.purple;
                            }else if(texto=='/'){
                              _modelo.colorPantalla= Colors.orange;
                              _modelo.colorbotnes=Colors.blue;
                            }
                          } else if (texto == '^' || texto == '√') {
                                _modelo.esResultado = false;
                                _modelo.num1 = double.tryParse(_modelo.output) ?? 0;
                                _modelo.operacion = texto;
                                _modelo.limpiarPantalla = true;
                                if (texto == '^') {
                                  _modelo.colorPantalla = Colors.purple;
                                  _modelo.colorbotnes = Colors.green;
                                } else if (texto == '√') {
                                  _modelo.colorPantalla = Colors.teal;
                                  _modelo.colorbotnes = Colors.pink;
                                }


                          }else if(texto== 'sin' || texto=='cos'){
                            double valorActual=double.tryParse(_modelo.output) ?? 0;
                            double res=0;
                            double radianes=valorActual *(math.pi/180);

                            if(texto=='sin'){
                              res= math.sin(radianes);
                            }else if(texto=='cos'){
                              res=math.cos(radianes);
                            }

                            _modelo.output= res.toString();
                            _modelo.operacion='';
                            _modelo.limpiarPantalla=true;
                            _modelo.esResultado=true;
                            _modelo.colorPantalla= Colors.pink;
                            _modelo.colorbotnes= Colors.teal;

                          }else if(texto== '='){
                            double num2= double.tryParse(_modelo.output) ?? 0;
                            double res=0;

                            if(_modelo.operacion =='+'){
                              res=_modelo.num1 + num2;
                            }else if(_modelo.operacion=='-'){
                              res=_modelo.num1 - num2;
                            }else if(_modelo.operacion=='*'){
                              res=_modelo.num1 * num2;

                            }else if(_modelo.operacion=='/'){
                              if(num2==0){
                                _modelo.output='Error, división por cero';
                                _modelo.operacion='';
                                _modelo.limpiarPantalla=true;
                                _modelo.esResultado=true;
                                return;
                              }
                              res=_modelo.num1 / num2;

                            }else if(_modelo.operacion =='^'){
                              res= math.pow(_modelo.num1, num2).toDouble();
                            }else if(_modelo.operacion=='√'){
                              if(num2<0){
                                _modelo.output='Error,raíz de número negativo';
                                _modelo.operacion='';
                                _modelo.limpiarPantalla=true;
                                _modelo.esResultado=true;
                                return;
                              }
                              res=math.sqrt(num2);
                            }
                            _modelo.output=res.toString();
                            _modelo.operacion='';
                            _modelo.limpiarPantalla=true;
                            _modelo.esResultado=true;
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
