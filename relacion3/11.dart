bool esDNI(String texto) {
  RegExp patron = RegExp(r'^\d{8}[A-Za-z]$');

  if (!patron.hasMatch(texto)) {
    return false;
  }

  int numero = int.parse(texto.substring(0, 8));
  String letra = texto.substring(8).toUpperCase();
  String letras = 'TRWAGMYFPDXBNJZSQVHLCKE';

  return letras[numero % 23] == letra;
}

void main() {
  print(esDNI('12345678Z'));  // true
  print(esDNI('12345678A'));  // false (letra incorrecta)
  print(esDNI('1234567Z'));   // false (faltan dígitos)
}