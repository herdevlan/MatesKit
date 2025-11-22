import 'package:isar/isar.dart';

part 'ventas.isar.g.dart';

@collection
class VentaLocal {
  Id id = Isar.autoIncrement;

  late String ventaIdServer;
  late String fecha;
  late String cliente;
  late String tiendaId;
  late String autorId;
  late double total;

  late bool isSynced;
  late List<String> detallesJson;

  late DateTime createdAt;
}
