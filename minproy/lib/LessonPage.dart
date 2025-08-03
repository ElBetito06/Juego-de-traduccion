
import 'dart:math';
import 'package:flutter/material.dart';

class LessonPage extends StatefulWidget 
{
  const LessonPage({super.key});

  @override
  State<LessonPage> createState() => _LessonPageState();
}
//   1   2   3
// +---+---+---+---+---+
// | s,d  |   |   |   |   |
// +---+---+---+---+---+

// s,d
// +---+---+---+---+---+
// | questions  | options  | answer | 
// +---+---+---+---+---+
// |  "" |  ["", "", ..] | ""  | 
// +---+---+---+---+---+
// En mi juego de traducciones, quiero poder armar una oracion simple en ingles que haga sentido usando palabras dentro de un diccionario. Ocupo encontrar la mejor manera para poder construir oraciones en ingles que tengan sentido con palabras que se encuentren dentro de un diccionario. Puedo usar una biblioteca o herramienta externa, pero quiero que las oraciones sean aleatorias y hagan sentido.

// En la clase de lessonpage, quiero remplazar la manera de responder las preguntas con una forma de opcion multiple, donde el jugador solo tenga que darle click a las optiones para formar una oracion, en el orden correcto de la oracion original. Deberia de tener las palabras correctas proporcionadas por la traduccion y algunas palabras aleatorea incorrectas. 

// En la clase de lessonpage, quiero remplazar como responde el jugador a las preguntas. En vez de escribir la oracion manualmente, le mostramos al jugador varias opciones de frases. Las opciones deberian tener todas las respuestas corectas y algunas incorectas para darle un reto al jugador. Ya tenemos el sistem de traduccion y de respuestas, 

// Crea una clase nueva en un archivo llamado SentenceEngine. Cuando se crea un objeto de esta clase, toma un diccionario de entrada. Este diccionario tiene strings como llaves que serian las palabras a traducir y el contenido son strings de la traduccion. El motor guarda este diccionario localmente para acceso despues. Este motor tiene un metodo publico que se llama "GetQuestionAndAnswer", en donde el motor va a construir una oracion con las palabras del diccionario, y otra oracion con las traducciones de cada palabra. Este metodo va a regresar el las dos oraciones en forma de tuple si se puede, sino como struct llamadas pregunta, respuesta. 


// Diccionario de palabras disponibles
final List<String> subjects = ['The cat', 'A dog', 'My friend', 'The teacher', 'A child'];
final List<String> verbs = ['eats', 'likes', 'sees', 'reads', 'writes', 'plays with'];
final List<String> objects = ['an apple', 'the house', 'a book', 'the ball', 'a table'];

/// Genera una oración simple en inglés usando palabras del diccionario
String generateRandomSentence() {
  final random = Random();
  final subject = subjects[random.nextInt(subjects.length)];
  final verb = verbs[random.nextInt(verbs.length)];
  final object = objects[random.nextInt(objects.length)];
  return '$subject $verb $object.';
}
//

class _LessonPageState extends State<LessonPage> {
  String _currentSentence = generateRandomSentence();
  String? _error;
  bool _showNext = false;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Aquí podrías usar un diccionario o API para obtener la traducción correcta
  String _getExpectedTranslation(String sentence) {
    // Ejemplo simple: solo para demo, deberías usar un sistema real de traducción
    // o un diccionario de oraciones generadas y sus traducciones
    if (sentence.startsWith('The cat')) return 'El gato ' + sentence.substring(7).replaceAll('eats', 'come').replaceAll('likes', 'le gusta').replaceAll('sees', 've').replaceAll('reads', 'lee').replaceAll('writes', 'escribe').replaceAll('plays with', 'juega con').replaceAll('an apple', 'una manzana').replaceAll('the house', 'la casa').replaceAll('a book', 'un libro').replaceAll('the ball', 'la pelota').replaceAll('a table', 'una mesa').replaceAll('.', '');
    if (sentence.startsWith('A dog')) return 'Un perro ' + sentence.substring(5).replaceAll('eats', 'come').replaceAll('likes', 'le gusta').replaceAll('sees', 've').replaceAll('reads', 'lee').replaceAll('writes', 'escribe').replaceAll('plays with', 'juega con').replaceAll('an apple', 'una manzana').replaceAll('the house', 'la casa').replaceAll('a book', 'un libro').replaceAll('the ball', 'la pelota').replaceAll('a table', 'una mesa').replaceAll('.', '');
    if (sentence.startsWith('My friend')) return 'Mi amigo ' + sentence.substring(9).replaceAll('eats', 'come').replaceAll('likes', 'le gusta').replaceAll('sees', 've').replaceAll('reads', 'lee').replaceAll('writes', 'escribe').replaceAll('plays with', 'juega con').replaceAll('an apple', 'una manzana').replaceAll('the house', 'la casa').replaceAll('a book', 'un libro').replaceAll('the ball', 'la pelota').replaceAll('a table', 'una mesa').replaceAll('.', '');
    if (sentence.startsWith('The teacher')) return 'El maestro ' + sentence.substring(11).replaceAll('eats', 'come').replaceAll('likes', 'le gusta').replaceAll('sees', 've').replaceAll('reads', 'lee').replaceAll('writes', 'escribe').replaceAll('plays with', 'juega con').replaceAll('an apple', 'una manzana').replaceAll('the house', 'la casa').replaceAll('a book', 'un libro').replaceAll('the ball', 'la pelota').replaceAll('a table', 'una mesa').replaceAll('.', '');
    if (sentence.startsWith('A child')) return 'Un niño ' + sentence.substring(7).replaceAll('eats', 'come').replaceAll('likes', 'le gusta').replaceAll('sees', 've').replaceAll('reads', 'lee').replaceAll('writes', 'escribe').replaceAll('plays with', 'juega con').replaceAll('an apple', 'una manzana').replaceAll('the house', 'la casa').replaceAll('a book', 'un libro').replaceAll('the ball', 'la pelota').replaceAll('a table', 'una mesa').replaceAll('.', '');
    return '';
  }

  void _checkAnswer() {
    final expected = _getExpectedTranslation(_currentSentence).toLowerCase().trim();
    final user = _controller.text.toLowerCase().trim();
    setState(() {
      if (user == expected && expected.isNotEmpty) {
        _error = null;
        _showNext = true;
      } else {
        _error = 'Incorrecto, intenta de nuevo o pasa a la siguiente.';
        _showNext = true;
      }
    });
  }

  void _nextSentence() {
    setState(() {
      _currentSentence = generateRandomSentence();
      _controller.clear();
      _error = null;
      _showNext = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lección de Inglés'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Traduce la siguiente oración al español:', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text(_currentSentence, style: const TextStyle(fontSize: 24, color: Colors.blueGrey)),
            const SizedBox(height: 24),
            TextField(
              enabled: !_showNext,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Tu traducción',
              ),
              controller: _controller,
              onSubmitted: (_) => !_showNext ? _checkAnswer() : null,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _showNext ? null : _checkAnswer,
              child: const Text('Comprobar'),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(_error!, style: const TextStyle(color: Colors.red)),
              ),
            if (_showNext && _error == null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text('¡Correcto!', style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.bold)),
              ),
            const SizedBox(height: 24),
            if (_showNext)
              ElevatedButton(
                onPressed: _nextSentence,
                child: const Text('Siguiente'),
              ),
            const SizedBox(height: 32),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Regresar al mapa'),
            ),
          ],
        ),
      ),
    );
  }
}
