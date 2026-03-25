import 'package:flutter/material.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tus Matches', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3, // Ejemplo con 3 coincidencias
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF2B2E3D),
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Match Encontrado', style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold)),
                      Text('85%', style: TextStyle(color: Colors.greenAccent, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildItemColumn('Tú perdiste', 'Cuaderno Azul', 'Aula 204'),
                      const Icon(Icons.sync, color: Colors.amberAccent, size: 30),
                      _buildItemColumn('Alguien encontró', 'Cuaderno Azul', 'Biblioteca'),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/recovery_confirmation');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amberAccent,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 40),
                    ),
                    child: const Text('Iniciar Recuperación'),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildItemColumn(String title, String item, String location) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 5),
        const Icon(Icons.book, size: 40, color: Colors.cyanAccent),
        Text(item, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(location, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}