bool esColorRGB(String texto) {
  RegExp patron = RegExp(r'^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$');
  return patron.hasMatch(texto);
}

void main() {
  print(esColorRGB('#4F6'));     // true
  print(esColorRGB('#982A3B'));  // true
  print(esColorRGB('red'));      // false
  print(esColorRGB('987s'));     // false
  print(esColorRGB('882244'));   // false
}