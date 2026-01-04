import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

void main() {
  runApp(FrenchTracingApp());
}

class FrenchTracingApp extends StatelessWidget {
  const FrenchTracingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'French Letter Tracing',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TracingHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CharacterData {
  final String char;
  final String pronunciation;
  final String meaning;
  final int strokes;

  CharacterData({
    required this.char,
    required this.pronunciation,
    required this.meaning,
    required this.strokes,
  });
}

class TracingHomePage extends StatefulWidget {
  const TracingHomePage({super.key});

  @override
  _TracingHomePageState createState() => _TracingHomePageState();
}

class _TracingHomePageState extends State<TracingHomePage>
    with TickerProviderStateMixin {
  String currentCategory = 'vowels';
  int currentCharacterIndex = 0;
  List<Offset> drawingPoints = [];
  bool isDrawing = false;

  // Animation controllers
  late AnimationController _logoController;
  late AnimationController _eiffelController;
  late List<Animation<double>> _letterAnimations;
  List<EiffelTower> eiffelTowers = [];
  final int towerCount = 15;
  final String _logoText = "LINGUA LEARN";

  final Map<String, List<CharacterData>> characterData = {
    'vowels': [
      CharacterData(
          char: 'A', pronunciation: 'ah', meaning: "Letter A", strokes: 3),
      CharacterData(
          char: 'E', pronunciation: 'uh', meaning: "Letter E", strokes: 4),
      CharacterData(
          char: 'I', pronunciation: 'ee', meaning: "Letter I", strokes: 3),
      CharacterData(
          char: 'O', pronunciation: 'oh', meaning: "Letter O", strokes: 1),
      CharacterData(
          char: 'U', pronunciation: 'oo', meaning: "Letter U", strokes: 1),
      CharacterData(
          char: 'Y', pronunciation: 'ee-grek', meaning: "Letter Y", strokes: 2),
    ],
    'consonants': [
      CharacterData(
          char: 'B', pronunciation: 'bay', meaning: "Letter B", strokes: 2),
      CharacterData(
          char: 'C', pronunciation: 'say', meaning: "Letter C", strokes: 1),
      CharacterData(
          char: 'D', pronunciation: 'day', meaning: "Letter D", strokes: 2),
      CharacterData(
          char: 'F', pronunciation: 'eff', meaning: "Letter F", strokes: 3),
      CharacterData(
          char: 'G', pronunciation: 'zhay', meaning: "Letter G", strokes: 2),
      CharacterData(
          char: 'H', pronunciation: 'ahsh', meaning: "Letter H", strokes: 3),
    ],
    'accents': [
      CharacterData(
          char: 'À',
          pronunciation: 'ah',
          meaning: "A with grave accent",
          strokes: 4),
      CharacterData(
          char: 'É',
          pronunciation: 'ay',
          meaning: "E with acute accent",
          strokes: 5),
      CharacterData(
          char: 'È',
          pronunciation: 'eh',
          meaning: "E with grave accent",
          strokes: 5),
      CharacterData(
          char: 'Ê',
          pronunciation: 'eh',
          meaning: "E with circumflex",
          strokes: 5),
      CharacterData(
          char: 'Ç',
          pronunciation: 'say',
          meaning: "C with cedilla",
          strokes: 2),
      CharacterData(
          char: 'Ô',
          pronunciation: 'oh',
          meaning: "O with circumflex",
          strokes: 2),
    ],
    'special': [
      CharacterData(
          char: 'Œ', pronunciation: 'uh', meaning: "OE ligature", strokes: 2),
      CharacterData(
          char: 'Æ', pronunciation: 'ay', meaning: "AE ligature", strokes: 4),
      CharacterData(
          char: 'Ù',
          pronunciation: 'oo',
          meaning: "U with grave accent",
          strokes: 2),
      CharacterData(
          char: 'Ï',
          pronunciation: 'ee',
          meaning: "I with dieresis",
          strokes: 5),
      CharacterData(
          char: 'Ë',
          pronunciation: 'uh',
          meaning: "E with dieresis",
          strokes: 6),
      CharacterData(
          char: 'Â',
          pronunciation: 'ah',
          meaning: "A with circumflex",
          strokes: 4),
    ],
    'numbers': [
      CharacterData(char: '1', pronunciation: 'un', meaning: "One", strokes: 1),
      CharacterData(
          char: '2', pronunciation: 'deux', meaning: "Two", strokes: 1),
      CharacterData(
          char: '3', pronunciation: 'trois', meaning: "Three", strokes: 1),
      CharacterData(
          char: '4', pronunciation: 'quatre', meaning: "Four", strokes: 2),
      CharacterData(
          char: '5', pronunciation: 'cinq', meaning: "Five", strokes: 2),
      CharacterData(
          char: '6', pronunciation: 'six', meaning: "Six", strokes: 1),
      CharacterData(
          char: '7', pronunciation: 'sept', meaning: "Seven", strokes: 2),
      CharacterData(
          char: '8', pronunciation: 'huit', meaning: "Eight", strokes: 1),
      CharacterData(
          char: '9', pronunciation: 'neuf', meaning: "Nine", strokes: 1),
      CharacterData(
          char: '0', pronunciation: 'zéro', meaning: "Zero", strokes: 1),
    ],
  };

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _eiffelController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    // Initialize Eiffel Towers
    for (int i = 0; i < towerCount; i++) {
      eiffelTowers.add(EiffelTower());
    }

    _eiffelController.addListener(() {
      setState(() {
        for (var tower in eiffelTowers) {
          tower.update();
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
    _eiffelController.repeat();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _eiffelController.dispose();
    super.dispose();
  }

  Map<String, String> get categoryLabels {
    return {
      'vowels': 'Voyelles (Vowels)',
      'consonants': 'Consonnes (Consonants)',
      'accents': 'Lettres Accentuées (Accented)',
      'special': 'Caractères Spéciaux (Special)',
      'numbers': 'Chiffres (Numbers)',
    };
  }

  CharacterData get currentCharacter {
    final characters = characterData[currentCategory]!;
    if (currentCharacterIndex >= characters.length) {
      currentCharacterIndex = 0;
    }
    return characters[currentCharacterIndex];
  }

  List<CharacterData> get currentCharacters {
    return characterData[currentCategory]!;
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
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 3
                      ..color = Colors.black,
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, _letterAnimations[index].value),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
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

  void showStrokeOrder() {
    final character = currentCharacter;
    final instructions =
        TracingInstructionsData.getInstructions(character.char);

    if (instructions == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              CustomText('Instructions non disponibles pour ${character.char}'),
          duration: Duration(seconds: 2),
          backgroundColor: Color(0xFF0055A4),
        ),
      );
      return;
    }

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
                colors: [Color(0xFF001F54), Color(0xFF0055A4)],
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
                      'Ordre des Traits: ${character.char}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close),
                      color: Colors.white,
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.5), width: 2),
                  ),
                  child: Column(
                    children: [
                      CustomText(
                        character.char,
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        '${character.pronunciation} - ${character.meaning}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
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
                        CustomText(
                          'Instructions de Traçage:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...instructions.strokes.asMap().entries.map((entry) {
                          int index = entry.key;
                          StrokeInstruction stroke = entry.value;
                          return Container(
                            margin: EdgeInsets.only(bottom: 15),
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF002395),
                                            Color(0xFF0055A4)
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Center(
                                        child: CustomText(
                                          '${index + 1}',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: CustomText(
                                        stroke.description,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Padding(
                                  padding: EdgeInsets.only(left: 42),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                          'Direction: ${stroke.direction}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.white
                                                  .withOpacity(0.8))),
                                      SizedBox(height: 4),
                                      CustomText('Début: ${stroke.startPoint}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.white
                                                  .withOpacity(0.8))),
                                      SizedBox(height: 4),
                                      CustomText('Fin: ${stroke.endPoint}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.white
                                                  .withOpacity(0.8))),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        SizedBox(height: 20),
                        CustomText(
                          'Conseils d\'Écriture:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...instructions.tips.map((tip) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 8),
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Color(0xFF2B7FDB).withOpacity(0.3),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.lightbulb_outline,
                                    color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: CustomText(tip,
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.white)),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF002395), Color(0xFF0055A4)],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding:
                          EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25)),
                      elevation: 0,
                    ),
                    child: CustomText('FERMER',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, letterSpacing: 1)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient matching FrenchScreen
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF001F54),
                  Color(0xFF0055A4),
                  Color(0xFF2B7FDB),
                  Color(0xFF5B9BD5),
                ],
              ),
            ),
          ),
          // Eiffel Tower animation layer
          Positioned.fill(
            child: CustomPaint(
              painter: EiffelTowerPainter(eiffelTowers),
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
                          color: Color(0xFF002395),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomText(
                          'Pratiquez les Lettres Françaises',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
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
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.5), width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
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
                  border: Border.all(color: Colors.white.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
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
        _buildCategoryDropdown(),
        _buildActionButton('Effacer', clearCanvas, Icons.clear),
        _buildActionButton(
            'Ordre des Traits', showStrokeOrder, Icons.help_outline),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
      ),
      child: DropdownButton<String>(
        value: currentCategory,
        onChanged: (value) => setCategory(value!),
        underline: SizedBox(),
        dropdownColor: Color(0xFF0055A4),
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        icon: Icon(Icons.arrow_drop_down, color: Colors.white),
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
          colors: [Color(0xFF002395), Color(0xFF0055A4)],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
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
          foregroundColor: Colors.white,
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
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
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
              color: Colors.white,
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
            style:
                TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.9)),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFF0055A4).withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
              border:
                  Border.all(color: Colors.white.withOpacity(0.3), width: 2),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    CustomText(
                      'Nombre de Traits: ${character.strokes}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                CustomText(
                  'Tracez le caractère sur le canevas pour pratiquer!',
                  style: TextStyle(
                      fontSize: 12, color: Colors.white.withOpacity(0.9)),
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
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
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
                  color: Color(0xFF0055A4).withOpacity(0.1),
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
          'Sélectionnez un Caractère:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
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
                          colors: [Color(0xFF002395), Color(0xFF0055A4)])
                      : null,
                  color: isActive ? null : Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color:
                        isActive ? Colors.white : Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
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
                      color: Colors.white,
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

