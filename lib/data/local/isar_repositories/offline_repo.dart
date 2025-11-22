import 'package:isar/isar.dart';
import '../models/ventas.isar.dart';
import '../models/compra_isar.dart';
import '../models/transferencias.isar.dart';

class OfflineRepo {
  final Isar isar;

  OfflineRepo(this.isar);

  // Guardar venta offline
  Future<void> saveVentaOffline(VentaLocal venta) async {
    venta.isSynced = false;
    await isar.writeTxn(() async {
      await isar.ventaLocals.put(venta);
    });
  }

  // Guardar compra offline
  Future<void> saveCompraOffline(CompraLocal compra) async {
    compra.isSynced = false;
    await isar.writeTxn(() async {
      await isar.compraLocals.put(compra);
    });
  }

  // Guardar transferencia offline
  Future<void> saveTransferenciaOffline(
    TransferenciaLocal transferencia,
  ) async {
    transferencia.isSynced = false;
    await isar.writeTxn(() async {
      await isar.transferenciaLocals.put(transferencia);
    });
  }

  // Obtener registros pendientes de sincronización
  Future<List<VentaLocal>> getVentasPendientes() =>
      isar.ventaLocals.filter().isSyncedEqualTo(false).findAll();

  Future<List<CompraLocal>> getComprasPendientes() =>
      isar.compraLocals.filter().isSyncedEqualTo(false).findAll();

  Future<List<TransferenciaLocal>> getTransferenciasPendientes() =>
      isar.transferenciaLocals.filter().isSyncedEqualTo(false).findAll();

  // Marcar como sincronizado
  Future<void> markVentaSynced(int id) async {
    final venta = await isar.ventaLocals.get(id);
    if (venta != null) {
      venta.isSynced = true;
      await isar.writeTxn(() async {
        await isar.ventaLocals.put(venta);
      });
    }
  }

  Future<void> markCompraSynced(int id) async {
    final compra = await isar.compraLocals.get(id);
    if (compra != null) {
      compra.isSynced = true;
      await isar.writeTxn(() async {
        await isar.compraLocals.put(compra);
      });
    }
  }

  Future<void> markTransferenciaSynced(int id) async {
    final transferencia = await isar.transferenciaLocals.get(id);
    if (transferencia != null) {
      transferencia.isSynced = true;
      await isar.writeTxn(() async {
        await isar.transferenciaLocals.put(transferencia);
      });
    }
  }
}
