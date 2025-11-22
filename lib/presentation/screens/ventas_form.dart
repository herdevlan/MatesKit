import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:matekit/data/remote/venta_service.dart';
import 'package:matekit/data/local/isar_repositories/ventas_repo.dart';

class VentasFormScreen extends StatefulWidget {
  const VentasFormScreen({super.key});

  @override
  State<VentasFormScreen> createState() => _VentasFormScreenState();
}

class _VentasFormScreenState extends State<VentasFormScreen> {
  final ventaService = VentaService();
  final ventasRepo = VentasRepo();

  // Datos para el formulario
  String? tiendaId;
  String cliente = '';
  String autorId = ''; // toma supabase.auth.currentUser!.id
  List<Map<String, dynamic>> productosSeleccionados = [];

  // listas cargadas desde server
  List<Map<String, dynamic>> tiendas = [];
  List<Map<String, dynamic>> productos = [];

  bool loading = false;

  @override
  void initState() {
    super.initState();
    _loadMasterData();
    final user = Supabase.instance.client.auth.currentUser;
    autorId = user?.id ?? '';
  }

  Future<void> _loadMasterData() async {
    final supabase = Supabase.instance.client;

    final tiendasRes = await supabase.from('tiendas').select().order('nombre');

    final productosRes = await supabase
        .from('productos')
        .select()
        .order('nombre');

    setState(() {
      tiendas = tiendasRes.cast<Map<String, dynamic>>();
      productos = productosRes.cast<Map<String, dynamic>>();

      if (tiendas.isNotEmpty && tiendaId == null) {
        tiendaId = tiendas.first['id'] as String;
      }
    });
  }

  void addProductoToCart(Map<String, dynamic> product) {
    // cantidad por defecto = 1
    final existing = productosSeleccionados.indexWhere(
      (p) => p['producto_id'] == product['id'],
    );
    if (existing >= 0) {
      productosSeleccionados[existing]['cantidad'] += 1;
      productosSeleccionados[existing]['subtotal'] =
          (productosSeleccionados[existing]['cantidad'] as num) *
          (productosSeleccionados[existing]['precio_unitario'] as num);
    } else {
      productosSeleccionados.add({
        'producto_id': product['id'],
        'nombre': product['nombre'],
        'precio_unitario':
            (product['precio_venta'] ?? product['precio_compra'] ?? 0)
                .toDouble(),
        'cantidad': 1,
        'subtotal':
            (product['precio_venta'] ?? product['precio_compra'] ?? 0)
                .toDouble(),
      });
    }
    setState(() {});
  }

  void removeProductoFromCart(int index) {
    productosSeleccionados.removeAt(index);
    setState(() {});
  }

  double calcularTotal() {
    return productosSeleccionados.fold(
      0.0,
      (s, e) => s + (e['subtotal'] as num).toDouble(),
    );
  }

  Future<void> _guardarVenta() async {
    if (tiendaId == null || productosSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seleccione tienda y productos')),
      );
      return;
    }

    setState(() => loading = true);

    final ventaPayload = {
      // si guardas offline, asigna id vacía o temporal
      'fecha': DateTime.now().toIso8601String(),
      'cliente': cliente,
      'tienda_id': tiendaId,
      'autor_id': autorId,
      'total': calcularTotal(),
    };

    // prepara lista items para RPC
    final itemsForRpc =
        productosSeleccionados
            .map(
              (e) => {
                'producto_id': e['producto_id'],
                'cantidad': e['cantidad'],
                'precio_unitario': e['precio_unitario'],
              },
            )
            .toList();

    try {
      // Intentar crear venta atómica vía RPC
      final ventaUuid = await ventaService.createVentaAtomic(
        tiendaId: tiendaId!,
        cliente: cliente,
        fecha: DateTime.now(),
        autorId: autorId,
        items: itemsForRpc,
      );

      // Éxito online
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Venta registrada correctamente')),
      );

      // navegar o limpiar form
      Navigator.pop(context);
    } catch (e) {
      // Fallback offline: guardar en Isar para sincronizar después
      await ventasRepo.saveOfflineVenta(ventaPayload, itemsForRpc);

      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sin conexión — venta guardada en modo offline'),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = calcularTotal();

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Venta')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // tiendas select
            DropdownButtonFormField<String>(
              value: tiendaId,
              items:
                  tiendas
                      .map(
                        (t) => DropdownMenuItem(
                          value: t['id'] as String,
                          child: Text(t['nombre'] ?? ''),
                        ),
                      )
                      .toList(),
              onChanged: (v) => setState(() => tiendaId = v),
              decoration: const InputDecoration(labelText: 'Tienda'),
            ),

            const SizedBox(height: 8),

            TextField(
              decoration: const InputDecoration(
                labelText: 'Cliente (opcional)',
              ),
              onChanged: (v) => cliente = v,
            ),

            const SizedBox(height: 12),

            // lista de productos (simple: botón para agregar)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Productos',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: productos.length,
                      itemBuilder: (_, i) {
                        final p = productos[i];
                        return ListTile(
                          leading:
                              p['imagen_url'] != null
                                  ? Image.network(
                                    p['imagen_url'],
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.cover,
                                  )
                                  : const Icon(Icons.inventory_2),
                          title: Text(p['nombre'] ?? ''),
                          subtitle: Text(
                            'Precio: ${p['precio_venta']?.toString() ?? p['precio_compra']?.toString() ?? '0'}',
                          ),
                          trailing: ElevatedButton(
                            onPressed:
                                () => addProductoToCart(
                                  p as Map<String, dynamic>,
                                ),
                            child: const Text('Agregar'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // carrito resumido
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  ...productosSeleccionados.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final item = entry.value;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text('${item['nombre']} x${item['cantidad']}'),
                        ),
                        Text(
                          '${(item['subtotal'] as num).toStringAsFixed(2)} Bs',
                        ),
                        IconButton(
                          onPressed: () => removeProductoFromCart(idx),
                          icon: const Icon(Icons.delete, size: 18),
                        ),
                      ],
                    );
                  }).toList(),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '${total.toStringAsFixed(2)} Bs',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: _guardarVenta,
                  child: const Text('Guardar Venta'),
                ),
          ],
        ),
      ),
    );
  }
}
