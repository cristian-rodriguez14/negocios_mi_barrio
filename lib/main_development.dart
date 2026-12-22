import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/dependencies.dart';

/// Punto de entrada de desarrollo: usa datos de ejemplo, sin Firebase.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MultiProvider(providers: developmentProviders(), child: const App()));
}
