import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'presentation/screens/login_screen.dart';
import 'presentation/screens/register_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/product_list_screen.dart';
import 'presentation/screens/product_form_screen.dart';
import 'presentation/screens/inventory_screen.dart';
import 'presentation/screens/compras_form.dart';
import 'presentation/screens/ventas_form.dart';
import 'presentation/screens/transfer_form.dart';
import 'presentation/screens/reports_screen.dart';

import 'data/local/isar_repositories/sync_repository.dart';
import 'data/local/models/productos.isar.dart';

class App extends StatelessWidget {
  final Isar isar;
  final SupabaseClient supabase;
  final SyncRepository syncRepo;

  const App({
    super.key,
    required this.isar,
    required this.supabase,
    required this.syncRepo,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edustock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/splash':
            return MaterialPageRoute(builder: (_) => const SplashScreen());

          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());

          case '/register':
            return MaterialPageRoute(builder: (_) => const RegisterScreen());

          case '/home':
            return MaterialPageRoute(builder: (_) => const HomeScreen());

          case '/products':
            return MaterialPageRoute(
              builder:
                  (_) => ProductListScreen(
                    isar: isar,
                    supabase: supabase,
                    syncRepo: syncRepo,
                  ),
            );

          case '/product-form':
            return MaterialPageRoute(
              builder:
                  (_) => ProductFormScreen(
                    isar: isar,
                    supabase: supabase,
                    syncRepo: syncRepo,
                  ),
              settings: settings, // ← IMPORTANTE PARA PASAR ARGUMENTOS
            );

          case '/inventory':
            return MaterialPageRoute(builder: (_) => const InventoryScreen());

          case '/compras':
            return MaterialPageRoute(builder: (_) => const ComprasFormScreen());

          case '/ventas':
            return MaterialPageRoute(builder: (_) => const VentasFormScreen());

          case '/transferencia':
            return MaterialPageRoute(
              builder: (_) => const TransferFormScreen(),
            );

          case '/reportes':
            return MaterialPageRoute(builder: (_) => const ReportsScreen());

          default:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      },
    );
  }
}






/*import 'package:flutter/material.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/register_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/product_list_screen.dart';
import 'presentation/screens/product_form_screen.dart';
import 'presentation/screens/inventory_screen.dart';
import 'presentation/screens/compras_form.dart';
import 'presentation/screens/ventas_form.dart';
import 'presentation/screens/transfer_form.dart';
import 'presentation/screens/reports_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edustock',
      debugShowCheckedModeBanner: false,

      // Pantalla inicial
      home: const SplashScreen(),

      // Rutas
      routes: {
        "/login": (_) => const LoginScreen(),
        "/register": (_) => const RegisterScreen(),
        "/home": (_) => const HomeScreen(),
        "/products": (_) => const ProductListScreen(),
        "/product-form": (_) => const ProductFormScreen(),
        "/inventory": (_) => const InventoryScreen(),
        "/compras": (_) => const ComprasFormScreen(),
        '/ventas': (_) => const VentasFormScreen(),
        '/transferencia': (context) => const TransferFormScreen(),
        '/reportes': (context) => const ReportsScreen(),
      },

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
    );
  }
}






























/*import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'presentation/screens/login_screen.dart';
import 'presentation/screens/register_screen.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/splash_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edustock',

      debugShowCheckedModeBanner: false,

      // Pantalla inicial
      home: const SplashScreen(),

      // Rutas globales
      routes: {
        "/login": (_) => const LoginScreen(),
        "/register": (_) => const RegisterScreen(),
        "/home": (_) => const HomeScreen(),
      },

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
    );
  }
}
*/*/