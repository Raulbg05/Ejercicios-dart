void main() {
  String frase = 'Hola Mundo';

  if (frase == frase.toUpperCase()) {
    print('Está todo en mayúsculas');
  } else if (frase == frase.toLowerCase()) {
    print('Está todo en minúsculas');
  } else {
    print('No está ni todo en mayúsculas ni todo en minúsculas');
  }

  // String multilínea con triple comilla
  String multilinea = '''
Esta es la primera línea
Esta es la segunda línea
Esta es la tercera línea''';

  print(multilinea);
}