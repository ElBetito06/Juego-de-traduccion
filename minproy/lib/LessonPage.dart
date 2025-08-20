

import 'dart:math';
import 'package:flutter/material.dart';
import 'SentenceEngine.dart';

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
  // Diccionario de ejemplo para el motor
  final Map<String, String> _dictionary = {
    'The': 'El',
    'cat': 'gato',
    'eats': 'come',
    'an': 'una',
    'apple': 'manzana',
    'A': 'Un',
    'dog': 'perro',
    'likes': 'le gusta',
    'the': 'la',
    'house': 'casa',
    'My': 'Mi',
    'friend': 'amigo',
    'sees': 've',
    'a': 'un',
    'book': 'libro',
    'teacher': 'maestro',
    'reads': 'lee',
    'writes': 'escribe',
    'plays': 'juega',
    'with': 'con',
    'ball': 'pelota',
    'table': 'mesa',
    'child': 'niño',
  };

  late SentenceEngine _engine;
  String _question = '';
  String _answer = '';
  List<String> _options = [];
  List<String> _selected = [];
  String? _error;
  bool _showNext = false;


  @override
  void initState() {
    super.initState();
    _engine = SentenceEngine(_dictionary);
    _generateQuestion();
  }

  void _generateQuestion() {
    final Map<String, String> result = _engine.GetQuestionAndAnswer(); // [[En, Es], [En, Es], [En, Es]]
    Iterable<String> iteradorResultados = result.keys;
    
    iteradorResultados.forEach((enIngles)
    {
      // Para cada llave (pregunta), muestrala arriba
      String enEspanol = result[enIngles] ?? "";
      // Para cada contenido de esa llave, muestra la burbuja
    });

    _selected.clear(); // checar esto
    _options = _question.split(' ');
    // Agregar palabras incorrectas para el reto
    final allWords = _dictionary.keys.toList();
    allWords.shuffle();
    while (_options.length < 6 && allWords.isNotEmpty) {
      final word = allWords.removeLast();
      if (!_options.contains(word)) _options.add(word);
    }
    _options.shuffle();
    _error = null;
    _showNext = false;
    setState(() {});
  }


  @override
  void dispose() {
    super.dispose();
  }

  // Aquí podrías usar un diccionario o API para obtener la traducción correcta



  void _checkAnswer() {
    final user = _selected.join(' ');
    setState(() {
      if (user == _question) {
        _error = null;
        _showNext = true;
      } else {
        _error = 'Incorrecto, intenta de nuevo o pasa a la siguiente.';
        _showNext = true;
      }
    });
  }


  void _nextSentence() {
    _generateQuestion();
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
            const Text('Arma la oración en inglés:', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text(_answer, style: const TextStyle(fontSize: 22, color: Colors.blueGrey)),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              children: _options.map((word) {
                final isSelected = _selected.contains(word);
                return ElevatedButton(
                  onPressed: _showNext || isSelected
                      ? null
                      : () {
                          setState(() {
                            _selected.add(word);
                          });
                        },
                  child: Text(word),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? Colors.grey[400] : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(_selected.join(' '), style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _showNext || _selected.length != _question.split(' ').length ? null : _checkAnswer,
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
                child: Text('¡Correcto!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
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
