import 'package:isar/isar.dart';

part 'productos.isar.g.dart';

@Collection()
class ProductoLocal {
  Id id = Isar.autoIncrement;

  late String remoteId;
  late String nombre;
  String? categoriaId;
  double? precioCompra;
  double? precioVenta;
  String? unidad;
  String? imagenUrl;

  bool isSynced = false;
}
