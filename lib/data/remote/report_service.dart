import 'package:supabase_flutter/supabase_flutter.dart';

class ReportService {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> ventasPorFecha(
    DateTime inicio,
    DateTime fin, {
    String? tiendaId,
  }) async {
    final query = supabase
        .from('ventas')
        .select()
        .gte('fecha', inicio.toIso8601String())
        .lte('fecha', fin.toIso8601String());
    if (tiendaId != null) query.eq('tienda_id', tiendaId);
    final res = await query;
    return (res as List).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> comprasPorFecha(
    DateTime inicio,
    DateTime fin, {
    String? proveedor,
  }) async {
    final query = supabase
        .from('compras')
        .select()
        .gte('fecha', inicio.toIso8601String())
        .lte('fecha', fin.toIso8601String());
    if (proveedor != null) query.eq('proveedor', proveedor);
    final res = await query;
    return (res as List).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> movimientosPorFecha(
    DateTime inicio,
    DateTime fin, {
    String? ubicacionId,
  }) async {
    final query = supabase
        .from('movimientos')
        .select()
        .gte('fecha', inicio.toIso8601String())
        .lte('fecha', fin.toIso8601String());
    if (ubicacionId != null) query.eq('ubicacion_id', ubicacionId);
    final res = await query;
    return (res as List).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> topProductos({int limit = 10}) async {
    final res = await supabase.rpc(
      'top_productos_ventas',
      params: {'p_limit': limit},
    );
    return (res as List).cast<Map<String, dynamic>>();
  }
}
