import 'dart:io';

void main() {
  stdout.write('Escribe una frase: ');
  String frase = stdin.readLineSync() ?? '';

  stdout.write('Escribe una subcadena: ');
  String subcadena = stdin.readLineSync() ?? '';

  if (frase.contains(subcadena)) {
    print('La subcadena está en la frase');
    print('Primera posición: ${frase.indexOf(subcadena)}');
    print('Última posición: ${frase.lastIndexOf(subcadena)}');
  } else {
    print('La subcadena no está en la frase');
  }
}