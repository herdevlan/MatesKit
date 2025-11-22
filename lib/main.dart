import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'data/local/isar_service.dart';
import 'data/local/isar_repositories/sync_repository.dart';
import 'core/services/connectivity_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await IsarService.clearDB(); // 🔥 Limpia isar antes de pruebas

  // 1 Cargar variables del archivo .env
  await dotenv.load(fileName: ".env");

  // 2 Inicializar Supabase usando las variables cargadas
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  // 3 Abrir base de datos local Isar
  final isar = await IsarService.openDB();

  // 4 Repositorio de sincronización (Isar + Supabase)
  final syncRepo = SyncRepository(isar, Supabase.instance.client);

  // 5Servicio de conectividad
  final connectivityService = ConnectivityService(syncRepo);

  // 6 Ejecutar la app
  runApp(
    App(isar: isar, supabase: Supabase.instance.client, syncRepo: syncRepo),
  );
}
