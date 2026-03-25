import 'package:flutter/material.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo Global')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar objetos...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFF2B2E3D),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/object_details'),
                  child: Card(
                    color: const Color(0xFF2B2E3D),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.device_unknown, size: 60, color: Colors.cyanAccent),
                        const SizedBox(height: 10),
                        const Text('Objeto Desconocido', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(index % 2 == 0 ? 'Perdido' : 'Encontrado', 
                            style: TextStyle(color: index % 2 == 0 ? Colors.redAccent : Colors.greenAccent)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}