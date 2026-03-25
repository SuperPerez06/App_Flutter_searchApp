import 'package:flutter/material.dart';

class RegisterFoundScreen extends StatelessWidget {
  const RegisterFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Encontré un objeto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Completa los datos del objeto que encontraste:', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            _buildTextField('Nombre del objeto', Icons.label),
            const SizedBox(height: 15),
            _buildTextField('Categoría (Ej: Electrónica, Ropa)', Icons.category),
            const SizedBox(height: 15),
            _buildTextField('Lugar donde lo encontraste', Icons.location_on),
            const SizedBox(height: 15),
            _buildTextField('Descripción adicional', Icons.description, maxLines: 3),
            const SizedBox(height: 20),
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF2B2E3D),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey, style: BorderStyle.solid),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt, color: Colors.grey, size: 40),
                  Text('Añadir fotografía', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Registrar Objeto Encontrado', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF2B2E3D),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}