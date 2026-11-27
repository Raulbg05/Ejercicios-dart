import 'dart:io';
import 'dart:math';

void main() {
  int secreto = Random().nextInt(100) + 1;
  int numero = 0;
  int intentos = 0;

  print('Adivina el número entre 1 y 100');

  while (numero != secreto) {
    stdout.write('Tu número: ');
    String entrada = stdin.readLineSync() ?? '';

    try {
      numero = int.parse(entrada);
      intentos++;

      if (numero > secreto) {
        print('Te pasaste');
      } else if (numero < secreto) {
        print('Te quedaste corto');
      }
    } catch (e) {
      print('Escribe un número válido');
    }
  }

  print('¡Enhorabuena! Has acertado en $intentos intentos');
}