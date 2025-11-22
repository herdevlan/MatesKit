import 'package:isar/isar.dart';

part 'compra_isar.g.dart';

@Collection()
class CompraLocal {
  Id id = Isar.autoIncrement;

  late String fecha;
  late String proveedor;
  late double total;
  late int almacenId;

  late String autorId; // ← Agregado para sincronización

  late List<String> detallesJson; // lista json serializada

  bool isSynced = false;
}
