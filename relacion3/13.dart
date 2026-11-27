import 'dart:io';

void main() {
  List<String> colores = ['rojo', 'verde', 'azul'];
  int opcion = 0;

  while (opcion != 5) {
    print('');
    print('1. Incluir color');
    print('2. Eliminar color');
    print('3. Buscar color');
    print('4. Mostrar lista de colores');
    print('5. Salir');
    stdout.write('Elige una opción: ');

    String entrada = stdin.readLineSync() ?? '';
    opcion = int.tryParse(entrada) ?? 0;

    switch (opcion) {
      case 1:
        stdout.write('Color a incluir: ');
        String nuevo = stdin.readLineSync() ?? '';
        // Si no comprobamos esto, el mismo color se podría añadir dos veces.
        // Eso sería un comportamiento erróneo, así que lo evitamos con contains().
        if (colores.contains(nuevo)) {
          print('Ese color ya está en la lista');
        } else {
          colores.add(nuevo);
          print('Color añadido');
        }
        break;

      case 2:
        stdout.write('Color a eliminar: ');
        String borrar = stdin.readLineSync() ?? '';
        if (colores.contains(borrar)) {
          colores.remove(borrar);
          print('Color eliminado');
        } else {
          print('Ese color no está en la lista');
        }
        break;

      case 3:
        stdout.write('Color a buscar: ');
        String buscar = stdin.readLineSync() ?? '';
        int posicion = colores.indexOf(buscar);
        if (posicion == -1) {
          print('Ese color no está en la lista');
        } else {
          print('El color está en la posición $posicion');
        }
        break;

      case 4:
        if (colores.isEmpty) {
          print('La lista está vacía');
        } else {
          print('Colores: $colores');
        }
        break;

      case 5:
        print('Adiós');
        break;

      default:
        print('Opción no válida');
    }
  }
}