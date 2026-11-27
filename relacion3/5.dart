enum Color { rojo, verde, azul }

void main() {
  // Conversión de String a int, double y bool con parse()
  int entero = int.parse('25');
  double decimal = double.parse('3.1416');
  bool booleano = bool.parse('true');

  print('Entero: $entero');
  print('Decimal: $decimal');
  print('Booleano: $booleano');

  // List, Map y Set no tienen parse() directo.
  // Para una lista podemos separar el texto con split() y convertir cada trozo.
  String textoLista = '1,2,3';
  List<int> lista = textoLista.split(',').map(int.parse).toList();
  print('Lista: $lista');

  // Un Set se puede crear a partir de una lista
  Set<int> conjunto = lista.toSet();
  print('Set: $conjunto');

  // Un enum se busca por su nombre con byName()
  Color color = Color.values.byName('verde');
  print('Enum: $color');

  // Formato de un double al convertirlo a String
  double numero = 3.14159265;
  print(numero.toString());
  print(numero.toStringAsFixed(2));       // 2 decimales
  print(numero.toStringAsPrecision(3));   // 3 cifras en total
  print(numero.toStringAsExponential(2)); // notación científica
}