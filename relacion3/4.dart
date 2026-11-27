enum Color { rojo, verde, azul }

void main() {
  String texto = 'Valor: ';

  int entero = 10;
  double decimal = 3.14;
  bool booleano = true;
  List<int> lista = [1, 2, 3];
  Map<String, int> mapa = {'a': 1, 'b': 2};
  Color color = Color.rojo;
  Set<int> conjunto = {4, 5, 6};

  print(texto + entero.toString());
  print(texto + decimal.toString());
  print(texto + booleano.toString());
  print(texto + lista.toString());
  print(texto + mapa.toString());
  print(texto + color.toString());
  print(texto + conjunto.toString());
}