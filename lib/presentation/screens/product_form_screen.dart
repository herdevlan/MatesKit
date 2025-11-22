// product_form_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/local/isar_repositories/product_repo.dart';
import '../../../data/remote/product_service.dart';
import '../../../data/local/models/productos.isar.dart';
import '../../../data/local/isar_repositories/sync_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:isar/isar.dart';

class ProductFormScreen extends StatefulWidget {
  final Isar isar;
  final SupabaseClient supabase;
  final SyncRepository syncRepo;

  const ProductFormScreen({
    super.key,
    required this.isar,
    required this.supabase,
    required this.syncRepo,
  });

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  late final repo = ProductRepo(
    isar: widget.isar,
    supabase: widget.supabase,
    syncRepo: widget.syncRepo,
  );

  final nameCtrl = TextEditingController();
  final priceCompraCtrl = TextEditingController();
  final priceVentaCtrl = TextEditingController();
  String? category;

  File? pickedImage;
  ProductoLocal? editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // recibir argumentos desde Navigator.pushNamed
    final args = ModalRoute.of(context)!.settings.arguments;

    if (args is ProductoLocal) {
      editing = args;

      // cargar datos al formulario
      nameCtrl.text = args.nombre;
      priceCompraCtrl.text = args.precioCompra?.toString() ?? "";
      priceVentaCtrl.text = args.precioVenta?.toString() ?? "";
      category = args.categoriaId;
    }
  }

  Future<void> pickImage() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() {
        pickedImage = File(img.path);
      });
    }
  }

  Future<void> saveProduct() async {
    // si hay nueva imagen se sube, sino se mantiene la existente
    String? url =
        pickedImage != null
            ? await ProductService().uploadProductImage(pickedImage!)
            : editing?.imagenUrl;

    final product =
        ProductoLocal()
          ..id = editing?.id ?? 0
          ..remoteId = editing?.remoteId ?? ""
          ..nombre = nameCtrl.text
          ..categoriaId = category
          ..precioCompra = double.tryParse(priceCompraCtrl.text)
          ..precioVenta = double.tryParse(priceVentaCtrl.text)
          ..imagenUrl = url
          ..isSynced = false; // para que entre en la cola de sincronización

    await repo.saveProduct(product);

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = editing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Editar Producto" : "Nuevo Producto"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: priceCompraCtrl,
              decoration: const InputDecoration(labelText: "Precio de Compra"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),

            TextField(
              controller: priceVentaCtrl,
              decoration: const InputDecoration(labelText: "Precio de Venta"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: category,
              decoration: const InputDecoration(labelText: "Categoría"),
              items:
                  ["Alimentos", "Útiles", "Servicios", "Otros"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
              onChanged: (v) => setState(() => category = v),
            ),
            const SizedBox(height: 20),

            // imagen
            if (pickedImage != null)
              Image.file(pickedImage!, height: 120)
            else if (editing?.imagenUrl != null)
              Image.network(editing!.imagenUrl!, height: 120),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Seleccionar imagen"),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveProduct,
                child: Text(isEdit ? "Guardar Cambios" : "Crear Producto"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
