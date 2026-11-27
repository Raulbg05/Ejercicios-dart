import 'dart:io';

void main() {
  stdout.write('Escribe una frase: ');
  String frase = stdin.readLineSync() ?? '';

  // Palabras en orden contrario
  String palabrasAlReves = frase.split(' ').reversed.join(' ');
  print('Palabras al revés: $palabrasAlReves');

  // Caracteres en orden contrario
  String caracteresAlReves = frase.split('').reversed.join();
  print('Caracteres al revés: $caracteresAlReves');

  // Palíndromo: ignoramos espacios y mayúsculas
  String limpia = frase.toLowerCase().replaceAll(' ', '');
  String limpiaAlReves = limpia.split('').reversed.join();

  if (limpia == limpiaAlReves) {
    print('Es un palíndromo');
  } else {
    print('No es un palíndromo');
  }
}