/*
*-- Mostrar palabras arriba en ingles y tu la traduces en espanol --*
 1. transisionar al nivel seleccionado
 2. Mostrar la palabras para traducir, mostrar varias optiones de palabas abajo
 3. Esperar a que el usuario eliga el orden de las palabras

*-- Base de datos de palabras --*
 - Llenar manualmente
 - Jalar del internet
 - Una biblioteca de palabras
*/

import 'package:flutter/material.dart';

class MapaPage extends StatefulWidget {
  const MapaPage({super.key});

  @override
  State<MapaPage> createState() => _MapaPageState();
}

class _MapaPageState extends State<MapaPage> 
{
  // Posición del personaje en el mapa (valores entre 0 y 1)
  double posX = 0.5;
  double posY = 0.5;

  void moverPersonaje(Offset localPosition, Size size) 
  {
    setState(() 
    {
      posX = localPosition.dx / size.width;
      posY = localPosition.dy / size.height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          return GestureDetector(
            onTapDown: (details) {
              moverPersonaje(details.localPosition, size);
            },
            child: Stack(
              children: [
                // Fondo del mapa
                Container(color: Colors.blue[100]),
                // Puntos de interés (ejemplo)
                Positioned(
                  left: size.width * 0.2 - 15,
                  top: size.height * 0.2 - 15,
                  child: const Icon(Icons.star, color: Colors.orange, size: 30),
                ),
                Positioned(
                  left: size.width * 0.8 - 15, // inv esto
                  top: size.height * 0.7 - 15,
                  child: const Icon(Icons.star, color: Colors.orange, size: 30),
                ),
                // Personaje
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 400),
                  left: size.width * posX - 25,
                  top: size.height * posY - 25,
                  child: Image.asset(
                    'assets/personaje.png', // ponerle una imag
                    width: 50,
                    height: 50,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 50, color: Colors.blue),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
