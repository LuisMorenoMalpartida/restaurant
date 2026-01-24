import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar databaseFactory para web
  if (kIsWeb) {
    // En web, sqflite usa almacenamiento IndexedDB automáticamente
    // No necesita inicialización especial
  }
  
  runApp(const App());
}
