import 'package:isar/isar.dart';
part 'inventarios.isar.g.dart';

@collection
class InventarioLocal {
  Id id = Isar.autoIncrement;

  @Index()
  late String productoId;

  @Index()
  late String almacenId;

  late int cantidad;
}
