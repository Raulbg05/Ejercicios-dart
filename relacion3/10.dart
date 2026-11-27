bool esEmail(String texto) {
  RegExp patron = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  return patron.hasMatch(texto);
}

void main() {
  print(esEmail('ruben@gmail.com'));      // true
  print(esEmail('ana.lopez@correo.es'));  // true
  print(esEmail('ruben@gmail'));          // false
  print(esEmail('ruben.gmail.com'));      // false
}