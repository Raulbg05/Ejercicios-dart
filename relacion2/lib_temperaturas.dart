double maxima(List<double> lista) {
  double max = lista[0];
  for (double t in lista) {
    if (t > max) max = t;
  }
  return max;
}

double minima(List<double> lista) {
  double min = lista[0];
  for (double t in lista) {
    if (t < min) min = t;
  }
  return min;
}

double media(List<double> lista) {
  double suma = 0;
  for (double t in lista) {
    suma += t;
  }
  return suma / lista.length;
}