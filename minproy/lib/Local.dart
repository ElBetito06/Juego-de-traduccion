import 'package:flutter/material.dart';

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
        child: ElevatedButton
        (
          onPressed: () => Navigator.pop(context),
          child: const Text('Regresar'),
        ),
      ),
    );
  }
}