// product_list_screen.dart
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/local/models/productos.isar.dart';
import '../../../data/local/isar_repositories/product_repo.dart';
import '../../../data/local/isar_repositories/sync_repository.dart';
import '../../../data/remote/product_service.dart';

class ProductListScreen extends StatefulWidget {
  final Isar isar;
  final SupabaseClient supabase;
  final SyncRepository syncRepo;

  const ProductListScreen({
    super.key,
    required this.isar,
    required this.supabase,
    required this.syncRepo,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late final ProductRepo repo = ProductRepo(
    isar: widget.isar,
    supabase: widget.supabase,
    syncRepo: widget.syncRepo,
  );
  final service = ProductService();

  @override
  void initState() {
    super.initState();
    syncFromSupabase();
  }

  /// Sincroniza productos desde Supabase a Isar
  Future<void> syncFromSupabase() async {
    final remote = await service.getProducts(); // Lista de Map<String, dynamic>

    for (var item in remote) {
      final product =
          ProductoLocal()
            ..remoteId = item['id'].toString()
            ..nombre = item['nombre']
            ..categoriaId = item['categoria']
            ..precioCompra =
                item['precio_compra'] != null
                    ? (item['precio_compra'] as num).toDouble()
                    : null
            ..precioVenta =
                item['precio_venta'] != null
                    ? (item['precio_venta'] as num).toDouble()
                    : null
            ..unidad = item['unidad']
            ..imagenUrl = item['imagen_url']
            ..isSynced = true;

      await repo.saveProduct(product);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      floatingActionButton: FloatingActionButton(
        onPressed:
            () => Navigator.pushNamed(
              context,
              "/product-form",
              arguments: {
                "isar": widget.isar,
                "supabase": widget.supabase,
                "syncRepo": widget.syncRepo,
              },
            ),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<ProductoLocal>>(
        stream: repo.watchAll(),
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return const Center(child: Text("No hay productos"));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) {
              final p = items[i];
              return ListTile(
                leading:
                    p.imagenUrl != null
                        ? Image.network(
                          p.imagenUrl!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                        : const Icon(Icons.image),
                title: Text(p.nombre),
                subtitle: Text(
                  "Compra: ${p.precioCompra?.toStringAsFixed(2) ?? "-"}  | Venta: ${p.precioVenta?.toStringAsFixed(2) ?? "-"}\nCategoría: ${p.categoriaId ?? "Sin categoría"}",
                ),
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      "/product-form",
                      arguments: p,
                    ),
              );
            },
          );
        },
      ),
    );
  }
}
