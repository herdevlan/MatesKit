import 'package:flutter/material.dart';
import 'package:matekit/data/remote/inventory_service.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final inventoryService = InventoryService();

  String tipo = "tienda";
  int selectedId = 1;

  List<Map<String, dynamic>> items = [];

  @override
  void initState() {
    super.initState();
    load();
    inventoryService.subscribeToChanges(() {
      load();
    });
  }

  Future<void> load() async {
    final data = await inventoryService.getByLocation(tipo, selectedId);
    setState(() => items = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inventario")),

      body: Column(
        children: [
          // ▣ Filtro
          Row(
            children: [
              DropdownButton(
                value: tipo,
                items: [
                  const DropdownMenuItem(
                    value: "tienda",
                    child: Text("Tienda"),
                  ),
                  const DropdownMenuItem(
                    value: "almacen",
                    child: Text("Almacén"),
                  ),
                ],
                onChanged: (v) {
                  tipo = v!;
                  load();
                },
              ),
            ],
          ),

          // ▣ Lista de tarjetas
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final p = items[i];
                return Card(
                  child: ListTile(
                    title: Text(p["productos"]["nombre"]),
                    subtitle: Text("Stock: ${p["stock"]}"),
                    leading:
                        p["productos"]["imagen_url"] != null
                            ? Image.network(p["productos"]["imagen_url"])
                            : const Icon(Icons.inventory),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
