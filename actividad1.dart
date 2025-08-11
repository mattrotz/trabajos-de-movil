import 'dart:io';
import 'dart:math';

void main() {
  // 1. Distancia recorrida (MRU)
  print('=== 1. Distancia recorrida (MRU) ===');
  stdout.write('Velocidad constante (m/s): ');
  final v = double.parse(stdin.readLineSync()!);
  stdout.write('Tiempo (s): ');
  final t = double.parse(stdin.readLineSync()!);
  final d = v * t;
  print('Distancia recorrida: ${d.toStringAsFixed(2)} m\n');

  // 2. Promedio de notas
  print('=== 2. Promedio de notas ===');
  stdout.write('Nota 1: ');
  final n1 = double.parse(stdin.readLineSync()!);
  stdout.write('Nota 2: ');
  final n2 = double.parse(stdin.readLineSync()!);
  stdout.write('Nota 3: ');
  final n3 = double.parse(stdin.readLineSync()!);
  final promedio = (n1 + n2 + n3) / 3;
  print('Promedio del semestre: ${promedio.toStringAsFixed(2)}\n');

  // 3. Puntaje de fútbol
  print('=== 3. Puntaje de fútbol ===');
  stdout.write('Partidos ganados: ');
  final ganados = int.parse(stdin.readLineSync()!);
  stdout.write('Partidos perdidos: ');
  final perdidos = int.parse(stdin.readLineSync()!);
  stdout.write('Partidos empatados: ');
  final empatados = int.parse(stdin.readLineSync()!);
  final puntos = ganados * 3 + empatados * 1;
  print('Resumen del equipo:');
  print('  Ganados: $ganados');
  print('  Perdidos: $perdidos');
  print('  Empatados: $empatados');
  print('  Puntos totales: $puntos\n');

  // 4. Planilla de empleado
  print('=== 4. Planilla de empleado ===');
  stdout.write('Nombre del empleado: ');
  final nombre = stdin.readLineSync()!;
  stdout.write('Horas laboradas en el mes: ');
  final horas = double.parse(stdin.readLineSync()!);
  stdout.write('Tarifa por hora: ');
  final tarifa = double.parse(stdin.readLineSync()!);
  final totalDevengado = horas * tarifa;
  print('Planilla:');
  print('  Nombre: $nombre');
  print('  Horas trabajadas: $horas');
  print('  Total devengado: \$${totalDevengado.toStringAsFixed(2)}\n');

  // 5. Hipotenusa
  print('=== 5. Hipotenusa de triángulo rectángulo ===');
  stdout.write('Cateto a: ');
  final a = double.parse(stdin.readLineSync()!);
  stdout.write('Cateto b: ');
  final b = double.parse(stdin.readLineSync()!);
  final h = sqrt(pow(a, 2) + pow(b, 2));
  print('Hipotenusa: ${h.toStringAsFixed(2)}\n');

  // 6. Celsius a Fahrenheit
  const celsius = 70.0;
  final fahrenheit = (celsius * 1.8) + 32;
  print('=== 6. Conversión de temperatura ===');
  print('$celsius°C = ${fahrenheit.toStringAsFixed(1)}°F');
}