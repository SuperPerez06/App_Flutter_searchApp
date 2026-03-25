import 'package:flutter/material.dart';

class RegisterLostScreen extends StatelessWidget {
  const RegisterLostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perdí un objeto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tranquilo, te ayudaremos. ¿Qué perdiste?', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            _buildTextField('Nombre del objeto', Icons.label),
            const SizedBox(height: 15),
            _buildTextField('Última vez visto en...', Icons.location_on),
            const SizedBox(height: 15),
            _buildTextField('Características particulares (Color, marca)', Icons.description, maxLines: 3),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Registrar Objeto Perdido', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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