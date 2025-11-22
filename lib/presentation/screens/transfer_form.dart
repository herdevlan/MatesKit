import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:matekit/data/local/isar_repositories/transferencias_repo.dart';
import 'package:matekit/data/local/isar_repositories/inventory_repo.dart';

class TransferService {
  final supabase = Supabase.instance.client;
  final transferRepo = TransferenciasRepo();
  final inventarioRepo = InventoryRepo();

  /// Crear transferencia online, si falla guarda offline
  Future<String> crearTransferencia({
    required String origenId,
    required String destinoId,
    required String autorId,
    required List<Map<String, dynamic>> items,
  }) async {
    // Validar stock antes de intentar
    for (var item in items) {
      final stock = await inventarioRepo.getStockProducto(
        item['producto_id'],
        origenId,
      );
      if ((item['cantidad'] as num) > stock) {
        throw Exception('Stock insuficiente para ${item['producto_id']}');
      }
    }

    try {
      final res = await supabase.rpc(
        'crear_transferencia_atomic',
        params: {
          'p_origen_id': origenId,
          'p_destino_id': destinoId,
          'p_autor_id': autorId,
          'p_items': items,
        },
      );

      if (res.error != null) throw Exception(res.error!.message);

      final data = res.data;
      if (data is Map && data.values.isNotEmpty)
        return data.values.first.toString();
      if (data is List && data.isNotEmpty && data.first is Map) {
        return (data.first as Map).values.first.toString();
      }

      throw Exception('No se recibió UUID de transferencia');
    } catch (_) {
      // Guardar offline
      await transferRepo.saveOfflineTransferencia({
        'origen_id': origenId,
        'destino_id': destinoId,
        'autor_id': autorId,
      }, items);
      rethrow;
    }
  }

  Future<void> descontarStockOrigen(
    String productoId,
    String origenId,
    int cantidad,
  ) async {
    await inventarioRepo.actualizarStockLocal(productoId, origenId, -cantidad);
  }

  Future<void> aumentarStockDestino(
    String productoId,
    String destinoId,
    int cantidad,
  ) async {
    await inventarioRepo.actualizarStockLocal(productoId, destinoId, cantidad);
  }
}

class TransferFormScreen extends StatefulWidget {
  const TransferFormScreen({super.key});

  @override
  State<TransferFormScreen> createState() => _TransferFormScreenState();
}

class _TransferFormScreenState extends State<TransferFormScreen> {
  final transferService = TransferService();

  String? origenId;
  String? destinoId;
  String autorId = '';
  List<Map<String, dynamic>> productosSeleccionados = [];
  bool loading = false;

  List<Map<String, dynamic>> almacenes = [];
  List<Map<String, dynamic>> productos = [];

  final supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    final user = supabase.auth.currentUser;
    autorId = user?.id ?? '';
    _loadMasterData();
  }

  Future<void> _loadMasterData() async {
    try {
      final almacenesRes = await supabase.from('almacenes').select();
      final productosRes = await supabase.from('productos').select();

      setState(() {
        almacenes = List<Map<String, dynamic>>.from(almacenesRes);
        productos = List<Map<String, dynamic>>.from(productosRes);
        if (almacenes.isNotEmpty) origenId = almacenes.first['id'] as String;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Error al cargar datos')));
    }
  }

  void addProducto(Map<String, dynamic> product) {
    final existing = productosSeleccionados.indexWhere(
      (p) => p['producto_id'] == product['id'],
    );
    if (existing >= 0) {
      productosSeleccionados[existing]['cantidad'] += 1;
    } else {
      productosSeleccionados.add({
        'producto_id': product['id'],
        'nombre': product['nombre'],
        'cantidad': 1,
      });
    }
    setState(() {});
  }

  void removeProducto(int index) {
    productosSeleccionados.removeAt(index);
    setState(() {});
  }

  Future<void> _guardarTransferencia() async {
    if (origenId == null ||
        destinoId == null ||
        productosSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seleccione origen, destino y productos')),
      );
      return;
    }

    setState(() => loading = true);

    final itemsForRpc =
        productosSeleccionados
            .map(
              (e) => {
                'producto_id': e['producto_id'],
                'cantidad': e['cantidad'],
              },
            )
            .toList();

    try {
      await transferService.crearTransferencia(
        origenId: origenId!,
        destinoId: destinoId!,
        autorId: autorId,
        items: itemsForRpc,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transferencia realizada correctamente')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sin conexión — transferencia guardada offline'),
        ),
      );
      Navigator.pop(context);
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Transferencia')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: origenId,
              items:
                  almacenes
                      .map(
                        (a) => DropdownMenuItem(
                          value: a['id'] as String,
                          child: Text(a['nombre'] ?? ''),
                        ),
                      )
                      .toList(),
              onChanged: (v) => setState(() => origenId = v),
              decoration: const InputDecoration(labelText: 'Almacén Origen'),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: destinoId,
              items:
                  almacenes
                      .map(
                        (a) => DropdownMenuItem(
                          value: a['id'] as String,
                          child: Text(a['nombre'] ?? ''),
                        ),
                      )
                      .toList(),
              onChanged: (v) => setState(() => destinoId = v),
              decoration: const InputDecoration(labelText: 'Almacén Destino'),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: productos.length,
                itemBuilder: (_, i) {
                  final p = productos[i];
                  return ListTile(
                    title: Text(p['nombre'] ?? ''),
                    trailing: ElevatedButton(
                      onPressed: () => addProducto(p),
                      child: const Text('Agregar'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: _guardarTransferencia,
                  child: const Text('Guardar Transferencia'),
                ),
          ],
        ),
      ),
    );
  }
}
