import 'package:isar/isar.dart';

part 'detalle_ventas.isar.g.dart';

@Collection()
class DetalleVentaLocal {
  Id id = Isar.autoIncrement;

  late String ventaId;
  late String productoId;
  double cantidad = 0;
  double precioUnitario = 0;

  bool isSynced = false;
}
