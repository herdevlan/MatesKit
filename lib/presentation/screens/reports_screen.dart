import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:matekit/data/remote/report_service.dart';
import 'package:intl/intl.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final reportService = ReportService();

  DateTime? fechaInicio;
  DateTime? fechaFin;

  List<Map<String, dynamic>> ventas = [];
  List<Map<String, dynamic>> compras = [];
  List<Map<String, dynamic>> movimientos = [];
  List<Map<String, dynamic>> topProductos = [];

  bool loading = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    fechaInicio = DateTime(now.year, now.month, 1);
    fechaFin = now;
    _cargarReportes();
  }

  Future<void> _cargarReportes() async {
    if (fechaInicio == null || fechaFin == null) return;

    setState(() => loading = true);
    try {
      ventas = await reportService.ventasPorFecha(fechaInicio!, fechaFin!);
      compras = await reportService.comprasPorFecha(fechaInicio!, fechaFin!);
      movimientos = await reportService.movimientosPorFecha(
        fechaInicio!,
        fechaFin!,
      );
      topProductos = await reportService.topProductos();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error al cargar reportes: $e')));
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> _seleccionarFechaInicio(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fechaInicio ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => fechaInicio = picked);
      _cargarReportes();
    }
  }

  Future<void> _seleccionarFechaFin(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fechaFin ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => fechaFin = picked);
      _cargarReportes();
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalVentas = ventas.fold(0.0, (sum, v) => sum + (v['total'] ?? 0));
    final totalCompras = compras.fold(0.0, (sum, c) => sum + (c['total'] ?? 0));

    return Scaffold(
      appBar: AppBar(title: const Text('Reportes')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _seleccionarFechaInicio(context),
                    child: Text(
                      'Inicio: ${DateFormat('yyyy-MM-dd').format(fechaInicio!)}',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _seleccionarFechaFin(context),
                    child: Text(
                      'Fin: ${DateFormat('yyyy-MM-dd').format(fechaFin!)}',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            loading
                ? const Center(child: CircularProgressIndicator())
                : Expanded(
                  child: ListView(
                    children: [
                      _buildTotalesCard('Total Ventas', totalVentas),
                      _buildTotalesCard('Total Compras', totalCompras),
                      const SizedBox(height: 12),
                      _buildChart(),
                      const SizedBox(height: 12),
                      _buildTopProductos(),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalesCard(String title, double value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value.toStringAsFixed(2) + ' Bs'),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    final spots =
        ventas.asMap().entries.map((e) {
          return FlSpot(e.key.toDouble(), (e.value['total'] ?? 0).toDouble());
        }).toList();

    if (spots.isEmpty) return const Text('No hay datos para el gráfico');

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  final index = value.toInt();
                  if (index >= 0 && index < ventas.length) {
                    return Text(
                      DateFormat(
                        'dd/MM',
                      ).format(DateTime.parse(ventas[index]['fecha'])),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 3,
              dotData: FlDotData(show: true),
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProductos() {
    if (topProductos.isEmpty) return const Text('No hay productos vendidos');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Top Productos',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...topProductos.map(
              (p) =>
                  Text('${p['producto_id']} - ${p['total_vendido']} unidades'),
            ),
          ],
        ),
      ),
    );
  }
}
