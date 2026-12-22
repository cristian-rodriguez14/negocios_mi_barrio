import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/dependencies.dart';

/// Punto de entrada de producción: cuentas y negocios en Firebase.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // Idioma del correo para recuperar la contraseña.
  await FirebaseAuth.instance.setLanguageCode('es');

  runApp(MultiProvider(providers: productionProviders(), child: const App()));
}
