import '../isar_service.dart';
import '../models/compra_isar.dart';
import 'dart:convert';

class ComprasRepo {
  // Quita el 'isar = IsarService.db'
  Future<void> saveOffline(
    Map<String, dynamic> compra,
    List<Map<String, dynamic>> detalles,
  ) async {
    final isar = await IsarService.openDB(); // 🔹 Abrir la DB aquí

    final local =
        CompraLocal()
          ..fecha = compra["fecha"]
          ..proveedor = compra["proveedor"]
          ..total = compra["total"]
          ..almacenId = compra["almacen_id"]
          ..isSynced = false
          ..detallesJson = detalles.map((e) => jsonEncode(e)).toList();

    await isar.writeTxn(() async {
      await isar.compraLocals.put(local);
    });
  }
}
