import 'dart:io';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

// IMPORTS de tus modelos .isar.dart
import '../local/models/almacenes.isar.dart';
import '../local/models/compra_isar.dart';
import '../local/models/detalle_compras.isar.dart';
import '../local/models/detalle_transferencias.isar.dart';
import '../local/models/detalle_ventas.isar.dart';
import '../local/models/inventarios.isar.dart';
import '../local/models/productos.isar.dart';
import '../local/models/sync_tasks.isar.dart';
import '../local/models/tiendas.isar.dart';
import '../local/models/transferencias.isar.dart';
import '../local/models/usuarios.isar.dart';
import '../local/models/ventas.isar.dart';

class IsarService {
  static Isar? _isar;

  /// ---------------------------------------------------------
  /// 🟢 1. Abrir la base de datos
  /// ---------------------------------------------------------
  static Future<Isar> openDB() async {
    if (_isar != null && _isar!.isOpen) return _isar!;

    final dir = await getApplicationDocumentsDirectory();

    _isar = await Isar.open(
      [
        AlmacenLocalSchema,
        CompraLocalSchema,
        DetalleCompraLocalSchema,
        DetalleTransferenciaLocalSchema,
        DetalleVentaLocalSchema,
        InventarioLocalSchema,
        ProductoLocalSchema,
        SyncTaskSchema,
        TiendaLocalSchema,
        TransferenciaLocalSchema,
        UsuarioLocalSchema,
        VentaLocalSchema,
      ],
      directory: dir.path,
      name: "isar", // 👈 aseguramos que todos usen la misma carpeta
      inspector: true,
    );

    return _isar!;
  }

  /// ---------------------------------------------------------
  /// 🔴 2. Cerrar la base de datos
  /// ---------------------------------------------------------
  static Future<void> closeDB() async {
    await _isar?.close();
    _isar = null;
  }

  /// ---------------------------------------------------------
  /// 🧨 3. ELIMINAR completamente la BD local
  ///     --> Borra la carpeta donde Isar guarda sus archivos
  /// ---------------------------------------------------------
  static Future<void> clearDB() async {
    // 1. Asegurar cierre antes de borrar
    await closeDB();

    final dir = await getApplicationDocumentsDirectory();
    final isarPath = "${dir.path}/isar"; // 👈 misma carpeta que usamos arriba
    final isarDir = Directory(isarPath);

    if (isarDir.existsSync()) {
      isarDir.deleteSync(recursive: true);
      print("🔥 BD local de ISAR eliminada en: $isarPath");
    } else {
      print("ℹ️ No se encontró ninguna BD Isar para borrar.");
    }
  }
}

















/*import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

// IMPORTS de los archivos principales .isar.dart (no .g.dart)
import '../local/models/almacenes.isar.dart';
import '../local/models/compra_isar.dart';
import '../local/models/detalle_compras.isar.dart';
import '../local/models/detalle_transferencias.isar.dart';
import '../local/models/detalle_ventas.isar.dart';
import '../local/models/inventarios.isar.dart';
import '../local/models/productos.isar.dart';
import '../local/models/sync_tasks.isar.dart';
import '../local/models/tiendas.isar.dart';
import '../local/models/transferencias.isar.dart';
import '../local/models/usuarios.isar.dart';
import '../local/models/ventas.isar.dart';

class IsarService {
  static Isar? _isar;

  /// Abre la DB asegurando que se registren todos los schemas generados.
  static Future<Isar> openDB() async {
    if (_isar != null && _isar!.isOpen) return _isar!;
    final dir = await getApplicationDocumentsDirectory();

    _isar = await Isar.open(
      [
        AlmacenLocalSchema,
        CompraLocalSchema,
        DetalleCompraLocalSchema,
        DetalleTransferenciaLocalSchema,
        DetalleVentaLocalSchema,
        InventarioLocalSchema,
        ProductoLocalSchema,
        SyncTaskSchema,
        TiendaLocalSchema,
        TransferenciaLocalSchema,
        UsuarioLocalSchema,
        VentaLocalSchema,
      ],
      directory: dir.path,
      inspector: true,
    );
    return _isar!;
  }

  static Future<void> closeDB() async {
    await _isar?.close();
    _isar = null;
  }
}























/*import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

// Importa los modelos con los nombres exactos de tus archivos
import 'models/usuarios.isar.dart';
import 'models/tiendas.isar.dart';
import 'models/almacenes.isar.dart';
import 'models/productos.isar.dart';
import 'models/inventarios.isar.dart';

import 'models/detalle_compras.isar.dart';
import 'models/ventas.isar.dart';
import 'models/detalle_ventas.isar.dart';
import 'models/transferencias.isar.dart';
import 'models/detalle_transferencias.isar.dart';

class IsarService {
  // Método para abrir la base de datos
  static Future<Isar> openDB() async {
    // Si ya existe una instancia, la devolvemos
    if (Isar.instanceNames.isNotEmpty) {
      return Isar.getInstance()!;
    }

    // Obtener directorio donde se guardará la BD
    final dir = await getApplicationDocumentsDirectory();

    // Abrir la base de datos Isar con los schemas generados
    return await Isar.open([
      UsuarioLocalSchema,
      TiendaLocalSchema,
      AlmacenLocalSchema,
      ProductoLocalSchema,
      InventarioLocalSchema,

      DetalleCompraLocalSchema,
      VentaLocalSchema,
      DetalleVentaLocalSchema,
      TransferenciaLocalSchema,
      DetalleTransferenciaLocalSchema,
    ], directory: dir.path);
  }
}
*/*/