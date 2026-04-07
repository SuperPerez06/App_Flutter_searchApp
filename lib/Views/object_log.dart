import 'package:flutter/material.dart';

// 1. Cambiamos a StatefulWidget porque ahora la pantalla maneja datos (estado)
class RegisterLostScreen extends StatefulWidget {
  const RegisterLostScreen({super.key});

  @override
  State<RegisterLostScreen> createState() => _RegisterLostScreenState();
}

class _RegisterLostScreenState extends State<RegisterLostScreen> {
  
  // 2. Creamos los "Controladores" para atrapar el texto de cada campo
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  // Es una buena práctica limpiar los controladores cuando la pantalla se cierra
  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descController.dispose();
    super.dispose();
  }

  // 3. Función que crea la ventana emergente con los datos
  void _mostrarDatosRegistrados() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2B2E3D),
          title: const Text('¡Datos Guardados!', style: TextStyle(color: Colors.amberAccent)),
          content: Text(
            // Aquí unimos el texto usando la propiedad .text de los controladores
            'Nombre del objeto: ${_nameController.text}\n\n'
            'Lugar: ${_locationController.text}\n\n'
            'Descripción: ${_descController.text}',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Cierra el mensaje emergente
                Navigator.pop(context); // Regresa a la pantalla anterior (Home)
              },
              child: const Text('Aceptar', style: TextStyle(color: Colors.amberAccent, fontSize: 16)),
            ),
          ],
        );
      },
    );
  }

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
            
            // 4. Le pasamos su respectivo controlador a cada campo
            _buildTextField('Nombre del objeto', Icons.label, _nameController),
            const SizedBox(height: 15),
            
            _buildTextField('Última vez visto en...', Icons.location_on, _locationController),
            const SizedBox(height: 15),
            
            _buildTextField('Características particulares (Color, marca)', Icons.description, _descController, maxLines: 3),
            const SizedBox(height: 30),
            
            ElevatedButton(
              // 5. Al presionar el botón, llamamos a la función que muestra el mensaje
              onPressed: _mostrarDatosRegistrados, 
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

  // Modificamos esta función para que reciba el controlador
  Widget _buildTextField(String label, IconData icon, TextEditingController controller, {int maxLines = 1}) {
    return TextField(
      controller: controller, // Conectamos el controlador al campo de texto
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