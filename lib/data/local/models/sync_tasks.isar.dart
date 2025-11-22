import 'package:isar/isar.dart';

part 'sync_tasks.isar.g.dart';

@Collection()
class SyncTask {
  Id id = Isar.autoIncrement;

  late String table;
  late String operation; // insert, update, delete
  late String payload; // JSON serializado

  @Index()
  late DateTime createdAt; // Para ordenar

  @Index()
  bool isProcessed = false; // Pendiente de procesar
}
