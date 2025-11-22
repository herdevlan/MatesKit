import 'dart:convert';
import 'package:matekit/data/local/isar_service.dart';
import 'package:matekit/data/local/models/ventas.isar.dart';
import 'package:isar/isar.dart'; // IMPORTANTE

class VentasRepo {
  Future<void> saveOfflineVenta(
    Map<String, dynamic> venta,
    List<Map<String, dynamic>> detalles,
  ) async {
    final isar = await IsarService.openDB();

    final v =
        VentaLocal()
          ..ventaIdServer = venta['id'] ?? ''
          ..fecha = venta['fecha'] as String
          ..cliente = venta['cliente'] as String
          ..tiendaId = venta['tienda_id'] as String
          ..autorId = venta['autor_id'] as String
          ..total = (venta['total'] as num).toDouble()
          ..isSynced = false
          ..detallesJson = detalles.map((e) => jsonEncode(e)).toList()
          ..createdAt = DateTime.now();

    await isar.writeTxn(() async {
      await isar.ventaLocals.put(v);
    });
  }

  /// Ventas NO sincronizadas (isSynced == false)
  Future<List<VentaLocal>> getPending() async {
    final isar = await IsarService.openDB();

    return await isar.ventaLocals
        .filter()
        .isSyncedEqualTo(false)
        .findAll(); // ESTE MÉTODO ES CORRECTO EN ISAR 3
  }

  Future<void> markSyncedLocal(int localId, String serverUuid) async {
    final isar = await IsarService.openDB();
    final v = await isar.ventaLocals.get(localId);

    if (v != null) {
      v.isSynced = true;
      v.ventaIdServer = serverUuid;

      await isar.writeTxn(() async {
        await isar.ventaLocals.put(v);
      });
    }
  }
}
