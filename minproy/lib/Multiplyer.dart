import 'package:flutter/material.dart';
import 'SalaPage.dart';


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
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => CrearSalaDialog(),
                );
              },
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

// --- Dialog para crear sala ---
class CrearSalaDialog extends StatefulWidget {
  const CrearSalaDialog({super.key});

  @override
  State<CrearSalaDialog> createState() => _CrearSalaDialogState();
}

class _CrearSalaDialogState extends State<CrearSalaDialog> {
  String _leccionSeleccionada = 'Lección 1';
  bool _esPrivada = false;
  final TextEditingController _amigoController = TextEditingController();

  @override
  void dispose() {
    _amigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Crear sala'),
      content: SizedBox(
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Selecciona lección:'),
            DropdownButton<String>(
              value: _leccionSeleccionada,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'Lección 1', child: Text('Lección 1')),
                DropdownMenuItem(value: 'Lección 2', child: Text('Lección 2')),
                DropdownMenuItem(value: 'Lección 3', child: Text('Lección 3')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _leccionSeleccionada = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Sala privada'),
                Switch(
                  value: _esPrivada,
                  onChanged: (value) {
                    setState(() {
                      _esPrivada = value;
                    });
                  },
                ),
                const Text('Pública'),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Invitar amigo:'),
            TextField(
              controller: _amigoController,
              decoration: const InputDecoration(
                hintText: 'Nombre o correo del amigo',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SalaPage(
                  leccion: _leccionSeleccionada,
                  esPrivada: _esPrivada,
                  amigo: _amigoController.text,
                ),
              ),
            );
          },
          child: const Text('Crear'),
        ),
      ],
    );
  }
}