import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? rol;
  String? nombre;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserRol();
  }

  // Obtener rol y nombre del usuario desde Supabase
  Future<void> fetchUserRol() async {
    final supabase = Supabase.instance.client;
    final currentUser = supabase.auth.currentUser;

    if (currentUser != null) {
      final response =
          await supabase
              .from('usuarios')
              .select('rol, nombre')
              .eq('id', currentUser.id)
              .single();

      setState(() {
        rol = response['rol'] as String?;
        nombre = response['nombre'] as String?;
        isLoading = false;
      });
    } else {
      // Usuario no autenticado, redirigir a login
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
      }
    }
  }

  // Construir Drawer dinámico según el rol
  Drawer buildDrawer(String rol) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(nombre ?? ''),
            accountEmail: Text(
              Supabase.instance.client.auth.currentUser?.email ?? '',
            ),
            currentAccountPicture: CircleAvatar(
              child: Text(
                (nombre != null && nombre!.isNotEmpty) ? nombre![0] : '',
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          if (rol == 'encargado_tienda') ...[
            ListTile(
              leading: const Icon(Icons.point_of_sale),
              title: const Text('Ventas'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VentasScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.store),
              title: const Text('Inventario Tienda'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InventarioTiendaScreen(),
                  ),
                );
              },
            ),
          ],
          if (rol == 'encargado_almacen') ...[
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Compras'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ComprasScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text('Inventario Almacén'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InventarioAlmacenScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: const Text('Transferencias'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TransferenciasScreen(),
                  ),
                );
              },
            ),
          ],
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            onTap: () async {
              await Supabase.instance.client.auth.signOut();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bienvenido ${nombre ?? ""}')),
      drawer: rol != null ? buildDrawer(rol!) : null,
      body: Center(
        child:
            isLoading
                ? const CircularProgressIndicator()
                : const Text(
                  'Selecciona un módulo desde el menú lateral',
                  style: TextStyle(fontSize: 18),
                ),
      ),
    );
  }
}

/// -------------------
/// Pantallas placeholder para navegación
/// -------------------
class VentasScreen extends StatelessWidget {
  const VentasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ventas')),
      body: const Center(child: Text('Pantalla de Ventas')),
    );
  }
}

class InventarioTiendaScreen extends StatelessWidget {
  const InventarioTiendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventario Tienda')),
      body: const Center(child: Text('Pantalla de Inventario Tienda')),
    );
  }
}

class ComprasScreen extends StatelessWidget {
  const ComprasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compras')),
      body: const Center(child: Text('Pantalla de Compras')),
    );
  }
}

class InventarioAlmacenScreen extends StatelessWidget {
  const InventarioAlmacenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventario Almacén')),
      body: const Center(child: Text('Pantalla de Inventario Almacén')),
    );
  }
}

class TransferenciasScreen extends StatelessWidget {
  const TransferenciasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transferencias')),
      body: const Center(child: Text('Pantalla de Transferencias')),
    );
  }
}



/*import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Inicio"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await supabase.auth.signOut();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: Center(
        child:
            user == null
                ? const Text("No estás autenticado")
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Bienvenido",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      user.email ?? "Usuario sin email",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
      ),
    );
  }
}










*/











/*import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    final user = supabase.auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Inicio"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await supabase.auth.signOut();

              if (!context.mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: Center(
        child:
            user == null
                ? const Text("No estás autenticado")
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Bienvenido",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      user.email ?? "Usuario sin email",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
      ),
    );
  }
}
*/