// Eiffel Tower class for animation (matching FrenchScreen)
class EiffelTower {
  double x;
  double y;
  double vy;
  double swing;
  double swingSpeed;
  double swingAmount;
  double size;
  Color color;
  double opacity;
  double rotation;

  EiffelTower()
      : x = math.Random().nextDouble() * 400,
        y = math.Random().nextDouble() * 800,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        swing = math.Random().nextDouble() * 2 * math.pi,
        swingSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        swingAmount = math.Random().nextDouble() * 15 + 10,
        size = math.Random().nextDouble() * 30 + 40,
        opacity = math.Random().nextDouble() * 0.5 + 0.3,
        rotation = math.Random().nextDouble() * 0.3 - 0.15,
        color = _getRandomTowerColor();

  static Color _getRandomTowerColor() {
    List<Color> colors = [
      Color(0xFFFFFFFF),
      Color(0xFFE8F4FF),
      Color(0xFF87CEEB),
      Color(0xFF5B9BD5),
      Color(0xFFB0C4DE),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    swing += swingSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.8 + 0.3);
    }
  }

  double getSwingX() {
    return x + math.sin(swing) * swingAmount;
  }
}

// Custom painter for Eiffel Towers (matching FrenchScreen)
class EiffelTowerPainter extends CustomPainter {
  final List<EiffelTower> towers;

