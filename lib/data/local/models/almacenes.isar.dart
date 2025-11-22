import 'package:isar/isar.dart';

part 'almacenes.isar.g.dart';

@Collection()
class AlmacenLocal {
  Id id = Isar.autoIncrement;

  late String remoteId;
  late String nombre;
  String? direccion;

  bool isSynced = false;
}
