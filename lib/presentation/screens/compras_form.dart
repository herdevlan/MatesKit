import 'package:flutter/material.dart';
import '../../../data/remote/compra_service.dart';

class ComprasFormScreen extends StatefulWidget {
  const ComprasFormScreen({super.key});

  @override
  State<ComprasFormScreen> createState() => _ComprasFormScreenState();
}

class _ComprasFormScreenState extends State<ComprasFormScreen> {
  final service = CompraService();

  final fechaCtrl = TextEditingController();
  final proveedorCtrl = TextEditingController();

  int almacenId = 1;

  List<Map<String, dynamic>> productos = [];
  double total = 0;

  void addProducto() {
    productos.add({"producto_id": 0, "cantidad": 1, "precio": 0});

    setState(() {});
  }

  void calcularTotal() {
    total = productos.fold(
      0,
      (sum, item) => sum + (item["precio"] * item["cantidad"]),
    );
    setState(() {});
  }

  Future<void> guardarCompra() async {
    final compraId = await service.createCompra({
      "fecha": fechaCtrl.text,
      "proveedor": proveedorCtrl.text,
      "total": total,
      "almacen_id": almacenId,
    });

    if (compraId == null) return;

    await service.addDetalle(compraId, productos);
    await service.registrarInventario(almacenId, productos);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrar Compra")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: fechaCtrl,
              decoration: const InputDecoration(labelText: "Fecha"),
            ),
            TextField(
              controller: proveedorCtrl,
              decoration: const InputDecoration(labelText: "Proveedor"),
            ),

            const SizedBox(height: 10),
            Text("Productos", style: Theme.of(context).textTheme.titleLarge),

            Expanded(
              child: ListView.builder(
                itemCount: productos.length,
                itemBuilder: (_, i) {
                  final item = productos[i];
                  return Card(
                    child: ListTile(
                      title: Text("Producto ${i + 1}"),
                      subtitle: Column(
                        children: [
                          TextField(
                            decoration: const InputDecoration(
                              labelText: "ID producto",
                            ),
                            onChanged:
                                (v) =>
                                    item["producto_id"] = int.tryParse(v) ?? 0,
                          ),
                          TextField(
                            decoration: const InputDecoration(
                              labelText: "Cantidad",
                            ),
                            onChanged:
                                (v) =>
                                    item["cantidad"] = double.tryParse(v) ?? 0,
                          ),
                          TextField(
                            decoration: const InputDecoration(
                              labelText: "Precio",
                            ),
                            onChanged: (v) {
                              item["precio"] = double.tryParse(v) ?? 0;
                              calcularTotal();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Text("TOTAL: $total Bs"),

            ElevatedButton(
              onPressed: addProducto,
              child: const Text("Agregar Producto"),
            ),

            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: guardarCompra,
              child: const Text("Guardar Compra"),
            ),
          ],
        ),
      ),
    );
  }
}
