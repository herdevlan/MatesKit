import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../data/local/isar_repositories/sync_repository.dart';
import '../../data/local/isar_service.dart';

/// Servicio global de conectividad
/// - Notifica estado online/offline vía Stream
/// - Dispara sincronización cuando vuelve la conexión
class ConnectivityService {
  final SyncRepository syncRepo;
  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  // onConnectivityChanged puede emitir List<ConnectivityResult> (nuevas versiones)
  StreamSubscription<dynamic>? _subscription;

  ConnectivityService(this.syncRepo) {
    _init();
  }

  Future<void> _init() async {
    // Asegurar DB abierta antes de cualquier sincronización
    await IsarService.openDB();

    // Suscribirse a cambios (maneja List<ConnectivityResult> y ConnectivityResult)
    _subscription = _connectivity.onConnectivityChanged.listen((event) {
      _handleStatus(event);
    });

    // chequeo inicial
    final initial = await checkConnection();
    _controller.add(initial);
    if (initial) {
      await syncRepo.processQueue();
    }
  }

  Future<void> _handleStatus(dynamic statusOrList) async {
    List<ConnectivityResult> statuses;

    if (statusOrList is ConnectivityResult) {
      statuses = [statusOrList];
    } else if (statusOrList is List<ConnectivityResult>) {
      statuses = statusOrList;
    } else if (statusOrList is Iterable) {
      // intento de cast genérico
      try {
        statuses = statusOrList.cast<ConnectivityResult>().toList();
      } catch (_) {
        statuses = [ConnectivityResult.none];
      }
    } else {
      statuses = [ConnectivityResult.none];
    }

    final online = statuses.any(
      (s) =>
          s == ConnectivityResult.mobile ||
          s == ConnectivityResult.wifi ||
          s == ConnectivityResult.ethernet,
    );

    _controller.add(online);

    if (online) {
      // Asegurar DB abierta y procesar cola
      await IsarService.openDB();
      await syncRepo.processQueue();
    }
  }

  /// Stream para widgets: true = online, false = offline
  Stream<bool> get connectivityStream => _controller.stream;

  /// Check manual de conexión
  Future<bool> checkConnection() async {
    final status = await _connectivity.checkConnectivity();
    return status == ConnectivityResult.mobile ||
        status == ConnectivityResult.wifi ||
        status == ConnectivityResult.ethernet;
  }

  /// Liberar recursos
  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
