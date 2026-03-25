import 'package:flutter/material.dart';

class RecoveryConfirmationScreen extends StatelessWidget {
  const RecoveryConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 100, color: Colors.greenAccent),
              const SizedBox(height: 30),
              const Text(
                '¡Solicitud Enviada!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.amberAccent),
              ),
              const SizedBox(height: 15),
              const Text(
                'Hemos notificado a la otra parte. Por favor, acércate a la oficina de administración para concretar la entrega.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2B2E3D),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Volver al Inicio'),
              )
            ],
          ),
        ),
      ),
    );
  }
}