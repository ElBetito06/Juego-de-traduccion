import 'package:flutter/material.dart';

class SalaPage extends StatelessWidget {
  final String leccion;
  final bool esPrivada;
  final String amigo;

  const SalaPage({
    super.key,
    required this.leccion,
    required this.esPrivada,
    required this.amigo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sala Multijugador'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Lección: $leccion', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text('Tipo de sala: ${esPrivada ? 'Privada' : 'Pública'}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text('Amigo invitado: ${amigo.isEmpty ? 'Ninguno' : amigo}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Aquí podrías iniciar la lección multijugador
              },
              child: const Text('Iniciar lección'),
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Regresar'),
            ),
          ],
        ),
      ),
    );
  }
}
