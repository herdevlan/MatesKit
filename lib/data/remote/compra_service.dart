import 'package:supabase_flutter/supabase_flutter.dart';

class CompraService {
  final supabase = Supabase.instance.client;

  /// 1️⃣ Crear compra
  Future<int?> createCompra(Map<String, dynamic> data) async {
    final res =
        await supabase.from('compras').insert(data).select().maybeSingle();

    return res?['id'];
  }

  /// 2️⃣ Agregar detalle
  Future<bool> addDetalle(
    int compraId,
    List<Map<String, dynamic>> items,
  ) async {
    for (final item in items) {
      await supabase.from('detalle_compras').insert({
        "compra_id": compraId,
        "producto_id": item["producto_id"],
        "cantidad": item["cantidad"],
        "precio": item["precio"],
      });
    }
    return true;
  }

  /// 3️⃣ Actualizar inventario del almacén
  Future<bool> registrarInventario(
    int almacenId,
    List<Map<String, dynamic>> items,
  ) async {
    for (final item in items) {
      final producto = item["producto_id"];
      final cantidad = item["cantidad"];

      await supabase.rpc(
        "incrementar_inventario",
        params: {
          "p_almacen": almacenId,
          "p_producto": producto,
          "p_cantidad": cantidad,
        },
      );
    }

    return true;
  }
}
