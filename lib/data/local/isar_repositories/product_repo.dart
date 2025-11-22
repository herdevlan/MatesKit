import 'dart:convert';
import 'package:isar/isar.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/productos.isar.dart';
import 'sync_repository.dart';

class ProductRepo {
  final Isar isar;
  final SupabaseClient supabase;
  final SyncRepository syncRepo;

  ProductRepo({
    required this.isar,
    required this.supabase,
    required this.syncRepo,
  });

  /// Guarda un producto localmente y/o en Supabase
  Future<void> saveProduct(ProductoLocal p) async {
    // Verifica conectividad
    bool offline =
        await Connectivity().checkConnectivity() == ConnectivityResult.none;

    if (offline) {
      // Guardar localmente y marcar para sincronización
      p.isSynced = false;
      await isar.writeTxn(() => isar.productoLocals.put(p));

      // Agregar tarea de sincronización
      await syncRepo.addTask("productos", "insert", p.toJson());
      return;
    }

    // Guardar en Supabase
    await supabase.from("productos").insert(p.toJson());

    // Marcar como sincronizado localmente
    p.isSynced = true;
    await isar.writeTxn(() => isar.productoLocals.put(p));
  }

  /// Obtiene todos los productos locales
  Future<List<ProductoLocal>> getAll() async {
    return isar.productoLocals.where().findAll();
  }

  /// Observa los productos locales
  Stream<List<ProductoLocal>> watchAll() async* {
    yield* isar.productoLocals.where().watch(fireImmediately: true);
  }

  /// Marca un producto como pendiente de sincronización
  Future<void> savePendingSync(ProductoLocal p) async {
    p.isSynced = false;
    await isar.writeTxn(() => isar.productoLocals.put(p));
    await syncRepo.addTask("productos", "insert", p.toJson());
  }
}

// Extensión para convertir ProductoLocal a Map (JSON)
extension ProductoLocalJson on ProductoLocal {
  Map<String, dynamic> toJson() {
    return {
      "id": remoteId,
      "nombre": nombre,
      "categoria": categoriaId,
      "precio_compra": precioCompra,
      "precio_venta": precioVenta,
      "unidad": unidad,
      "imagen_url": imagenUrl,
    };
  }
}
