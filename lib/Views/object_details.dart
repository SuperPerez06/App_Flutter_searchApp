import 'package:flutter/material.dart';

class ObjectDetailsScreen extends StatelessWidget {
  const ObjectDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalles del Objeto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF2B2E3D),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.image, size: 100, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Mochila Azul', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.amberAccent)),
            const SizedBox(height: 5),
            const Chip(label: Text('Perdido'), backgroundColor: Colors.redAccent),
            const SizedBox(height: 20),
            const Text('Descripción:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text('Mochila marca X, contenía libros de matemáticas y un estuche negro.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            const ListTile(
              leading: Icon(Icons.location_on, color: Colors.cyanAccent),
              title: Text('Lugar: Patio Principal'),
            ),
            const ListTile(
              leading: Icon(Icons.calendar_today, color: Colors.cyanAccent),
              title: Text('Fecha: 24 de Marzo, 2026'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/recovery_confirmation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('¡Es mío! Reclamar Objeto', style: TextStyle(fontSize: 18)),
            )
          ],
        ),
      ),
    );
  }
}