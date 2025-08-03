import 'package:flutter/material.dart';
import 'LessonPage.dart';

class LocalPage extends StatelessWidget 
{
  const LocalPage({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold
    (
      appBar: AppBar(title: const Text('Modo Local')),
      body: Center
      (
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LessonPage()),
            );
          },
          child: const Text('Iniciar lección'),
        ),
      ),
    );
  }
}