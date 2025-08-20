class SentenceEngine {
  final Map<String, String> _dictionary;

  SentenceEngine(Map<String, String> dictionary) : _dictionary = Map.from(dictionary);

  /// Devuelve una tupla (pregunta, respuesta) o un struct con los campos pregunta y respuesta
  /// La pregunta es una oración formada con palabras del diccionario, la respuesta es la traducción palabra por palabra
  /// Ejemplo: {'cat': 'gato', 'eats': 'come', 'fish': 'pescado'}
  /// pregunta: 'cat eats fish', respuesta: 'gato come pescado'
  /// Si no hay suficientes palabras, regresa oraciones vacías
  /// 
  /// Return
  /// preguntas: "", "", ""
  /// respuestas: "", "", ""
  /// 
  Map<String, String> GetQuestionAndAnswer() {
    if (_dictionary.length < 3) 
    {
      return {'pregunta': '', 'respuesta': ''};
    }
    
    Map<String, String> Pregunta_Respuestas = {};

    // Selecciona 3 palabras aleatorias del diccionario
    List<String> keys = _dictionary.keys.toList();
    keys.shuffle();
    keys = keys.take(3).toList();

    List<String> answers = keys.toList();
    // Introducir la pregunta y respuesta en Pregunta_Respuestas
    answers.forEach((pregunta) { 
      // pregunta: "hola" String != String?
      if (_dictionary.containsKey(pregunta))
      {
        Pregunta_Respuestas[pregunta] = _dictionary[pregunta] ?? "ERROR: Not Found"; // Consigue el contenido del dictionario y asignalo a su equivalente en Pregunta_Respuestas
      }
    });

    // Regresar resultado.
    return Pregunta_Respuestas;

    // final keys = _dictionary.keys.toList();
    // keys.shuffle();
    // final selected = keys.take(3).toList();
    // final pregunta = selected.join(' ');
    // final respuesta = selected.map((k)  
    // { // (palabra) => _dictionary[palabra] ?? '';
    //   if (_dictionary[k] == null) { // _dictionary[k] ?? '';
    //     return '';
    //   }
    //   return _dictionary[k]!;
    // }).join(' '); // Estudiar esto 
    // // Devuelve como tupla si es posible, si no como struct
    // try {
    //   return (pregunta, respuesta); // Dart >=2.17 tuplas
    // } catch (_) {
    //   return {'pregunta': pregunta, 'respuesta': respuesta};
    // }
  }

  Map<String, String> get dictionary => _dictionary;
}
