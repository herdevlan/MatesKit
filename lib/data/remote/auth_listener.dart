import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthListener extends StatefulWidget {
  final Widget child;
  const AuthListener({super.key, required this.child});

  @override
  State<AuthListener> createState() => _AuthListenerState();
}

class _AuthListenerState extends State<AuthListener> {
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();

    _subscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      event,
    ) {
      if (!mounted) return;

      if (event.event == AuthChangeEvent.signedOut) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
      } else if (event.event == AuthChangeEvent.signedIn) {
        Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
