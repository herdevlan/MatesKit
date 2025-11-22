import 'dart:convert';
import 'package:matekit/data/local/isar_service.dart';
import 'package:matekit/data/local/models/transferencias.isar.dart';
import 'package:isar/isar.dart'; // <-- IMPORTANTE

class TransferenciasRepo {
  /// Guarda una transferencia de forma offline
  Future<void> saveOfflineTransferencia(
    Map<String, dynamic> transferencia,
    List<Map<String, dynamic>> detalles,
  ) async {
    final isar = await IsarService.openDB();

    final t =
        TransferenciaLocal()
          ..transferenciaIdServer = transferencia['id'] ?? ''
          ..origenId = transferencia['origen_id'] as String
          ..destinoId = transferencia['destino_id'] as String
          ..autorId = transferencia['autor_id'] as String
          ..isSynced = false
          ..detallesJson = detalles.map((e) => jsonEncode(e)).toList()
          ..createdAt = DateTime.now();

    await isar.writeTxn(() async {
      await isar.transferenciaLocals.put(t);
    });
  }

  /// Obtiene todas las transferencias pendientes de sincronización
  Future<List<TransferenciaLocal>> getPending() async {
    final isar = await IsarService.openDB();
    // IMPORTANTE: ahora sí funciona findAll()
    return await isar.transferenciaLocals
        .filter()
        .isSyncedEqualTo(false)
        .findAll();
  }

  /// Marca una transferencia local como sincronizada
  Future<void> markSyncedLocal(int localId, String serverUuid) async {
    final isar = await IsarService.openDB();
    final t = await isar.transferenciaLocals.get(localId);

    if (t != null) {
      t.isSynced = true;
      t.transferenciaIdServer = serverUuid;

      await isar.writeTxn(() async {
        await isar.transferenciaLocals.put(t);
      });
    }
  }
}
