import 'dart:io';

void main() {
  Map<String, String> grupoWhatsapp = {
    'Pepe': '111111111',
    'María': '222222222',
    'Ana': '3333333',
  };
  int opcion = 0;

  while (opcion != 5) {
    print('');
    print('1. Incluir persona');
    print('2. Eliminar persona');
    print('3. Buscar persona');
    print('4. Mostrar componentes del grupo');
    print('5. Salir');
    stdout.write('Elige una opción: ');

    String entrada = stdin.readLineSync() ?? '';
    opcion = int.tryParse(entrada) ?? 0;

    switch (opcion) {
      case 1:
        stdout.write('Nombre: ');
        String nombre = stdin.readLineSync() ?? '';
        stdout.write('Teléfono: ');
        String telefono = stdin.readLineSync() ?? '';
        if (grupoWhatsapp.containsKey(nombre)) {
          print('Esa persona ya está en el grupo');
        } else {
          grupoWhatsapp[nombre] = telefono;
          print('Persona añadida');
        }
        break;

      case 2:
        stdout.write('Nombre a eliminar: ');
        String borrar = stdin.readLineSync() ?? '';
        if (grupoWhatsapp.containsKey(borrar)) {
          grupoWhatsapp.remove(borrar);
          print('Persona eliminada');
        } else {
          print('Esa persona no está en el grupo');
        }
        break;

      case 3:
        stdout.write('Nombre a buscar: ');
        String buscar = stdin.readLineSync() ?? '';
        if (grupoWhatsapp.containsKey(buscar)) {
          print('Teléfono de $buscar: ${grupoWhatsapp[buscar]}');
        } else {
          print('Esa persona no está en el grupo');
        }
        break;

      case 4:
        if (grupoWhatsapp.isEmpty) {
          print('El grupo está vacío');
        } else {
          print('El grupo tiene ${grupoWhatsapp.length} personas:');
          grupoWhatsapp.forEach((nombre, telefono) {
            print('$nombre: $telefono');
          });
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