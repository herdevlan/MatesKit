import 'package:isar/isar.dart';

part 'detalle_transferencias.isar.g.dart';

@Collection()
class DetalleTransferenciaLocal {
  Id id = Isar.autoIncrement;

  late String transferenciaId;
  late String productoId;
  double cantidad = 0;

  bool isSynced = false;
}
