import 'package:flutter/material.dart';


class MultijugadorPage extends StatelessWidget 
{
  const MultijugadorPage({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(title: const Text('Modo Multijugador')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {}, // Aquí irá la funcionalidad para crear sala
              child: const Text('Crear sala'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {}, // Aquí irá la funcionalidad para unirse a sala
              child: const Text('Unirse a sala'),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Regresar'),
            ),
          ],
        ),
      ),
    );
  }
}