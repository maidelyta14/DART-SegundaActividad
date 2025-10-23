import 'dart:io';

void main() {
  List<Producto> listaProductos = [
    Producto(101, 'Celular', 'Electrónica', 997.500, 21),
    Producto(102, 'Portatil', 'Electronica', 988.800, 11),
    Producto(103, 'Collar de Diamantes', 'Joyeria', 564.800, 15),
  ];

  var carrito = CarritoCompra();
  bool continuar = true;

  while (continuar) {
    print('Lista de Productos:');
    for (int i = 0; i < listaProductos.length; i++) {
      print('${i + 1}. ${listaProductos[i].nombre} - \$${listaProductos[i].precio.toStringAsFixed(3)} - Cantidad disponible: ${listaProductos[i].cantidad}');
    }

    print('Seleccione el numero del producto para agregar: ');
    int opcion = int.parse(stdin.readLineSync()!);

    if (opcion < 1 || opcion > listaProductos.length) {
      print('Opcion invalida. Intente de nuevo.');
      continue;
    }

    print('Ingrese la cantidad: ');
    int cantidad = int.parse(stdin.readLineSync()!);

    if (cantidad <= 0) {
      print('Cantidad invalida. Intente de nuevo.');
      continue;
    }

    carrito.agregarProducto(listaProductos[opcion - 1], cantidad);

    print('Desea agregar otro producto? (s/n): ');
    String respuesta = stdin.readLineSync()!.toLowerCase();
    if (respuesta != 's') {
      continuar = false;
    }
  }

  carrito.totalCompra();
}

class Producto {
  int codigo;
  String nombre;
  String categoria;
  double precio;
  int cantidad;

  Producto(this.codigo, this.nombre, this.categoria, this.precio, this.cantidad);

  void mostrarInfo() {
    print('Codigo: $codigo');
    print('Nombre: $nombre');
    print('Categoria: $categoria');
    print('Precio: ${precio.toStringAsFixed(3)}');
    print('Cantidad: $cantidad');
  }
}

class CarritoCompra {
  List<Map<String, dynamic>> productos = [];

  void agregarProducto(Producto producto, int cantidad) {
    productos.add({
      'producto': producto,
      'cantidad': cantidad
    });
  }

  void totalCompra() {
    double total = 0;
    for (var item in productos) {
      var producto = item['producto'] as Producto;
      var cantidad = item['cantidad'];
      total += producto.precio * cantidad;
    }
    print('Total de la compra: \$${total.toStringAsFixed(3)}');
  }
}
