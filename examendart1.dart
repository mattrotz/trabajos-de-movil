import 'dart:io';

class Producto {
  String nombre;
  int cantidad;
  int precio;

  Producto({required this.nombre, required this.cantidad, required this.precio});

  @override
  String toString() {
    return 'Nombre: $nombre, Cantidad: $cantidad, Precio: $precio';
  }
}

List<Producto> productos = [];

void main() {
  print("Bienvenido al sistema de gestión de productos");
  do {
    print("\nSeleccione una opción:");
    print("1. Agregar producto");
    print("2. Listar productos");
    print("3. Actualizar producto");
    print("4. Eliminar producto");
    print("5. Salir");

    int? opcion = int.tryParse(stdin.readLineSync() ?? '');

    switch (opcion) {
      case 1:
        agregarProducto();
        break;
      case 2:
        listarProductos();
        break;
      case 3:
        actualizarProducto();
        break;
      case 4:
        eliminarProducto();
        break;
      case 5:
        print("Saliendo del programa...");
        return;
      default:
        print("Opción no válida, por favor intente de nuevo.");
    }
  } while (true);
}

void agregarProducto() {
  String nombre = '';
  int cantidad = 0;
  int precio = 0;

  do {
    print("Ingrese el nombre del producto:");
    nombre = stdin.readLineSync() ?? '';
    if (nombre.isEmpty) {
      print("El nombre no puede estar vacío.");
    }
  } while (nombre.isEmpty);

  do {
    print("Ingrese la cantidad del producto:");
    cantidad = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    if (cantidad <= 0) {
      print("La cantidad debe ser mayor a 0.");
    }
  } while (cantidad <= 0);

  do {
    print("Ingrese el precio del producto:");
    precio = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    if (precio <= 0) {
      print("El precio debe ser mayor a 0.");
    }
  } while (precio <= 0);

  productos.add(Producto(nombre: nombre, cantidad: cantidad, precio: precio));
  print("Producto agregado exitosamente.");
}

void listarProductos() {
  if (productos.isEmpty) {
    print("No hay productos en la colección.");
  } else {
    print("Lista de productos:");
    for (int i = 0; i < productos.length; i++) {
      print("${i + 1}. ${productos[i]}");
    }
  }
}

void actualizarProducto() {
  listarProductos();
  if (productos.isEmpty) {
    return;
  }
  int indice;
  do {
    print("Ingrese el número del producto a actualizar:");
    indice = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
    if (indice < 1 || indice > productos.length) {
      print("Número de producto no válido.");
      continue;
    }
    indice -= 1;
    break;
  } while (true);

  Producto prodActual = productos[indice];

  // Nombre
  stdout.write("Nuevo nombre [${prodActual.nombre}]: ");
  String nuevoNombre = stdin.readLineSync() ?? "";
  if (nuevoNombre.isEmpty) nuevoNombre = prodActual.nombre;

  // Cantidad
  int nuevaCantidad = prodActual.cantidad;
  stdout.write("Nueva cantidad [${prodActual.cantidad}]: ");
  String entradaCantidad = stdin.readLineSync() ?? "";
  if (entradaCantidad.isNotEmpty) {
    int? cantidadTemp = int.tryParse(entradaCantidad);
    if (cantidadTemp != null && cantidadTemp > 0) {
      nuevaCantidad = cantidadTemp;
    } else {
      print("Valor inválido, se mantiene la cantidad anterior.");
    }
  }

  // Precio
  int nuevoPrecio = prodActual.precio;
  stdout.write("Nuevo precio [${prodActual.precio}]: ");
  String entradaPrecio = stdin.readLineSync() ?? "";
  if (entradaPrecio.isNotEmpty) {
    int? precioTemp = int.tryParse(entradaPrecio);
    if (precioTemp != null && precioTemp > 0) {
      nuevoPrecio = precioTemp;
    } else {
      print("Valor inválido, se mantiene el precio anterior.");
    }
  }

  productos[indice] = Producto(
    nombre: nuevoNombre,
    cantidad: nuevaCantidad,
    precio: nuevoPrecio,
  );
  print("Producto actualizado exitosamente.");
}

void eliminarProducto() {
  listarProductos();
  if (productos.isEmpty) {  
    return;
  }
  int? indice;
  do {
    print("Ingrese el número del producto a eliminar:");
    indice = int.tryParse(stdin.readLineSync() ?? '');
    if (indice == null || indice < 1 || indice > productos.length) {
      print("Número de producto no válido.");
      continue;
    }
    productos.removeAt(indice - 1);
    print("Producto eliminado exitosamente.");
    break;
  } while (true);
}