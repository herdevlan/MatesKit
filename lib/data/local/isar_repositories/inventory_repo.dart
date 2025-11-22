import 'package:matekit/data/local/isar_service.dart';
import 'package:matekit/data/local/models/inventarios.isar.dart';
import 'package:isar/isar.dart';

class InventoryRepo {
  Future<int> getStockProducto(String productoId, String almacenId) async {
    final isar = await IsarService.openDB();

    final inv =
        await isar.inventarioLocals
            .filter()
            .productoIdEqualTo(productoId)
            .almacenIdEqualTo(almacenId)
            .findFirst();

    return inv?.cantidad ?? 0;
  }

  Future<void> actualizarStockLocal(
    String productoId,
    String almacenId,
    int delta,
  ) async {
    final isar = await IsarService.openDB();

    final inv =
        await isar.inventarioLocals
            .filter()
            .productoIdEqualTo(productoId)
            .almacenIdEqualTo(almacenId)
            .findFirst();

    if (inv != null) {
      inv.cantidad += delta;
      await isar.writeTxn(() => isar.inventarioLocals.put(inv));
    } else if (delta > 0) {
      final nuevo =
          InventarioLocal()
            ..productoId = productoId
            ..almacenId = almacenId
            ..cantidad = delta;
      await isar.writeTxn(() => isar.inventarioLocals.put(nuevo));
    }
  }
}
