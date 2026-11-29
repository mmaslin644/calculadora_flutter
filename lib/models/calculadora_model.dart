
import 'package:flutter/material.dart';

class CalculadoraModel {
  String output = "0";
  double num1 = 0;
  String operacion = "";
  bool limpiarPantalla = false;
  bool esResultado = false; // Variable para indicar si se ha mostrado un resultado
  Color colorPantalla = Colors.black; 
  Color colorbotnes = const Color(0xFF2E2F38); // Color de los botones
  //Distribución de teclado numérico
  final List<List<String>> teclado = [
    ['C', '√', '^', 'sin', 'cos'],
    ['7', '8', '9', '/'],
    ['4', '5', '6', '*'],
    ['1', '2', '3', '-'],
    ['0', '.', '=', '+'], 

  ];
  
}
