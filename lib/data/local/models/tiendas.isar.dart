import 'package:isar/isar.dart';

part 'tiendas.isar.g.dart';

@Collection()
class TiendaLocal {
  Id id = Isar.autoIncrement;

  late String remoteId;
  late String nombre;
  String? direccion;

  bool isSynced = false;
}
