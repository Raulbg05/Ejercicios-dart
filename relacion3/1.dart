import 'dart:io';

void main() {
  stdout.write('Introduce un número: ');
  String entrada = stdin.readLineSync() ?? '';

  try {
    int n = int.parse(entrada);
    int suma = 0;

    for (int i = 1; i <= n; i++) {
      suma += i;
    }

    print('La suma de los $n primeros números es $suma');
  } catch (e) {
    print('Error: no has introducido un número entero válido');
  }
}