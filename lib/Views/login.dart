import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView( // Para evitar que el teclado oculte campos
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icono de Lupa
              const Icon(Icons.search, size: 80, color: Colors.cyanAccent),
              const SizedBox(height: 20),
              // Logo de 'Share'
              const Text(
                'Share',
                style: TextStyle(
                    fontSize: 48, fontWeight: FontWeight.bold, color: Colors.amberAccent),
              ),
              const Text(
                'Sistema de objetos perdidos',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 50),
              // Campos de formulario
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Ingresa a tu cuenta', style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(height: 15),
              // Campo Institución
              _buildTextFormField(Icons.school, 'Institución Educativa', 'San José'),
              const SizedBox(height: 15),
              // Campo Correo
              _buildTextFormField(Icons.email, 'CORREO INSTITUCIONAL', '[email protected]'),
              const SizedBox(height: 15),
              // Campo Contraseña
              _buildTextFormField(Icons.lock, 'CONTRASEÑA', '********', isPassword: true),
              const SizedBox(height: 30),
              // Botón Iniciar Sesión
              ElevatedButton(
                onPressed: () {
                  // Al presionar, vamos a Home (Imagen 2)
                  Navigator.pushReplacementNamed(context, '/home');
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.amberAccent, // Color de fondo
                  foregroundColor: Colors.black87, // Color del texto
                ),
                child: const Text('Iniciar sesión',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
              // Enlace 'Recuperar'
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('¿Olvidaste tu contraseña?', style: TextStyle(color: Colors.grey)),
                  TextButton(onPressed: () {}, child: const Text('Recuperar', style: TextStyle(color: Colors.amberAccent))),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Acceso exclusivo para la comunidad educativa',
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  // Función auxiliar para construir campos de texto
  Widget _buildTextFormField(IconData icon, String label, String hint, {bool isPassword = false}) {
    return TextFormField(
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey),
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: const Color(0xFF2B2E3D), // Color de campo
      ),
    );
  }
}