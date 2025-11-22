// lib/data/remote/auth_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/auth_result.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<AuthResult> login(String email, String password) async {
    try {
      await supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return AuthResult(success: true, message: "Login correcto");
    } on AuthException catch (e) {
      return AuthResult(success: false, message: e.message);
    } catch (e) {
      return AuthResult(success: false, message: "Error inesperado: $e");
    }
  }

  Future<AuthResult> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final trimmedEmail = email.trim();
      if (!trimmedEmail.contains('@') || !trimmedEmail.contains('.')) {
        return AuthResult(success: false, message: "Email inválido");
      }

      // Crear usuario en Supabase Auth
      final res = await supabase.auth.signUp(
        email: trimmedEmail,
        password: password.trim(),
      );

      if (res.user == null) {
        return AuthResult(
          success: false,
          message: "Error desconocido al registrar usuario",
        );
      }

      // Insertar perfil en tabla 'profiles' (asegúrate de crear esta tabla en Supabase)
      await supabase.from('profiles').insert({
        'id': res.user!.id,
        'email': trimmedEmail,
        'name': name.trim(),
        'role':
            trimmedEmail.contains('admin')
                ? 'admin'
                : trimmedEmail.contains('tienda')
                ? 'encargado_tienda'
                : 'encargado_almacen',
      });

      return AuthResult(success: true, message: "Registro exitoso");
    } on AuthException catch (e) {
      return AuthResult(success: false, message: e.message);
    } catch (e) {
      return AuthResult(success: false, message: "Error inesperado: $e");
    }
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  User? currentUser() {
    return supabase.auth.currentUser;
  }

  /// Crear automáticamente 3 usuarios de prueba
  Future<void> createTestUsers() async {
    await register('Administrador', 'admin@gmail.com', 'Admin123!');
    await register('Tienda A', 'tiendaA@gmail.com', 'Pass123!');
    await register('Almacén 1', 'almacen1@gmail.com', 'Pass123!');
  }
}