  EiffelTowerPainter(this.towers);

  @override
  void paint(Canvas canvas, Size size) {
    for (var tower in towers) {
      _drawEiffelTower(canvas, tower);
    }
  }

  void _drawEiffelTower(Canvas canvas, EiffelTower tower) {
    canvas.save();

    double displayX = tower.getSwingX();
    canvas.translate(displayX, tower.y);
    canvas.rotate(tower.rotation);

    Paint towerPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity)
      ..style = PaintingStyle.fill;

    Paint strokePaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    Paint thinStrokePaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Draw the four legs at the base
    Path leftLeg1 = Path();
    leftLeg1.moveTo(-tower.size * 0.4, tower.size * 0.5);
    leftLeg1.lineTo(-tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(leftLeg1, strokePaint);

    Path leftLeg2 = Path();
    leftLeg2.moveTo(-tower.size * 0.3, tower.size * 0.5);
    leftLeg2.lineTo(-tower.size * 0.18, tower.size * 0.15);
    canvas.drawPath(leftLeg2, strokePaint);

    Path rightLeg1 = Path();
    rightLeg1.moveTo(tower.size * 0.3, tower.size * 0.5);
    rightLeg1.lineTo(tower.size * 0.18, tower.size * 0.15);
    canvas.drawPath(rightLeg1, strokePaint);

    Path rightLeg2 = Path();
    rightLeg2.moveTo(tower.size * 0.4, tower.size * 0.5);
    rightLeg2.lineTo(tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(rightLeg2, strokePaint);

    // Draw arch at base
    Path arch = Path();
    arch.moveTo(-tower.size * 0.22, tower.size * 0.15);
    arch.quadraticBezierTo(
        0, tower.size * 0.25, tower.size * 0.22, tower.size * 0.15);
    canvas.drawPath(arch, strokePaint);

    // First platform
    canvas.drawLine(
      Offset(-tower.size * 0.22, tower.size * 0.15),
      Offset(tower.size * 0.22, tower.size * 0.15),
      strokePaint,
    );

    // Lattice work on lower section
    for (double i = 0.15; i < 0.45; i += 0.08) {
      canvas.drawLine(
        Offset(-tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        Offset(tower.size * (0.22 - (i - 0.15) * 0.15), tower.size * i),
        thinStrokePaint,
      );
    }

    // Middle section legs
    Path leftMiddle = Path();
    leftMiddle.moveTo(-tower.size * 0.22, tower.size * 0.15);
    leftMiddle.lineTo(-tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(leftMiddle, strokePaint);

    Path rightMiddle = Path();
    rightMiddle.moveTo(tower.size * 0.22, tower.size * 0.15);
    rightMiddle.lineTo(tower.size * 0.12, -tower.size * 0.05);
    canvas.drawPath(rightMiddle, strokePaint);

    // Second platform
    canvas.drawLine(
      Offset(-tower.size * 0.12, -tower.size * 0.05),
      Offset(tower.size * 0.12, -tower.size * 0.05),
      strokePaint,
    );

    // Lattice work on middle section
    for (double i = -0.05; i > -0.15; i -= 0.06) {
      double width = 0.12 - ((-0.05 - i) * 0.4);
      canvas.drawLine(
        Offset(-tower.size * width, tower.size * i),
        Offset(tower.size * width, tower.size * i),
        thinStrokePaint,
      );
    }

    // Top section
    Path leftTop = Path();
    leftTop.moveTo(-tower.size * 0.12, -tower.size * 0.05);
    leftTop.lineTo(-tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(leftTop, strokePaint);

    Path rightTop = Path();
    rightTop.moveTo(tower.size * 0.12, -tower.size * 0.05);
    rightTop.lineTo(tower.size * 0.05, -tower.size * 0.28);
    canvas.drawPath(rightTop, strokePaint);

    // Third platform
    canvas.drawLine(
      Offset(-tower.size * 0.05, -tower.size * 0.28),
      Offset(tower.size * 0.05, -tower.size * 0.28),
      strokePaint,
    );

    // Observation deck
    Path deck = Path();
    deck.moveTo(-tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.05, -tower.size * 0.28);
    deck.lineTo(tower.size * 0.04, -tower.size * 0.32);
    deck.lineTo(-tower.size * 0.04, -tower.size * 0.32);
    deck.close();
    canvas.drawPath(deck, towerPaint);
    canvas.drawPath(deck, strokePaint);

    // Spire
    Path spire = Path();
    spire.moveTo(0, -tower.size * 0.32);
    spire.lineTo(tower.size * 0.02, -tower.size * 0.38);
    spire.lineTo(-tower.size * 0.02, -tower.size * 0.38);
    spire.close();
    canvas.drawPath(spire, towerPaint);

    // Antenna
    Paint antennaPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawLine(
      Offset(0, -tower.size * 0.38),
      Offset(0, -tower.size * 0.52),
      antennaPaint,
    );

    // Cross beams
    for (int i = 0; i < 3; i++) {
      double yPos = tower.size * (0.35 - i * 0.08);
      double width = 0.35 - i * 0.05;
      canvas.drawLine(
        Offset(-tower.size * width, yPos),
        Offset(tower.size * width, yPos),
        thinStrokePaint,
      );
    }

    // Glow effect
    Paint glowPaint = Paint()
      ..color = tower.color.withOpacity(tower.opacity * 0.15)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, tower.size * 0.5);

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset.zero,
        width: tower.size * 1.0,
        height: tower.size * 1.3,
      ),
      glowPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Placeholder classes for tracing instructions
class TracingInstructionsData {
  static TracingInstruction? getInstructions(String character) {
    return TracingInstruction(
      character: character,
      strokes: [
        StrokeInstruction(
          description: "Tracez le premier trait",
          direction: "De haut en bas",
          startPoint: "En haut au centre",
          endPoint: "En bas au centre",
        ),
        StrokeInstruction(
          description: "Tracez le deuxième trait",
          direction: "De gauche à droite",
          startPoint: "Côté gauche",
          endPoint: "Côté droit",
        ),
      ],
      tips: [
        "Commencez par le haut et descendez",
        "Gardez les traits lisses et constants",
        "Pratiquez l'ordre des traits plusieurs fois",
      ],
    );
  }
}

class TracingInstruction {
  final String character;
  final List<StrokeInstruction> strokes;
  final List<String> tips;

  TracingInstruction({
    required this.character,
    required this.strokes,
    required this.tips,
  });
}

class StrokeInstruction {
  final String description;
  final String direction;
  final String startPoint;
  final String endPoint;

  StrokeInstruction({
    required this.description,
    required this.direction,
    required this.startPoint,
    required this.endPoint,
  });
}

// Grid painter for canvas background
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFF0055A4).withOpacity(0.1)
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
      ..color = Color(0xFF002395).withOpacity(0.3)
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
      ..color = Color(0xFF002395)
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
