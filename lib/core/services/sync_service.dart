import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/local/isar_repositories/offline_repo.dart';
import '../../data/local/models/ventas.isar.dart';
import '../../data/local/models/compra_isar.dart';
import '../../data/local/models/transferencias.isar.dart';
import '../services/connectivity_service.dart';

class SyncService {
  final OfflineRepo offlineRepo;
  final ConnectivityService connectivityService;
  final SupabaseClient supabase;

  SyncService({
    required this.offlineRepo,
    required this.connectivityService,
    required this.supabase,
  }) {
    // Escucha conexión
    connectivityService.connectivityStream.listen((online) {
      if (online) syncPending();
    });
  }

  Future<void> syncPending() async {
    await syncVentas();
    await syncCompras();
    await syncTransferencias();
  }

  Future<void> syncVentas() async {
    final ventas = await offlineRepo.getVentasPendientes();
    for (var venta in ventas) {
      try {
        final res = await supabase.from('ventas').insert({
          'id': venta.ventaIdServer,
          'tienda_id': venta.tiendaId,
          'cliente': venta.cliente,
          'fecha': venta.fecha,
          'total': venta.total,
          // 'autor_id': venta.autorId, // eliminar si no existe en el modelo local
        });

        await offlineRepo.markVentaSynced(venta.id);
      } catch (e) {
        // Mantener offline si falla
      }
    }
  }

  Future<void> syncCompras() async {
    final compras = await offlineRepo.getComprasPendientes();
    for (var compra in compras) {
      try {
        final res = await supabase.from('compras').insert({
          'id': compra.id,
          'proveedor': compra.proveedor,
          'fecha': compra.fecha,
          'total': compra.total,
          'almacen_id': compra.almacenId,
          // 'autor_id': compra.autorId, // eliminar si no existe en el modelo local
        });

        await offlineRepo.markCompraSynced(compra.id);
      } catch (e) {}
    }
  }

  Future<void> syncTransferencias() async {
    final transferencias = await offlineRepo.getTransferenciasPendientes();
    for (var tr in transferencias) {
      try {
        final res = await supabase.from('transferencias').insert({
          'id': tr.transferenciaIdServer,
          'origen_id': tr.origenId,
          'destino_id': tr.destinoId,
          'fecha': tr.createdAt.toIso8601String(),
          // 'autor_id': tr.autorId, // eliminar si no existe en el modelo local
        });

        await offlineRepo.markTransferenciaSynced(tr.id);
      } catch (e) {}
    }
  }
}
