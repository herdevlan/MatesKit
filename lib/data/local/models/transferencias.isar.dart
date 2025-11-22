import 'package:isar/isar.dart';

part 'transferencias.isar.g.dart';

@collection
class TransferenciaLocal {
  Id id = Isar.autoIncrement; // Id interno de Isar

  late String transferenciaIdServer; // UUID del servidor
  late String origenId;
  late String destinoId;
  late String autorId;

  late bool isSynced;

  late List<String> detallesJson; // Lista de detalles en JSON
  late DateTime createdAt; // Fecha de creación
}
