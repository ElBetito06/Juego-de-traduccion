// -- Pagina Principal
// -- Continuar con tu leccion
// ---L Multijugador
// -----L Crear Sala 
// -------L Seleccionar leccion 
// -------L Seleccionar dificultad
// -------L Sala publica o privada
// -------L Invitar amigo
// ---------L Empezar
// -----L Unirse a Sala (publica)
// -------L Empezar
// ---L Solo
// -----L Tutorial
// -----L Empezar

/*
Estoy contruyendo una app donde los jugadores pelean entre ellos usando palabras, similar a los peleadores de tecleados pero usando un lenguaje diferente


Quiero mostrar una pagina nueva donde tiene un mapa y un personaje. Hay puntos de interes alrededor donde el usuario le puede picar para mover el personaje a esa posicion. Agrega un boton antes del primer ElevateButton en la clase _MyHomePageState. Este boton te lleva a la pagina nueva con el mapa. Pon el codigo del mapa en una clase nueva en su proprio archivo llamado Mapa.dart. En el mapa pon al personaje en el centro y detecta cuando el jugador le pica al mapa. Mueve al personaje a esa posicion y espera a que lo muevan a otra pocision.
*/

import 'package:flutter/material.dart';
// import 'PerfilPage.dart'; // Antes: Botón para perfil
// import 'Multiplyer.dart'; // Antes: Opción multijugador
// import 'Local.dart'; // Antes: Opción local
import 'Mapa.dart';
void main() 
{
  runApp(const MyApp());
}

class MyApp extends StatelessWidget 
{
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) 
  {
    return MaterialApp
    (
      title: 'Combate De Idiomas',
      theme: ThemeData
      (
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlueAccent),
      ),
      home: const MyHomePage(title: 'Combate De Idiomas Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget 
{
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> 
{
  // Antes: Contador y función de incremento para ejemplo de Flutter

  @override
  Widget build(BuildContext context) 
  {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MapaPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.greenAccent,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          child: const Text('Jugar'),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 28, 62, 89),
    );
  }
}



