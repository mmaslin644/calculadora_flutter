class CalculadoraModel {
  String output = "0";
  double num1 = 0;
  String operacion = "";

  //Distribución de teclado numérico
  final List<List<String>> teclado = [
    ['C'],
    ['7', '8', '9', '/'],
    ['4', '5', '6', '*'],
    ['1', '2', '3', '-'],
    ['0', '.', '=', '+'],
  ];
  
}