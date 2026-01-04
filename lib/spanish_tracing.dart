import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

class SpanishTracingScreen extends StatelessWidget {
  const SpanishTracingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TracingHomePage();
  }
}

class CharacterData {
  final String char;
  final String pronunciation;
  final String meaning;
  final String example;

  CharacterData({
    required this.char,
    required this.pronunciation,
    required this.meaning,
    required this.example,
  });
}

class TracingHomePage extends StatefulWidget {
  const TracingHomePage({super.key});

  @override
  _TracingHomePageState createState() => _TracingHomePageState();
}

class _TracingHomePageState extends State<TracingHomePage>
    with TickerProviderStateMixin {
  String currentAlphabet = 'lowercase';
  String currentCategory = 'vowels';
  int currentCharacterIndex = 0;
  List<Offset> drawingPoints = [];
  bool isDrawing = false;

  // Animation controllers
  late AnimationController _logoController;
  late AnimationController _fanController;
  late List<Animation<double>> _letterAnimations;
  List<FlamencoFan> fans = [];
  final int fanCount = 15;
  final String _logoText = "ESPAÑOL TRAZADO";

  final Map<String, Map<String, List<CharacterData>>> characterData = {
    'lowercase': {
      'vowels': [
        CharacterData(
            char: 'a',
            pronunciation: 'ah',
            meaning: "vowel 'a'",
            example: 'agua (water)'),
        CharacterData(
            char: 'e',
            pronunciation: 'eh',
            meaning: "vowel 'e'",
            example: 'elefante (elephant)'),
        CharacterData(
            char: 'i',
            pronunciation: 'ee',
            meaning: "vowel 'i'",
            example: 'iglú (igloo)'),
        CharacterData(
            char: 'o',
            pronunciation: 'oh',
            meaning: "vowel 'o'",
            example: 'oso (bear)'),
        CharacterData(
            char: 'u',
            pronunciation: 'oo',
            meaning: "vowel 'u'",
            example: 'uva (grape)'),
      ],
      'special': [
        CharacterData(
            char: 'ñ',
            pronunciation: 'enye',
            meaning: "special 'ñ'",
            example: 'niño (boy)'),
        CharacterData(
            char: 'á',
            pronunciation: 'ah',
            meaning: "accented 'á'",
            example: 'mamá (mom)'),
        CharacterData(
            char: 'é',
            pronunciation: 'eh',
            meaning: "accented 'é'",
            example: 'café (coffee)'),
        CharacterData(
            char: 'í',
            pronunciation: 'ee',
            meaning: "accented 'í'",
            example: 'aquí (here)'),
        CharacterData(
            char: 'ó',
            pronunciation: 'oh',
            meaning: "accented 'ó'",
            example: 'adiós (goodbye)'),
        CharacterData(
            char: 'ú',
            pronunciation: 'oo',
            meaning: "accented 'ú'",
            example: 'tú (you)'),
      ],
      'b-g': [
        CharacterData(
            char: 'b',
            pronunciation: 'beh',
            meaning: "letter 'b'",
            example: 'bola (ball)'),
        CharacterData(
            char: 'c',
            pronunciation: 'seh',
            meaning: "letter 'c'",
            example: 'casa (house)'),
        CharacterData(
            char: 'd',
            pronunciation: 'deh',
            meaning: "letter 'd'",
            example: 'dado (dice)'),
        CharacterData(
            char: 'f',
            pronunciation: 'efeh',
            meaning: "letter 'f'",
            example: 'flor (flower)'),
        CharacterData(
            char: 'g',
            pronunciation: 'heh',
            meaning: "letter 'g'",
            example: 'gato (cat)'),
      ],
      'h-m': [
        CharacterData(
            char: 'h',
            pronunciation: 'acheh',
            meaning: "letter 'h'",
            example: 'hijo (son)'),
        CharacterData(
            char: 'j',
            pronunciation: 'hota',
            meaning: "letter 'j'",
            example: 'joya (jewel)'),
        CharacterData(
            char: 'k',
            pronunciation: 'kah',
            meaning: "letter 'k'",
            example: 'kilo (kilo)'),
        CharacterData(
            char: 'l',
            pronunciation: 'eleh',
            meaning: "letter 'l'",
            example: 'luna (moon)'),
        CharacterData(
            char: 'm',
            pronunciation: 'emeh',
            meaning: "letter 'm'",
            example: 'mano (hand)'),
      ],
      'n-s': [
        CharacterData(
            char: 'n',
            pronunciation: 'eneh',
            meaning: "letter 'n'",
            example: 'nube (cloud)'),
        CharacterData(
            char: 'p',
            pronunciation: 'peh',
            meaning: "letter 'p'",
            example: 'pato (duck)'),
        CharacterData(
            char: 'q',
            pronunciation: 'koo',
            meaning: "letter 'q'",
            example: 'queso (cheese)'),
        CharacterData(
            char: 'r',
            pronunciation: 'ereh',
            meaning: "letter 'r'",
            example: 'rosa (rose)'),
        CharacterData(
            char: 's',
            pronunciation: 'eseh',
            meaning: "letter 's'",
            example: 'sol (sun)'),
      ],
      't-z': [
        CharacterData(
            char: 't',
            pronunciation: 'teh',
            meaning: "letter 't'",
            example: 'toro (bull)'),
        CharacterData(
            char: 'v',
            pronunciation: 'veh',
            meaning: "letter 'v'",
            example: 'vaca (cow)'),
        CharacterData(
            char: 'w',
            pronunciation: 'dobleh veh',
            meaning: "letter 'w'",
            example: 'web (web)'),
        CharacterData(
            char: 'x',
            pronunciation: 'ekis',
            meaning: "letter 'x'",
            example: 'xilófono (xylophone)'),
        CharacterData(
            char: 'y',
            pronunciation: 'yeh',
            meaning: "letter 'y'",
            example: 'yo (I)'),
        CharacterData(
            char: 'z',
            pronunciation: 'zeta',
            meaning: "letter 'z'",
            example: 'zapato (shoe)'),
      ],
    },
    'uppercase': {
      'vowels': [
        CharacterData(
            char: 'A',
            pronunciation: 'ah',
            meaning: "uppercase 'A'",
            example: 'América'),
        CharacterData(
            char: 'E',
            pronunciation: 'eh',
            meaning: "uppercase 'E'",
            example: 'España'),
        CharacterData(
            char: 'I',
            pronunciation: 'ee',
            meaning: "uppercase 'I'",
            example: 'Italia'),
        CharacterData(
            char: 'O',
            pronunciation: 'oh',
            meaning: "uppercase 'O'",
            example: 'Otoño'),
        CharacterData(
            char: 'U',
            pronunciation: 'oo',
            meaning: "uppercase 'U'",
            example: 'Uruguay'),
      ],
      'special': [
        CharacterData(
            char: 'Ñ',
            pronunciation: 'enye',
            meaning: "uppercase 'Ñ'",
            example: 'Ñandú (rhea)'),
        CharacterData(
            char: 'Á',
            pronunciation: 'ah',
            meaning: "uppercase 'Á'",
            example: 'Ángel'),
        CharacterData(
            char: 'É',
            pronunciation: 'eh',
            meaning: "uppercase 'É'",
            example: 'Éxito'),
        CharacterData(
            char: 'Í',
            pronunciation: 'ee',
            meaning: "uppercase 'Í'",
            example: 'Índice'),
        CharacterData(
            char: 'Ó',
            pronunciation: 'oh',
            meaning: "uppercase 'Ó'",
            example: 'Óscar'),
        CharacterData(
            char: 'Ú',
            pronunciation: 'oo',
            meaning: "uppercase 'Ú'",
            example: 'Último'),
      ],
      'b-g': [
        CharacterData(
            char: 'B',
            pronunciation: 'beh',
            meaning: "uppercase 'B'",
            example: 'Barcelona'),
        CharacterData(
            char: 'C',
            pronunciation: 'seh',
            meaning: "uppercase 'C'",
            example: 'Colombia'),
        CharacterData(
            char: 'D',
            pronunciation: 'deh',
            meaning: "uppercase 'D'",
            example: 'Diego'),
        CharacterData(
            char: 'F',
            pronunciation: 'efeh',
            meaning: "uppercase 'F'",
            example: 'Francia'),
        CharacterData(
            char: 'G',
            pronunciation: 'heh',
            meaning: "uppercase 'G'",
            example: 'Guatemala'),
      ],
      'h-m': [
        CharacterData(
            char: 'H',
            pronunciation: 'acheh',
            meaning: "uppercase 'H'",
            example: 'Honduras'),
        CharacterData(
            char: 'J',
            pronunciation: 'hota',
            meaning: "uppercase 'J'",
            example: 'José'),
        CharacterData(
            char: 'K',
            pronunciation: 'kah',
            meaning: "uppercase 'K'",
            example: 'Kenia'),
        CharacterData(
            char: 'L',
            pronunciation: 'eleh',
            meaning: "uppercase 'L'",
            example: 'Lima'),
        CharacterData(
            char: 'M',
            pronunciation: 'emeh',
            meaning: "uppercase 'M'",
            example: 'Madrid'),
      ],
      'n-s': [
        CharacterData(
            char: 'N',
            pronunciation: 'eneh',
            meaning: "uppercase 'N'",
            example: 'Nicaragua'),
        CharacterData(
            char: 'P',
            pronunciation: 'peh',
            meaning: "uppercase 'P'",
            example: 'Perú'),
        CharacterData(
            char: 'Q',
            pronunciation: 'koo',
            meaning: "uppercase 'Q'",
            example: 'Quito'),
        CharacterData(
            char: 'R',
            pronunciation: 'ereh',
            meaning: "uppercase 'R'",
            example: 'Roma'),
        CharacterData(
            char: 'S',
            pronunciation: 'eseh',
            meaning: "uppercase 'S'",
            example: 'Sevilla'),
      ],
      't-z': [
        CharacterData(
            char: 'T',
            pronunciation: 'teh',
            meaning: "uppercase 'T'",
            example: 'Toledo'),
        CharacterData(
            char: 'V',
            pronunciation: 'veh',
            meaning: "uppercase 'V'",
            example: 'Venezuela'),
        CharacterData(
            char: 'W',
            pronunciation: 'dobleh veh',
            meaning: "uppercase 'W'",
            example: 'Washington'),
        CharacterData(
            char: 'X',
            pronunciation: 'ekis',
            meaning: "uppercase 'X'",
            example: 'Xavier'),
        CharacterData(
            char: 'Y',
            pronunciation: 'yeh',
            meaning: "uppercase 'Y'",
            example: 'Yucatán'),
        CharacterData(
            char: 'Z',
            pronunciation: 'zeta',
            meaning: "uppercase 'Z'",
            example: 'Zaragoza'),
      ],
    },
    'words': {
      'vowels': [
        CharacterData(
            char: 'sol',
            pronunciation: 'sohl',
            meaning: "sun",
            example: 'El sol brilla'),
        CharacterData(
            char: 'mar',
            pronunciation: 'mahr',
            meaning: "sea",
            example: 'El mar es azul'),
        CharacterData(
            char: 'paz',
            pronunciation: 'pahs',
            meaning: "peace",
            example: 'Amor y paz'),
        CharacterData(
            char: 'luz',
            pronunciation: 'loos',
            meaning: "light",
            example: 'La luz del sol'),
        CharacterData(
            char: 'flor',
            pronunciation: 'flohr',
            meaning: "flower",
            example: 'Una flor bonita'),
      ],
      'special': [
        CharacterData(
            char: 'amor',
            pronunciation: 'ah-mohr',
            meaning: "love",
            example: 'Te amo'),
        CharacterData(
            char: 'vida',
            pronunciation: 'vee-dah',
            meaning: "life",
            example: 'La vida es bella'),
        CharacterData(
            char: 'casa',
            pronunciation: 'kah-sah',
            meaning: "house",
            example: 'Mi casa'),
        CharacterData(
            char: 'gato',
            pronunciation: 'gah-toh',
            meaning: "cat",
            example: 'Un gato negro'),
        CharacterData(
            char: 'perro',
            pronunciation: 'peh-roh',
            meaning: "dog",
            example: 'Mi perro'),
      ],
      'b-g': [
        CharacterData(
            char: 'luna',
            pronunciation: 'loo-nah',
            meaning: "moon",
            example: 'Luna llena'),
        CharacterData(
            char: 'niño',
            pronunciation: 'nee-nyoh',
            meaning: "boy",
            example: 'El niño juega'),
        CharacterData(
            char: 'niña',
            pronunciation: 'nee-nyah',
            meaning: "girl",
            example: 'La niña canta'),
        CharacterData(
            char: 'agua',
            pronunciation: 'ah-gwah',
            meaning: "water",
            example: 'Agua fresca'),
        CharacterData(
            char: 'pan',
            pronunciation: 'pahn',
            meaning: "bread",
            example: 'Pan caliente'),
      ],
      'h-m': [
        CharacterData(
            char: 'libro',
            pronunciation: 'lee-broh',
            meaning: "book",
            example: 'Un libro nuevo'),
        CharacterData(
            char: 'mesa',
            pronunciation: 'meh-sah',
            meaning: "table",
            example: 'La mesa grande'),
        CharacterData(
            char: 'silla',
            pronunciation: 'see-yah',
            meaning: "chair",
            example: 'Una silla cómoda'),
        CharacterData(
            char: 'árbol',
            pronunciation: 'ahr-bohl',
            meaning: "tree",
            example: 'Árbol verde'),
        CharacterData(
            char: 'campo',
            pronunciation: 'kahm-poh',
            meaning: "field",
            example: 'El campo verde'),
      ],
      'n-s': [
        CharacterData(
            char: 'cielo',
            pronunciation: 'syeh-loh',
            meaning: "sky",
            example: 'Cielo azul'),
        CharacterData(
            char: 'tierra',
            pronunciation: 'tyeh-rah',
            meaning: "earth",
            example: 'Tierra fértil'),
        CharacterData(
            char: 'fuego',
            pronunciation: 'fweh-goh',
            meaning: "fire",
            example: 'Fuego caliente'),
        CharacterData(
            char: 'viento',
            pronunciation: 'vyen-toh',
            meaning: "wind",
            example: 'Viento fuerte'),
        CharacterData(
            char: 'nieve',
            pronunciation: 'nyeh-veh',
            meaning: "snow",
            example: 'Nieve blanca'),
      ],
      't-z': [
        CharacterData(
            char: 'tiempo',
            pronunciation: 'tyem-poh',
            meaning: "time",
            example: 'El tiempo vuela'),
        CharacterData(
            char: 'corazón',
            pronunciation: 'koh-rah-sohn',
            meaning: "heart",
            example: 'Mi corazón'),
        CharacterData(
            char: 'familia',
            pronunciation: 'fah-mee-lyah',
            meaning: "family",
            example: 'Mi familia'),
        CharacterData(
            char: 'amigo',
            pronunciation: 'ah-mee-goh',
            meaning: "friend",
            example: 'Mi amigo'),
        CharacterData(
            char: 'alegría',
            pronunciation: 'ah-leh-gree-ah',
            meaning: "joy",
            example: 'Mucha alegría'),
      ],
    },
  };

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fanController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    // Initialize Flamenco fans
    for (int i = 0; i < fanCount; i++) {
      fans.add(FlamencoFan());
    }

    _fanController.addListener(() {
      setState(() {
        for (var fan in fans) {
          fan.update();
        }
      });
    });

    // Initialize letter animations
    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
    _fanController.repeat();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _fanController.dispose();
    super.dispose();
  }

  Map<String, String> get categoryLabels {
    if (currentAlphabet == 'words') {
      return {
        'vowels': 'Básicas (Basic)',
        'special': 'Animales (Animals)',
        'b-g': 'Casa (Home)',
        'h-m': 'Naturaleza (Nature)',
        'n-s': 'Elementos (Elements)',
        't-z': 'Emociones (Emotions)',
      };
    } else {
      return {
        'vowels': 'Vocales (A, E, I, O, U)',
        'special': 'Especiales (Ñ, Á, É, Í, Ó, Ú)',
        'b-g': 'B-G',
        'h-m': 'H-M',
        'n-s': 'N-S',
        't-z': 'T-Z',
      };
    }
  }

  CharacterData get currentCharacter {
    final characters = characterData[currentAlphabet]![currentCategory]!;
    if (currentCharacterIndex >= characters.length) {
      currentCharacterIndex = 0;
    }
    return characters[currentCharacterIndex];
  }

  List<CharacterData> get currentCharacters {
    return characterData[currentAlphabet]![currentCategory]!;
  }

  void setAlphabet(String alphabet) {
    setState(() {
      currentAlphabet = alphabet;
      currentCharacterIndex = 0;
      clearCanvas();
    });
  }

  void setCategory(String category) {
    setState(() {
      currentCategory = category;
      currentCharacterIndex = 0;
      clearCanvas();
    });
  }

  void setCharacter(int index) {
    setState(() {
      currentCharacterIndex = index;
      clearCanvas();
    });
  }

  void clearCanvas() {
    setState(() {
      drawingPoints.clear();
    });
  }

  Widget _buildAnimatedLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_logoText.length, (index) {
        String letter = _logoText[index];
        return AnimatedBuilder(
          animation: _logoController,
          builder: (context, child) {
            return Stack(
              children: [
                CustomText(
                  letter,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 2
                      ..color = Colors.black,
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, _letterAnimations[index].value),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFC107),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }

  void showWritingTips() {
    final character = currentCharacter;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 600,
              maxHeight: MediaQuery.of(context).size.height * 0.8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      'Información: ${character.char}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFC107),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close),
                      color: Color(0xFFFFC107),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFFFC107), width: 2),
                  ),
                  child: Column(
                    children: [
                      CustomText(
                        character.char,
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFC107),
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        character.pronunciation,
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomText(
                        character.meaning,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3), width: 1),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.book,
                                      color: Color(0xFFFFC107), size: 20),
                                  SizedBox(width: 8),
                                  CustomText(
                                    'Ejemplo:',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFC107),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              CustomText(
                                character.example,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomText(
                          'Consejos de Escritura:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFC107),
                          ),
                        ),
                        SizedBox(height: 15),
                        _buildTip('Practica el trazo lentamente al principio'),
                        _buildTip('Mantén trazos suaves y consistentes'),
                        _buildTip('Repite varias veces para mejorar'),
                        _buildTip('Presta atención a la forma correcta'),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFFC107),
                    foregroundColor: Color(0xFF1B5E20),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                    elevation: 5,
                  ),
                  child: CustomText('CERRAR',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, letterSpacing: 1)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTip(String tip) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, color: Color(0xFFFFC107), size: 20),
          SizedBox(width: 8),
          Expanded(
            child: CustomText(tip,
                style: TextStyle(fontSize: 14, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient - Green theme matching SpanishScreen
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                  Color(0xFF388E3C),
                  Color(0xFF66BB6A),
                ],
              ),
            ),
          ),
          // Flamenco fan animation layer
          Positioned.fill(
            child: CustomPaint(
              painter: FanPainter(fans),
            ),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Header with animated logo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      _buildAnimatedLogo(),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Color(0xFFFFC107).withOpacity(0.5),
                              width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomText(
                          'Practica Letras y Palabras en Español',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFFFFC107),
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                color: Colors.black54,
                                offset: Offset(1, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Main content in scrollable container
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Color(0xFFFFC107).withOpacity(0.5),
                            width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 0,
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _buildControls(),
                          SizedBox(height: 30),
                          _buildMainContent(),
                          SizedBox(height: 30),
                          _buildCharacterGrid(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Floating back button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFFFFC107), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child:
                    Icon(Icons.arrow_back, color: Color(0xFFFFC107), size: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        _buildAlphabetButton('Minúsculas', 'lowercase'),
        _buildAlphabetButton('Mayúsculas', 'uppercase'),
        _buildAlphabetButton('Palabras', 'words'),
        _buildCategoryDropdown(),
        _buildActionButton('Borrar', clearCanvas, Icons.clear),
        _buildActionButton('Info', showWritingTips, Icons.help_outline),
      ],
    );
  }

  Widget _buildAlphabetButton(String label, String value) {
    final isActive = currentAlphabet == value;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: isActive
            ? LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)])
            : null,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Color(0xFF2E7D32).withOpacity(0.5),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: ElevatedButton(
        onPressed: () => setAlphabet(value),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isActive ? Colors.transparent : Colors.white.withOpacity(0.2),
          foregroundColor: isActive ? Color(0xFFFFC107) : Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: CustomText(
          label.toUpperCase(),
          style: TextStyle(
              fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Color(0xFFFFC107), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButton<String>(
        value: currentCategory,
        onChanged: (value) => setCategory(value!),
        underline: SizedBox(),
        dropdownColor: Color(0xFF2E7D32),
        style: TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.w600),
        items: categoryLabels.entries.map((entry) {
          return DropdownMenuItem<String>(
            value: entry.key,
            child: CustomText(entry.value),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionButton(
      String label, VoidCallback onPressed, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
          colors: [Color(0xFFFFC107), Color(0xFFFFD54F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFFFC107).withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: CustomText(
          label.toUpperCase(),
          style: TextStyle(
              fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 12),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF1B5E20),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 768) {
          return Row(
            children: [
              Expanded(child: _buildCharacterDisplay()),
              SizedBox(width: 30),
              Expanded(child: _buildCanvas()),
            ],
          );
        } else {
          return Column(
            children: [
              _buildCharacterDisplay(),
              SizedBox(height: 30),
              _buildCanvas(),
            ],
          );
        }
      },
    );
  }

  Widget _buildCharacterDisplay() {
    final character = currentCharacter;
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFFFFC107), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          CustomText(
            character.char,
            style: TextStyle(
              fontSize: 100,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFC107),
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: Offset(2, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          CustomText(
            character.pronunciation,
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          CustomText(
            character.meaning,
            style: TextStyle(fontSize: 16, color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: Color(0xFFFFC107).withOpacity(0.5), width: 2),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit, color: Color(0xFFFFC107), size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: CustomText(
                        character.example,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFFFFC107),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                CustomText(
                  '¡Traza en el lienzo para practicar!',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCanvas() {
    return Container(
      height: 350,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFFFFC107), width: 3),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFFFC107).withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          children: [
            // Grid pattern background
            CustomPaint(
              painter: GridPainter(),
              size: Size.infinite,
            ),
            // Background character (overlay)
            Center(
              child: CustomText(
                currentCharacter.char,
                style: TextStyle(
                  fontSize: 180,
                  color: Color(0xFFFFC107).withOpacity(0.1),
                ),
              ),
            ),
            // Drawing canvas
            GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              child: CustomPaint(
                painter: DrawingPainter(drawingPoints),
                size: Size.infinite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCharacterGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'Selecciona Carácter:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFC107),
          ),
        ),
        SizedBox(height: 15),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 768 ? 8 : 5,
            childAspectRatio: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: currentCharacters.length,
          itemBuilder: (context, index) {
            final character = currentCharacters[index];
            final isActive = index == currentCharacterIndex;

            return GestureDetector(
              onTap: () => setCharacter(index),
              child: Container(
                decoration: BoxDecoration(
                  gradient: isActive
                      ? LinearGradient(
                          colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)])
                      : null,
                  color: isActive ? null : Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isActive
                        ? Color(0xFFFFC107)
                        : Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: Color(0xFF2E7D32).withOpacity(0.5),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 5,
                            offset: Offset(0, 2),
                          ),
                        ],
                ),
                child: Center(
                  child: CustomText(
                    character.char,
                    style: TextStyle(
                      fontSize: 24,
                      color: isActive ? Color(0xFFFFC107) : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      isDrawing = true;
      drawingPoints.add(details.localPosition);
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (isDrawing) {
      setState(() {
        drawingPoints.add(details.localPosition);
      });
    }
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      isDrawing = false;
      drawingPoints.add(Offset.infinite);
    });
  }
}

// Flamenco Fan class for animation
class FlamencoFan {
  double x;
  double y;
  double vy;
  double rotation;
  double rotationSpeed;
  double openAmount;
  double size;
  Color color;
  double opacity;

  FlamencoFan()
      : x = math.Random().nextDouble() * 400,
        y = math.Random().nextDouble() * 800,
        vy = -(math.Random().nextDouble() * 0.6 + 0.2),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = math.Random().nextDouble() * 0.03 + 0.01,
        openAmount = math.Random().nextDouble() * math.pi / 3 + math.pi / 6,
        size = math.Random().nextDouble() * 25 + 35,
        opacity = math.Random().nextDouble() * 0.4 + 0.3,
        color = _getRandomFanColor();

  static Color _getRandomFanColor() {
    List<Color> colors = [
      Color(0xFFC62828),
      Color(0xFFD32F2F),
      Color(0xFFF44336),
      Color(0xFFFFC107),
      Color(0xFF000000),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    rotation += rotationSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.6 + 0.2);
    }
  }
}

// Custom painter for Flamenco fans
class FanPainter extends CustomPainter {
  final List<FlamencoFan> fans;

  FanPainter(this.fans);

  @override
  void paint(Canvas canvas, Size size) {
    for (var fan in fans) {
      _drawFan(canvas, fan);
    }
  }

  void _drawFan(Canvas canvas, FlamencoFan fan) {
    canvas.save();
    canvas.translate(fan.x, fan.y);
    canvas.rotate(fan.rotation);

    Paint ribPaint = Paint()
      ..color = Colors.black.withOpacity(fan.opacity * 0.6)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    int ribCount = 12;
    double angleStep = fan.openAmount / ribCount;
    double startAngle = -fan.openAmount / 2;

    for (int i = 0; i <= ribCount; i++) {
      double angle = startAngle + angleStep * i;
      double endX = math.cos(angle) * fan.size;
      double endY = math.sin(angle) * fan.size;
      canvas.drawLine(Offset.zero, Offset(endX, endY), ribPaint);
    }

    Paint fabricPaint = Paint()
      ..color = fan.color.withOpacity(fan.opacity)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < ribCount; i++) {
      double angle1 = startAngle + angleStep * i;
      double angle2 = startAngle + angleStep * (i + 1);

      Path sectionPath = Path();
      sectionPath.moveTo(0, 0);
      sectionPath.lineTo(
          math.cos(angle1) * fan.size, math.sin(angle1) * fan.size);

      for (double t = 0; t <= 1; t += 0.1) {
        double angle = angle1 + (angle2 - angle1) * t;
        sectionPath.lineTo(
            math.cos(angle) * fan.size, math.sin(angle) * fan.size);
      }

      sectionPath.close();

      if (i % 2 == 0) {
        canvas.drawPath(sectionPath, fabricPaint);
      }
    }

    Paint lacePaint = Paint()
      ..color = Color(0xFFFFC107).withOpacity(fan.opacity * 0.7)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    double laceRadius = fan.size * 0.7;
    Path lacePath = Path();
    for (int i = 0; i <= ribCount * 2; i++) {
      double angle = startAngle + (fan.openAmount / (ribCount * 2)) * i;
      double x = math.cos(angle) * laceRadius;
      double y = math.sin(angle) * laceRadius;
      if (i == 0) {
        lacePath.moveTo(x, y);
      } else {
        lacePath.lineTo(x, y);
      }
    }
    canvas.drawPath(lacePath, lacePaint);

    Paint handlePaint = Paint()
      ..color = Colors.black.withOpacity(fan.opacity * 0.8)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset.zero,
      Offset(0, fan.size * 0.3),
      handlePaint,
    );

    Paint glowPaint = Paint()
      ..color = fan.color.withOpacity(fan.opacity * 0.2)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, fan.size * 0.4);

    Path glowPath = Path();
    glowPath.moveTo(0, 0);
    for (double t = 0; t <= 1; t += 0.05) {
      double angle = startAngle + fan.openAmount * t;
      glowPath.lineTo(math.cos(angle) * fan.size, math.sin(angle) * fan.size);
    }
    glowPath.close();
    canvas.drawPath(glowPath, glowPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Grid painter for canvas background
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFF66BB6A).withOpacity(0.1)
      ..strokeWidth = 1;

    // Draw vertical lines
    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    // Draw horizontal lines
    for (double i = 0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    // Draw center lines with different color
    Paint centerPaint = Paint()
      ..color = Color(0xFF1B5E20).withOpacity(0.3)
      ..strokeWidth = 2;

    // Vertical center line
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      centerPaint,
    );

    // Horizontal center line
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class DrawingPainter extends CustomPainter {
  final List<Offset> points;

  DrawingPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFF1B5E20)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 6.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != Offset.infinite && points[i + 1] != Offset.infinite) {
        canvas.drawLine(points[i], points[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
