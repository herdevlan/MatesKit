import 'package:supabase_flutter/supabase_flutter.dart';

class VentaService {
  final supabase = Supabase.instance.client;

  Future<String> createVentaAtomic({
    required String tiendaId,
    required String cliente,
    required DateTime fecha,
    required String autorId,
    required List<Map<String, dynamic>> items,
  }) async {
    try {
      final res =
          await supabase
              .rpc(
                'crear_venta_atomic',
                params: {
                  'p_tienda': tiendaId,
                  'p_cliente': cliente,
                  'p_fecha': fecha.toIso8601String(),
                  'p_autor_id': autorId,
                  'p_items': items,
                },
              )
              .select(); // ← reemplazo de execute()

      if (res == null || res.isEmpty) {
        throw Exception('RPC no devolvió un ID.');
      }

      final row = res.first;

      if (row is Map && row.values.isNotEmpty) {
        return row.values.first.toString();
      }

      return row.toString();
    } catch (e) {
      rethrow;
    }
  }
}
