import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('''
Seleccione una opción:
1. Calcular distancia recorrida (MRU)
2. Calcular promedio de estudiante
3. Calcular puntaje de equipo de fútbol
4. Calcular planilla de empleado
5. Calcular hipotenusa de triángulo rectángulo
6. Convertir temperatura Celsius a Fahrenheit
7. Salir
''');

    stdout.write('Ingrese su opción: ');
    String? input = stdin.readLineSync();
    int? opcion = int.tryParse(input ?? '');

    if (opcion == null || opcion < 1 || opcion > 7) {
      print('Opción inválida. Por favor, intente de nuevo.\n');
      continue;
    }

    if (opcion == 7) {
      print('Saliendo del programa. ¡Hasta luego!');
      break;
    }

    switch (opcion) {
      case 1:
        calcularDistancia();
        break;
      case 2:
        calcularPromedio();
        break;
      case 3:
        calcularPuntajeFutbol();
        break;
      case 4:
        calcularPlanillaEmpleado();
        break;
      case 5:
        calcularHipotenusa();
        break;
      case 6:
        convertirCelsiusAFahrenheit();
        break;
    }

    print(''); // Línea en blanco para separar iteraciones
  }
}

void calcularDistancia() {
  stdout.write('Ingrese la velocidad en m/s: ');
  double? velocidad = double.tryParse(stdin.readLineSync() ?? '');
  if (velocidad == null) {
    print('Entrada inválida para velocidad.');
    return;
  }

  stdout.write('Ingrese el tiempo en segundos: ');
  double? tiempo = double.tryParse(stdin.readLineSync() ?? '');
  if (tiempo == null) {
    print('Entrada inválida para tiempo.');
    return;
  }

  double distancia = velocidad * tiempo;
  print('La distancia recorrida es: ${distancia.toStringAsFixed(2)} metros');
}

void calcularPromedio() {
  List<double> notas = [];
  for (int i = 1; i <= 3; i++) {
    stdout.write('Ingrese la nota $i: ');
    double? nota = double.tryParse(stdin.readLineSync() ?? '');
    if (nota == null) {
      print('Entrada inválida para la nota $i.');
      return;
    }
    notas.add(nota);
  }
  double promedio = notas.reduce((a, b) => a + b) / notas.length;
  print('El promedio del semestre es: ${promedio.toStringAsFixed(2)}');
}

void calcularPuntajeFutbol() {
  stdout.write('Ingrese la cantidad de partidos ganados: ');
  int? ganados = int.tryParse(stdin.readLineSync() ?? '');
  if (ganados == null) {
    print('Entrada inválida para partidos ganados.');
    return;
  }

  stdout.write('Ingrese la cantidad de partidos empatados: ');
  int? empatados = int.tryParse(stdin.readLineSync() ?? '');
  if (empatados == null) {
    print('Entrada inválida para partidos empatados.');
    return;
  }

  stdout.write('Ingrese la cantidad de partidos perdidos: ');
  int? perdidos = int.tryParse(stdin.readLineSync() ?? '');
  if (perdidos == null) {
    print('Entrada inválida para partidos perdidos.');
    return;
  }

  int puntos = (ganados * 3) + (empatados * 1) + (perdidos * 0);

  print('\n--- Resumen del torneo ---');
  print('Partidos ganados   : $ganados');
  print('Partidos empatados : $empatados');
  print('Partidos perdidos  : $perdidos');
  print('Puntaje total      : $puntos puntos');
}

void calcularPlanillaEmpleado() {
  stdout.write('Ingrese el nombre del empleado: ');
  String? nombre = stdin.readLineSync();
  if (nombre == null || nombre.isEmpty) {
    print('Entrada inválida para el nombre.');
    return;
  }

  stdout.write('Ingrese la cantidad de horas laboradas en el mes: ');
  double? horas = double.tryParse(stdin.readLineSync() ?? '');
  if (horas == null) {
    print('Entrada inválida para horas laboradas.');
    return;
  }

  stdout.write('Ingrese la tarifa por hora: ');
  double? tarifa = double.tryParse(stdin.readLineSync() ?? '');
  if (tarifa == null) {
    print('Entrada inválida para tarifa por hora.');
    return;
  }

  double totalDevengado = horas * tarifa;

  print('\n--- Planilla del Empleado ---');
  print('Nombre del empleado      : $nombre');
  print('Horas laboradas en el mes: $horas');
  print('Total devengado          : \$${totalDevengado.toStringAsFixed(2)}');
}

void calcularHipotenusa() {
  stdout.write('Ingrese el valor del cateto a: ');
  double? a = double.tryParse(stdin.readLineSync() ?? '');
  if (a == null) {
    print('Entrada inválida para cateto a.');
    return;
  }

  stdout.write('Ingrese el valor del cateto b: ');
  double? b = double.tryParse(stdin.readLineSync() ?? '');
  if (b == null) {
    print('Entrada inválida para cateto b.');
    return;
  }

  double h = sqrt(pow(a, 2) + pow(b, 2));

  print('\n--- Resultado ---');
  print('Cateto a       : $a');
  print('Cateto b       : $b');
  print('Hipotenusa (H) : ${h.toStringAsFixed(2)}');
}

void convertirCelsiusAFahrenheit() {
  stdout.write('Ingrese la temperatura en grados Celsius (°C): ');
  double? celsius = double.tryParse(stdin.readLineSync() ?? '');
  if (celsius == null) {
    print('Entrada inválida para temperatura.');
    return;
  }

  double fahrenheit = (celsius * 1.8) + 32;

  print('\n--- Conversión de Temperatura ---');
  print('Temperatura en Celsius   : $celsius°C');
  print('Temperatura en Fahrenheit: ${fahrenheit.toStringAsFixed(2)}°F');
}
