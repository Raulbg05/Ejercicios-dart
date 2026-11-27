bool esURL(String texto) {
  RegExp patron = RegExp(r'^https?://([\w-]+\.)+[a-zA-Z]{2,}(/\S*)?$');
  return patron.hasMatch(texto);
}

void main() {
  print(esURL('https://www.google.com'));         // true
  print(esURL('http://ejemplo.es/pagina/uno'));   // true
  print(esURL('www.google.com'));                 // false
  print(esURL('hola mundo'));                     // false
}