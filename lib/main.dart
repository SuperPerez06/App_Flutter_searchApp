import 'package:flutter/material.dart';

// Importa todas tus vistas
// Importa todas tus vistas respetando la carpeta Views con mayúscula y tus nombres de archivo
import 'Views/login.dart';
import 'Views/home.dart';
import 'Views/match.dart';
import 'Views/objects_catalog.dart';
import 'Views/object_details.dart';
import 'Views/object_log.dart';           // Asumiendo que aquí pusiste "Registrar Perdido"
import 'Views/found_objects_log.dart';    // Asumiendo que aquí pusiste "Registrar Encontrado"
import 'Views/confirm_match.dart';        // Asumiendo que aquí pusiste "Confirmación"
import 'Views/admin.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Share - Objetos Perdidos',
      debugShowCheckedModeBanner: false,
      // Define un tema oscuro basado en los colores de tus imágenes
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1B1D28), // Fondo principal oscuro
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent, // Barra superior transparente
          elevation: 0,
        ),
        primarySwatch: Colors.orange, // Color para botones principales
        useMaterial3: true,
      ),
      // Pantalla inicial según tus imágenes (Imagen 3 - Login)
      initialRoute: '/login', 
      
      // Diccionario de rutas
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/matches': (context) => const MatchesScreen(),
        '/catalogue': (context) => const CatalogueScreen(),
        '/object_details': (context) => const ObjectDetailsScreen(),
        '/register_lost': (context) => const RegisterLostScreen(),
        '/register_found': (context) => const RegisterFoundScreen(),
        '/recovery_confirmation': (context) => const RecoveryConfirmationScreen(),
        '/admin_panel': (context) => const AdminPanelScreen(),
      },
    );
  }
}