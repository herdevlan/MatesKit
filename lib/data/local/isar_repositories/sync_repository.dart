import 'dart:convert';
import 'package:isar/isar.dart';
import '../../local/models/sync_tasks.isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SyncRepository {
  final Isar isar;
  final SupabaseClient supabase;

  SyncRepository(this.isar, this.supabase);

  /// Guardar tarea en cola local
  Future<void> addTask(
    String table,
    String operation,
    Map<String, dynamic> payload,
  ) async {
    final task =
        SyncTask()
          ..table = table
          ..operation = operation
          ..payload = jsonEncode(payload)
          ..createdAt =
              DateTime.now() // ahora sí existe
          ..isProcessed = false;

    await isar.writeTxn(() async => await isar.syncTasks.put(task));
  }

  /// Procesar tareas pendientes
  Future<void> processQueue() async {
    final tasks =
        await isar.syncTasks
            .filter()
            .isProcessedEqualTo(false)
            .sortByCreatedAt()
            .findAll();

    for (final task in tasks) {
      try {
        final json = jsonDecode(task.payload);

        if (task.operation == "insert") {
          await supabase.from(task.table).insert(json);
        } else if (task.operation == "update") {
          await supabase.from(task.table).update(json);
        } else if (task.operation == "delete") {
          await supabase.from(task.table).delete().eq('id', json['id']);
        }

        await isar.writeTxn(() async {
          task.isProcessed = true;
          await isar.syncTasks.put(task);
        });
      } catch (e) {
        // Si falla, se mantiene pendiente
      }
    }
  }
}
