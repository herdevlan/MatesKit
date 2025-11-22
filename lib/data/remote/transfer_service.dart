import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:matekit/data/local/isar_repositories/transferencias_repo.dart';
import 'package:matekit/data/local/isar_repositories/inventory_repo.dart';

class TransferService {
  final supabase = Supabase.instance.client;
  final transferRepo = TransferenciasRepo();
  final inventarioRepo = InventoryRepo();

  /// Crear transferencia online, si falla guarda offline
  Future<String> crearTransferencia({
    required String origenId,
    required String destinoId,
    required String autorId,
    required List<Map<String, dynamic>> items,
  }) async {
    // Validar stock antes de intentar
    for (var item in items) {
      final stock = await inventarioRepo.getStockProducto(
        item['producto_id'],
        origenId,
      );
      if ((item['cantidad'] as num) > stock) {
        throw Exception('Stock insuficiente para ${item['producto_id']}');
      }
    }

    try {
      final res = await supabase.rpc(
        'crear_transferencia_atomic',
        params: {
          'p_origen_id': origenId,
          'p_destino_id': destinoId,
          'p_autor_id': autorId,
          'p_items': items,
        },
      );

      if (res.error != null) throw Exception(res.error!.message);

      final data = res.data;
      if (data is Map && data.values.isNotEmpty)
        return data.values.first.toString();
      if (data is List && data.isNotEmpty && data.first is Map) {
        return (data.first as Map).values.first.toString();
      }

      throw Exception('No se recibió UUID de transferencia');
    } catch (_) {
      // Guardar offline
      await transferRepo.saveOfflineTransferencia({
        'origen_id': origenId,
        'destino_id': destinoId,
        'autor_id': autorId,
      }, items);
      rethrow;
    }
  }

  /// Descontar stock local del almacén de origen
  Future<void> descontarStockOrigen(
    String productoId,
    String origenId,
    int cantidad,
  ) async {
    await inventarioRepo.actualizarStockLocal(productoId, origenId, -cantidad);
  }

  /// Aumentar stock local del almacén de destino
  Future<void> aumentarStockDestino(
    String productoId,
    String destinoId,
    int cantidad,
  ) async {
    await inventarioRepo.actualizarStockLocal(productoId, destinoId, cantidad);
  }
}
