import 'package:isar/isar.dart';

part 'usuarios.isar.g.dart';

@Collection()
class UsuarioLocal {
  Id id = Isar.autoIncrement;

  late String remoteId;
  late String nombre;
  String? email;
  String? rol;

  bool isSynced = false;
}
