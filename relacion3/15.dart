void main() {
  // 1. Parsear una URI y sacar sus partes
  String texto =
      'https://www.ejemplo.com:8080/buscar/libros?titulo=dart&autor=google#capitulo2';
  Uri uri = Uri.parse(texto);

  print('Scheme: ${uri.scheme}');
  print('Host: ${uri.host}');
  print('Path: ${uri.path}');
  print('Fragment: ${uri.fragment}');
  print('Origin: ${uri.origin}');
  print('Parámetros: ${uri.queryParameters}');

  // 2. Decodificar una URI con caracteres codificados
  String codificada = 'https://www.ejemplo.com/mi%20carpeta/archivo%20uno.txt';
  print('Decodificada: ${Uri.decodeFull(codificada)}');

  // 3. Construir una URI definiendo cada parte
  Uri nueva = Uri(
    scheme: 'https',
    host: 'www.miweb.es',
    path: '/productos/lista',
    queryParameters: {'categoria': 'libros', 'pagina': '2'},
    fragment: 'inicio',
  );
  print('URI construida: $nueva');

  // 4. Otro tipo de URI: un correo
  Uri correo = Uri.parse('mailto:ruben@gmail.com');
  print('Scheme: ${correo.scheme}');
  print('Path: ${correo.path}');
}