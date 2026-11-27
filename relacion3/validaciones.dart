bool esColorRGB(String texto) {
  RegExp patron = RegExp(r'^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$');
  return patron.hasMatch(texto);
}

bool esURL(String texto) {
  RegExp patron = RegExp(r'^https?://([\w-]+\.)+[a-zA-Z]{2,}(/\S*)?$');
  return patron.hasMatch(texto);
}

bool esEmail(String texto) {
  RegExp patron = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  return patron.hasMatch(texto);
}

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