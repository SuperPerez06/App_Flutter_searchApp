import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // Para el BottomNavigationBar

  // Lista de widgets para cada pestaña
  static const List<Widget> _widgetOptions = <Widget>[
    _HomeTabContent(), // Contenido de la Imagen 2
    Text('Catalogue Tab Placeholder'), // Aquí irá la Imagen 5
    Text('Matches Tab Placeholder'), // Aquí irá la Imagen 1
    Text('Profile Tab Placeholder'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coincidencias', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          const Icon(Icons.flash_on, color: Colors.amberAccent),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
        ],
      ),
      body: _widgetOptions.elementAt(_selectedIndex), // Muestra el contenido según pestaña
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.flash_on), label: 'Matches'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amberAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // Cambia la pestaña
          });
        },
      ),
    );
  }
}

// Contenido principal de la pestaña de Inicio
class _HomeTabContent extends StatelessWidget {
  const _HomeTabContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Hola, Diego ', style: TextStyle(fontSize: 16)),
              const Icon(Icons.back_hand, color: Colors.amberAccent, size: 20),
              const Spacer(),
              // Avatar con iniciales
              const CircleAvatar(
                backgroundColor: Colors.deepOrangeAccent,
                child: Text('DC', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Share',
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.amberAccent),
          ),
          const SizedBox(height: 20),
          // Fila de tarjetas de estado
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatusCard('14', 'Perdidos', Colors.redAccent),
              _buildStatusCard('9', 'Encontrados', Colors.greenAccent),
              _buildStatusCard('3', 'Coincidencias', Colors.amberAccent),
            ],
          ),
          const SizedBox(height: 25),
          // Botones de acción principales
          Row(
            children: [
              _buildActionButton(context, Icons.add, '+ Perdí algo', '/register_lost'),
              const SizedBox(width: 15),
              _buildActionButton(context, Icons.search_off, '+ Encontré algo', '/register_found'),
            ],
          ),
          const SizedBox(height: 30),
          // Sección 'Coincidencias recientes'
          const Text('Coincidencias recientes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildMatchCard(context),
          const SizedBox(height: 30),
          // Sección 'Últimos registros'
          const Text('Últimos registros',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          // Aquí puedes añadir un ListView con registros reales
          _buildItemCard(Icons.book, 'Cuaderno de Matemáticas', 'Perdido - Aula 204 - Hoy 8:30am', Colors.redAccent, context),
          const SizedBox(height: 10),
          _buildItemCard(Icons.headset, 'Audífonos negros', 'Encontrado - Biblioteca - Ayer', Colors.greenAccent, context),
        ],
      ),
    );
  }

  // Función para construir tarjetas de estado
  Widget _buildStatusCard(String count, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: 100,
      decoration: BoxDecoration(
          color: const Color(0xFF2B2E3D), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text(count, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  // Función para construir botones de acción
  Widget _buildActionButton(BuildContext context, IconData icon, String label, String route) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.pushNamed(context, route); // Navega a la ruta indicada
        },
        icon: Icon(icon, color: Colors.black87),
        label: Text(label, style: const TextStyle(color: Colors.black87)),
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amberAccent, minimumSize: const Size(0, 50)),
      ),
    );
  }

  // Función para construir una tarjeta de coincidencia
  Widget _buildMatchCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: const Color(0xFF2B2E3D),
          border: Border.all(color: Colors.orangeAccent),
          borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.flash_on, color: Colors.orangeAccent, size: 20),
              const SizedBox(width: 10),
              const Text('MATCH ENCONTRADO',
                  style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
              const Spacer(),
              const Text('87%',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.amberAccent)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Column(
                children: [
                  const Icon(Icons.work_history, size: 28, color: Colors.pinkAccent),
                  Text('Mochila azul', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Text('Perdida - 3B', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.sync, color: Colors.grey),
              const Spacer(),
              Column(
                children: [
                  const Icon(Icons.assignment, size: 28, color: Colors.pinkAccent),
                  Text('Mochila azul', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Text('Encontrada - Patio', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Función para construir tarjetas de objetos
  Widget _buildItemCard(IconData icon, String title, String subtitle, Color statusColor, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: const Color(0xFF2B2E3D), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, size: 28, color: Colors.cyanAccent),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(5)),
            child: Text(subtitle.contains('Perdido') ? 'Perdido' : 'Encontrado',
                style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}