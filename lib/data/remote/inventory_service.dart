import 'package:supabase_flutter/supabase_flutter.dart';

class InventoryService {
  final supabase = Supabase.instance.client;

  // Obtener inventario por TIENDA o ALMACÉN
  Future<List<Map<String, dynamic>>> getByLocation(String tipo, int id) async {
    final column = tipo == "tienda" ? "tienda_id" : "almacen_id";

    final data = await supabase
        .from('inventarios')
        .select('id, stock, productos(nombre, imagen_url)')
        .eq(column, id);

    return List<Map<String, dynamic>>.from(data);
  }

  // Actualizar stock
  Future<void> updateStock(int inventarioId, double nuevoStock) async {
    await supabase
        .from('inventarios')
        .update({'stock': nuevoStock})
        .eq('id', inventarioId);
  }

  // Listener realtime
  RealtimeChannel subscribeToChanges(void Function() callback) {
    final channel = supabase.channel('inventarios');

    channel
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'inventarios',
          callback: (payload) {
            callback();
          },
        )
        .subscribe();

    return channel;
  }
}
