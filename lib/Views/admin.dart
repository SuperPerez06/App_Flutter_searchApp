import 'package:flutter/material.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Administración', style: TextStyle(color: Colors.amberAccent)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Estadísticas Generales', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard('Usuarios', '124', Icons.people, Colors.cyanAccent),
              _buildStatCard('Resueltos', '45', Icons.check_circle, Colors.greenAccent),
            ],
          ),
          const SizedBox(height: 30),
          const Text('Reportes Pendientes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildAdminListItem('Mochila Azul', 'Reporte de pérdida', context),
          _buildAdminListItem('Calculadora Casio', 'Objeto entregado', context),
          _buildAdminListItem('Llaves de auto', 'Match pendiente de revisión', context),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF2B2E3D), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAdminListItem(String title, String subtitle, BuildContext context) {
    return Card(
      color: const Color(0xFF2B2E3D),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.warning, color: Colors.amberAccent),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Acción del admin
        },
      ),
    );
  }
}