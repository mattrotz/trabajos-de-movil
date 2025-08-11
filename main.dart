import 'dart:io';

void main() {
  // NOTE: Variables
  // var i = 5;
  // var age ="35";
  // var bool = true;
  // int num =10;
  // double doubleNum = 10.5;
  // String string = "C team";

  // const pi = 3.14;
  // final String Country = "Colombia";

  // dynamic variable = "Hello";

  // print(variable);
  // variable = 10;
  // print(variable);

  // NOTE: colecciones de datos

  // NOTE: listas
  // List<String> names = ["Alice", "Bob", "Charlie"];
  // names.add("David");
  // print(names);
  // names.remove("Bob");
  // print(names);
  // names.insert(1, "Eve");
  // print(names);


  // NOTE: Map
  // Map<String, int> ages = {
  //   "Alice": 25,
  //   "Bob": 30,
  //   "Charlie": 35
  // };

  // print(ages["Alice"]);


  // NOTE: Sets
  // Set<String> uniqueNames = {"Alice", "Bob", "Charlie"};
  // uniqueNames.add("David");
  // print(uniqueNames);
  // uniqueNames.remove("Bob");
  // print(uniqueNames);


  // NOTE: input
  // print("Enter your name: ");
  // String? name = stdin.readLineSync();
  // print("Enter your age: ");
  // int? age = int.tryParse(stdin.readLineSync()!);
  // print("Hello $name, you are $age years old");

  // NOTE: Mates de primaria
  int descontar = 25;

  print("Ingrese el costo de la prenda: ");
  int costo_prenda= int.parse(stdin.readLineSync()!);

  double total2 = (costo_prenda * ((100-descontar)/100))+(costo_prenda*(19/100));

  print("El precio es $total2");
  

}