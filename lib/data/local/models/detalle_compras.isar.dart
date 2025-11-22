import 'package:isar/isar.dart';

part 'detalle_compras.isar.g.dart';

@Collection()
class DetalleCompraLocal {
  Id id = Isar.autoIncrement;

  late String compraId;
  late String productoId;
  double cantidad = 0;
  double precioUnitario = 0;

  bool isSynced = false;
}
