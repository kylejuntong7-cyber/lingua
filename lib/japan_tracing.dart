import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'tracing_instructions.dart';
import 'package:lingua/custom_text.dart';

void main() {
  runApp(JapaneseTracingApp());
}

class JapaneseTracingApp extends StatelessWidget {
  const JapaneseTracingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japanese Character Tracing',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'NotoSansJP'),
      home: TracingHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CharacterData {
  final String char;
  final String romaji;
  final String meaning;
  final int strokes;

  CharacterData({
    required this.char,
    required this.romaji,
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
  String currentAlphabet = 'hiragana';
  String currentCategory = 'vowels';
  int currentCharacterIndex = 0;
  List<Offset> drawingPoints = [];
  bool isDrawing = false;
  bool _isDrawingOnCanvas = false;
  
  // Validation feedback
  bool showValidation = false;
  bool isGoodTrace = false;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  // Animation controllers
  late AnimationController _logoController;
  late AnimationController _sakuraController;
  late List<Animation<double>> _letterAnimations;
  List<SakuraPetal> petals = [];
  final int petalCount = 20;
  final String _logoText = "JAPANESE TRACING";

  final Map<String, Map<String, List<CharacterData>>> characterData = {
    'hiragana': {
      'vowels': [
        CharacterData(
            char: 'あ', romaji: 'a', meaning: "vowel sound 'ah'", strokes: 3),
        CharacterData(
            char: 'い', romaji: 'i', meaning: "vowel sound 'ee'", strokes: 2),
        CharacterData(
            char: 'う', romaji: 'u', meaning: "vowel sound 'oo'", strokes: 2),
        CharacterData(
            char: 'え', romaji: 'e', meaning: "vowel sound 'eh'", strokes: 2),
        CharacterData(
            char: 'お', romaji: 'o', meaning: "vowel sound 'oh'", strokes: 3),
      ],
      'k': [
        CharacterData(
            char: 'か', romaji: 'ka', meaning: "k + a sound", strokes: 3),
        CharacterData(
            char: 'き', romaji: 'ki', meaning: "k + i sound", strokes: 3),
        CharacterData(
            char: 'く', romaji: 'ku', meaning: "k + u sound", strokes: 1),
        CharacterData(
            char: 'け', romaji: 'ke', meaning: "k + e sound", strokes: 3),
        CharacterData(
            char: 'こ', romaji: 'ko', meaning: "k + o sound", strokes: 2),
      ],
      's': [
        CharacterData(
            char: 'さ', romaji: 'sa', meaning: "s + a sound", strokes: 3),
        CharacterData(
            char: 'し', romaji: 'shi', meaning: "s + i sound", strokes: 1),
        CharacterData(
            char: 'す', romaji: 'su', meaning: "s + u sound", strokes: 2),
        CharacterData(
            char: 'せ', romaji: 'se', meaning: "s + e sound", strokes: 3),
        CharacterData(
            char: 'そ', romaji: 'so', meaning: "s + o sound", strokes: 1),
      ],
      't': [
        CharacterData(
            char: 'た', romaji: 'ta', meaning: "t + a sound", strokes: 4),
        CharacterData(
            char: 'ち', romaji: 'chi', meaning: "t + i sound", strokes: 3),
        CharacterData(
            char: 'つ', romaji: 'tsu', meaning: "t + u sound", strokes: 1),
        CharacterData(
            char: 'て', romaji: 'te', meaning: "t + e sound", strokes: 3),
        CharacterData(
            char: 'と', romaji: 'to', meaning: "t + o sound", strokes: 2),
      ],
      'n': [
        CharacterData(
            char: 'な', romaji: 'na', meaning: "n + a sound", strokes: 4),
        CharacterData(
            char: 'に', romaji: 'ni', meaning: "n + i sound", strokes: 3),
        CharacterData(
            char: 'ぬ', romaji: 'nu', meaning: "n + u sound", strokes: 2),
        CharacterData(
            char: 'ね', romaji: 'ne', meaning: "n + e sound", strokes: 4),
        CharacterData(
            char: 'の', romaji: 'no', meaning: "n + o sound", strokes: 1),
      ],
    },
    'katakana': {
      'vowels': [
        CharacterData(
            char: 'ア', romaji: 'a', meaning: "vowel sound 'ah'", strokes: 2),
        CharacterData(
            char: 'イ', romaji: 'i', meaning: "vowel sound 'ee'", strokes: 2),
        CharacterData(
            char: 'ウ', romaji: 'u', meaning: "vowel sound 'oo'", strokes: 3),
        CharacterData(
            char: 'エ', romaji: 'e', meaning: "vowel sound 'eh'", strokes: 3),
        CharacterData(
            char: 'オ', romaji: 'o', meaning: "vowel sound 'oh'", strokes: 3),
      ],
      'k': [
        CharacterData(
            char: 'カ', romaji: 'ka', meaning: "k + a sound", strokes: 2),
        CharacterData(
            char: 'キ', romaji: 'ki', meaning: "k + i sound", strokes: 3),
        CharacterData(
            char: 'ク', romaji: 'ku', meaning: "k + u sound", strokes: 2),
        CharacterData(
            char: 'ケ', romaji: 'ke', meaning: "k + e sound", strokes: 3),
        CharacterData(
            char: 'コ', romaji: 'ko', meaning: "k + o sound", strokes: 2),
      ],
      's': [
        CharacterData(
            char: 'サ', romaji: 'sa', meaning: "s + a sound", strokes: 3),
        CharacterData(
            char: 'シ', romaji: 'shi', meaning: "s + i sound", strokes: 3),
        CharacterData(
            char: 'ス', romaji: 'su', meaning: "s + u sound", strokes: 2),
        CharacterData(
            char: 'セ', romaji: 'se', meaning: "s + e sound", strokes: 2),
        CharacterData(
            char: 'ソ', romaji: 'so', meaning: "s + o sound", strokes: 2),
      ],
      't': [
        CharacterData(
            char: 'タ', romaji: 'ta', meaning: "t + a sound", strokes: 3),
        CharacterData(
            char: 'チ', romaji: 'chi', meaning: "t + i sound", strokes: 3),
        CharacterData(
            char: 'ツ', romaji: 'tsu', meaning: "t + u sound", strokes: 3),
        CharacterData(
            char: 'テ', romaji: 'te', meaning: "t + e sound", strokes: 3),
        CharacterData(
            char: 'ト', romaji: 'to', meaning: "t + o sound", strokes: 2),
      ],
      'n': [
        CharacterData(
            char: 'ナ', romaji: 'na', meaning: "n + a sound", strokes: 2),
        CharacterData(
            char: 'ニ', romaji: 'ni', meaning: "n + i sound", strokes: 2),
        CharacterData(
            char: 'ヌ', romaji: 'nu', meaning: "n + u sound", strokes: 2),
        CharacterData(
            char: 'ネ', romaji: 'ne', meaning: "n + e sound", strokes: 4),
        CharacterData(
            char: 'ノ', romaji: 'no', meaning: "n + o sound", strokes: 1),
      ],
    },
    'kanji': {
      'vowels': [
        CharacterData(char: '一', romaji: 'ichi', meaning: "one", strokes: 1),
        CharacterData(char: '二', romaji: 'ni', meaning: "two", strokes: 2),
        CharacterData(char: '三', romaji: 'san', meaning: "three", strokes: 3),
        CharacterData(
            char: '四', romaji: 'shi/yon', meaning: "four", strokes: 5),
        CharacterData(char: '五', romaji: 'go', meaning: "five", strokes: 4),
      ],
      'k': [
        CharacterData(
            char: '人', romaji: 'jin/hito', meaning: "person", strokes: 2),
        CharacterData(char: '大', romaji: 'dai/oo', meaning: "big", strokes: 3),
        CharacterData(
            char: '小', romaji: 'shou/chii', meaning: "small", strokes: 3),
        CharacterData(
            char: '上', romaji: 'jou/ue', meaning: "up/above", strokes: 3),
        CharacterData(
            char: '下', romaji: 'ka/shita', meaning: "down/below", strokes: 3),
      ],
      's': [
        CharacterData(
            char: '中',
            romaji: 'chuu/naka',
            meaning: "middle/inside",
            strokes: 4),
        CharacterData(
            char: '左', romaji: 'sa/hidari', meaning: "left", strokes: 5),
        CharacterData(
            char: '右', romaji: 'u/migi', meaning: "right", strokes: 5),
        CharacterData(
            char: '前', romaji: 'zen/mae', meaning: "front/before", strokes: 9),
        CharacterData(
            char: '後', romaji: 'go/ato', meaning: "back/after", strokes: 9),
      ],
      't': [
        CharacterData(
            char: '日', romaji: 'nichi/hi', meaning: "sun/day", strokes: 4),
        CharacterData(
            char: '月',
            romaji: 'getsu/tsuki',
            meaning: "moon/month",
            strokes: 4),
        CharacterData(char: '火', romaji: 'ka/hi', meaning: "fire", strokes: 4),
        CharacterData(
            char: '水', romaji: 'sui/mizu', meaning: "water", strokes: 4),
        CharacterData(
            char: '木', romaji: 'moku/ki', meaning: "tree/wood", strokes: 4),
      ],
      'n': [
        CharacterData(
            char: '金', romaji: 'kin/kane', meaning: "gold/money", strokes: 8),
        CharacterData(
            char: '土', romaji: 'do/tsuchi', meaning: "earth/soil", strokes: 3),
        CharacterData(
            char: '山', romaji: 'san/yama', meaning: "mountain", strokes: 3),
        CharacterData(
            char: '川', romaji: 'sen/kawa', meaning: "river", strokes: 3),
        CharacterData(
            char: '田', romaji: 'den/ta', meaning: "rice field", strokes: 5),
      ],
    },
  };

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );
    
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _shakeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
    
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _glowAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    for (int i = 0; i < petalCount; i++) {
      petals.add(SakuraPetal());
    }

    _sakuraController.addListener(() {
      setState(() {
        for (var petal in petals) {
          petal.update();
        }
      });
    });

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
    _sakuraController.repeat();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _sakuraController.dispose();
    _shakeController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  Map<String, String> get categoryLabels {
    if (currentAlphabet == 'kanji') {
      return {
        'vowels': 'Numbers',
        'k': 'Basic People',
        's': 'Directions',
        't': 'Nature',
        'n': 'Geography',
      };
    } else {
      return {
        'vowels': 'Vowels (a, i, u, e, o)',
        'k': 'K sounds',
        's': 'S sounds',
        't': 'T sounds',
        'n': 'N sounds',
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
      showValidation = false;
      _shakeController.reset();
      _glowController.reset();
    });
  }
  
  void validateTrace() {
    if (drawingPoints.isEmpty) return;
    
    // Get valid drawing points (excluding separators)
    List<Offset> validPoints = drawingPoints.where((p) => p != Offset.infinite).toList();
    
    if (validPoints.isEmpty) return;
    
    // Calculate the bounding box of the user's drawing
    double minX = validPoints.map((p) => p.dx).reduce((a, b) => a < b ? a : b);
    double maxX = validPoints.map((p) => p.dx).reduce((a, b) => a > b ? a : b);
    double minY = validPoints.map((p) => p.dy).reduce((a, b) => a < b ? a : b);
    double maxY = validPoints.map((p) => p.dy).reduce((a, b) => a > b ? a : b);
    
    // Calculate center and dimensions of user's drawing
    double userCenterX = (minX + maxX) / 2;
    double userCenterY = (minY + maxY) / 2;
    double userWidth = maxX - minX;
    double userHeight = maxY - minY;
    
    // Expected canvas dimensions (350 height from _buildCanvas)
    // Character should be roughly centered
    double canvasWidth = 350; // Approximate, will be actual canvas width
    double canvasCenterX = canvasWidth / 2;
    double canvasCenterY = 350 / 2;
    
    // Check if drawing is centered (within reasonable tolerance)
    double centerXDiff = (userCenterX - canvasCenterX).abs();
    double centerYDiff = (userCenterY - canvasCenterY).abs();
    
    // Check if user drew enough points
    bool hasEnoughPoints = validPoints.length >= 30;
    
    // Check if drawing is reasonably sized (not too small, not too large)
    bool hasReasonableSize = userWidth > 50 && userWidth < 300 && 
                              userHeight > 50 && userHeight < 300;
    
    // Check if drawing is centered (within 80 pixels of center)
    bool isCentered = centerXDiff < 80 && centerYDiff < 80;
    
    // Check coverage - user should draw in multiple areas
    // Divide canvas into 9 sections and check how many have points
    int sectionsWithPoints = 0;
    for (int row = 0; row < 3; row++) {
      for (int col = 0; col < 3; col++) {
        double sectionMinX = col * (canvasWidth / 3);
        double sectionMaxX = (col + 1) * (canvasWidth / 3);
        double sectionMinY = row * (350 / 3);
        double sectionMaxY = (row + 1) * (350 / 3);
        
        bool hasPointInSection = validPoints.any((p) =>
          p.dx >= sectionMinX && p.dx <= sectionMaxX &&
          p.dy >= sectionMinY && p.dy <= sectionMaxY
        );
        
        if (hasPointInSection) sectionsWithPoints++;
      }
    }
    
    // Need points in at least 4 sections for a good trace
    bool hasGoodCoverage = sectionsWithPoints >= 4;
    
    // Determine if it's a good trace
    bool isGood = hasEnoughPoints && hasReasonableSize && isCentered && hasGoodCoverage;
    
    setState(() {
      showValidation = true;
      isGoodTrace = isGood;
    });
    
    if (isGood) {
      // Good trace - glow green
      _glowController.forward().then((_) {
        Future.delayed(Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              showValidation = false;
            });
            _glowController.reset();
          }
        });
      });
    } else {
      // Bad trace - shake and glow red
      _shakeController.forward().then((_) {
        _shakeController.reverse();
      });
      _glowController.forward().then((_) {
        Future.delayed(Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              showValidation = false;
            });
            _glowController.reset();
          }
        });
      });
    }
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
                      color: Color.fromARGB(255, 255, 191, 0),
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
          content: CustomText(
              'No stroke instructions available for ${character.char}'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red[600],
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
                colors: [Colors.red[50]!, Colors.orange[50]!],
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
                      'Stroke Order: ${character.char}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red[800],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close),
                      color: Colors.red[600],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange[100]!, Colors.yellow[100]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.orange[300]!, width: 2),
                  ),
                  child: Column(
                    children: [
                      CustomText(
                        character.char,
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Colors.red[800],
                          fontFamily: 'NotoSansJP',
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        '${character.romaji} - ${character.meaning}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.red[700],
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
                          'Stroke Instructions:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red[800],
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
                              gradient: LinearGradient(
                                colors: [Colors.red[50]!, Colors.orange[50]!],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: Colors.orange[200]!, width: 1),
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
                                            Colors.red[600]!,
                                            Colors.orange[600]!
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
                                          color: Colors.red[800],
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
                                              color: Colors.red[600])),
                                      SizedBox(height: 4),
                                      CustomText('Start: ${stroke.startPoint}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.red[600])),
                                      SizedBox(height: 4),
                                      CustomText('End: ${stroke.endPoint}',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.red[600])),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        SizedBox(height: 20),
                        CustomText(
                          'Writing Tips:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red[800],
                          ),
                        ),
                        SizedBox(height: 15),
                        ...instructions.tips.map((tip) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 8),
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.yellow[100],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: Colors.yellow[400]!, width: 1),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.lightbulb_outline,
                                    color: Colors.orange[700], size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: CustomText(tip,
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.red[800])),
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
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[600],
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                    elevation: 5,
                  ),
                  child: CustomText('CLOSE',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red[900]!,
                  const Color.fromARGB(255, 255, 217, 0)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: SakuraPainter(petals),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.9),
                                  Colors.white.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IconButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Color(0xFF2D1810),
                                size: 24,
                              ),
                              tooltip: 'Back',
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _buildAnimatedLogo(),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF6B00), Color(0xFFFFAE00)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomText(
                          'Practice Japanese Characters',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            shadows: [// Continuation of the code...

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
                Expanded(
                  child: SingleChildScrollView(
                    physics: _isDrawingOnCanvas
                        ? NeverScrollableScrollPhysics()
                        : AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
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
        _buildAlphabetButton('Hiragana', 'hiragana'),
        _buildAlphabetButton('Katakana', 'katakana'),
        _buildAlphabetButton('Basic Kanji', 'kanji'),
        _buildCategoryDropdown(),
      ],
    );
  }

  Widget _buildAlphabetButton(String label, String value) {
    final isActive = currentAlphabet == value;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: isActive
            ? LinearGradient(colors: [Colors.red[600]!, Colors.orange[600]!])
            : null,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Colors.red.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: ElevatedButton(
        onPressed: () => setAlphabet(value),
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? Colors.transparent : Colors.grey[100],
          foregroundColor: isActive ? Colors.white : Colors.red[700],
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
        gradient: LinearGradient(
          colors: [Colors.orange[100]!, Colors.yellow[100]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.orange[300]!, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.2),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButton<String>(
        value: currentCategory,
        onChanged: (value) => setCategory(value!),
        underline: SizedBox(),
        dropdownColor: Colors.orange[50],
        style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.w600),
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
          colors: [Colors.orange[600]!, Colors.yellow[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: CustomText(
          label.toUpperCase(),
          style: TextStyle(
              fontWeight: FontWeight.w600, letterSpacing: 1, fontSize: 12),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: _buildCharacterDisplay()),
                  SizedBox(width: 30),
                  Expanded(child: _buildCanvas()),
                ],
              ),
              SizedBox(height: 20),
              _buildCanvasActions(),
            ],
          );
        } else {
          return Column(
            children: [
              _buildCharacterDisplay(),
              SizedBox(height: 30),
              _buildCanvas(),
              SizedBox(height: 20),
              _buildCanvasActions(),
            ],
          );
        }
      },
    );
  }

  Widget _buildCanvasActions() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionButton('Clear Canvas', clearCanvas, Icons.clear),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _buildActionButton(
                  'Stroke Order', showStrokeOrder, Icons.help_outline),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: _buildActionButton('Check My Trace', validateTrace, Icons.check_circle),
        ),
        if (showValidation) ...[
          SizedBox(height: 15),
          AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isGoodTrace 
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isGoodTrace ? Colors.green : Colors.red,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isGoodTrace ? Colors.green : Colors.red)
                          .withOpacity(_glowAnimation.value * 0.5),
                      blurRadius: 20 * _glowAnimation.value,
                      spreadRadius: 5 * _glowAnimation.value,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isGoodTrace ? Icons.check_circle : Icons.error,
                      color: isGoodTrace ? Colors.green : Colors.red,
                      size: 24,
                    ),
                    SizedBox(width: 10),
                    CustomText(
                      isGoodTrace ? 'Great job! Perfect trace!' : 'Try again! Trace more carefully.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isGoodTrace ? Colors.green[800] : Colors.red[800],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildCharacterDisplay() {
    final character = currentCharacter;
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange[50]!, Colors.yellow[50]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange[200]!, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.2),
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
              color: Colors.red[800],
              fontFamily: 'NotoSansJP',
              shadows: [
                Shadow(
                  color: Colors.orange.withOpacity(0.3),
                  offset: Offset(2, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          CustomText(
            character.romaji,
            style: TextStyle(
              fontSize: 24,
              color: Colors.red[700],
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          CustomText(
            character.meaning,
            style: TextStyle(fontSize: 16, color: Colors.red[600]),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red[100]!, Colors.orange[100]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.red[200]!, width: 2),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit, color: Colors.red[700], size: 18),
                    SizedBox(width: 8),
                    CustomText(
                      'Stroke Count: ${character.strokes}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.red[800],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                CustomText(
                  'Trace the character in the canvas to practice!',
                  style: TextStyle(fontSize: 12, color: Colors.red[600]),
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
    return Listener(
      onPointerDown: (_) {
        setState(() {
          _isDrawingOnCanvas = true;
        });
      },
      onPointerUp: (_) {
        setState(() {
          _isDrawingOnCanvas = false;
        });
      },
      child: AnimatedBuilder(
        animation: _shakeAnimation,
        builder: (context, child) {
          return Transform.translate(
            offset: showValidation && !isGoodTrace 
              ? Offset(
                  math.sin(_shakeController.value * math.pi * 4) * _shakeAnimation.value,
                  0,
                )
              : Offset.zero,
            child: AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, _) {
                return Container(
                  height: 350,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: showValidation 
                        ? (isGoodTrace ? Colors.green : Colors.red)
                        : Colors.orange[300]!,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: showValidation
                          ? (isGoodTrace 
                              ? Colors.green.withOpacity(_glowAnimation.value * 0.6)
                              : Colors.red.withOpacity(_glowAnimation.value * 0.6))
                          : Colors.orange.withOpacity(0.2),
                        blurRadius: showValidation ? 20 * _glowAnimation.value : 10,
                        spreadRadius: showValidation ? 5 * _glowAnimation.value : 0,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(17),
                    child: Stack(
                      children: [
                        CustomPaint(
                          painter: GridPainter(),
                          size: Size.infinite,
                        ),
                        Center(
                          child: CustomText(
                            currentCharacter.char,
                            style: TextStyle(
                              fontSize: 180,
                              color: Colors.orange.withOpacity(0.1),
                              fontFamily: 'NotoSansJP',
                            ),
                          ),
                        ),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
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
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildCharacterGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'Select Character:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.red[800],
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
                          colors: [Colors.red[600]!, Colors.orange[600]!])
                      : LinearGradient(
                          colors: [Colors.orange[100]!, Colors.yellow[100]!]),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isActive ? Colors.transparent : Colors.orange[300]!,
                    width: 2,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.3),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.1),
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
                      fontFamily: 'NotoSansJP',
                      color: isActive ? Colors.white : Colors.red[800],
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
      _isDrawingOnCanvas = false;
      drawingPoints.add(Offset.infinite);
    });
  }
}

// Sakura Petal class for animation
class SakuraPetal {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  double size;
  Color color;
  double opacity;

  SakuraPetal()
      : x = math.Random().nextDouble() * 400,
        y = -math.Random().nextDouble() * 100,
        vx = (math.Random().nextDouble() - 0.5) * 1.5,
        vy = math.Random().nextDouble() * 1.5 + 0.5,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.05,
        size = math.Random().nextDouble() * 15 + 10,
        opacity = math.Random().nextDouble() * 0.6 + 0.2,
        color = _getRandomSakuraColor();

  static Color _getRandomSakuraColor() {
    List<Color> colors = [
      Color(0xFFFFE4E6),
      Color(0xFFFFB7C5),
      Color(0xFFFFC0CB),
      Color(0xFFFFE4E6),
      Color(0xFFFFB7C5),
      Color(0xFFFFFFFF),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    x += math.sin(y * 0.01) * 0.3;

    if (y > 800) {
      y = -20;
      x = math.Random().nextDouble() * 400;
      vx = (math.Random().nextDouble() - 0.5) * 1.5;
      vy = math.Random().nextDouble() * 1.5 + 0.5;
    }

    if (x > 450) {
      x = -50;
    } else if (x < -50) {
      x = 450;
    }
  }
}

class SakuraPainter extends CustomPainter {
  final List<SakuraPetal> petals;

  SakuraPainter(this.petals);

  @override
  void paint(Canvas canvas, Size size) {
    for (var petal in petals) {
      _drawSakuraPetal(canvas, petal);
    }
  }

  void _drawSakuraPetal(Canvas canvas, SakuraPetal petal) {
    canvas.save();
    canvas.translate(petal.x, petal.y);
    canvas.rotate(petal.rotation);

    Paint petalPaint = Paint()
      ..color = petal.color.withOpacity(petal.opacity)
      ..style = PaintingStyle.fill;

    Path petalPath = Path();

    for (int i = 0; i < 5; i++) {
      double angle = (i * 2 * math.pi / 5) - math.pi / 2;
      double petalLength = petal.size;
      double petalWidth = petal.size * 0.6;

      Path singlePetal = Path();
      singlePetal.moveTo(0, 0);

      double cp1x = math.cos(angle) * petalLength * 0.3;
      double cp1y = math.sin(angle) * petalLength * 0.3;
      double cp2x = math.cos(angle + 0.3) * petalWidth * 0.5;
      double cp2y = math.sin(angle + 0.3) * petalWidth * 0.5;
      double endx = math.cos(angle) * petalLength;
      double endy = math.sin(angle) * petalLength;
      double cp3x = math.cos(angle - 0.3) * petalWidth * 0.5;
      double cp3y = math.sin(angle - 0.3) * petalWidth * 0.5;

      singlePetal.cubicTo(cp1x, cp1y, cp2x, cp2y, endx, endy);
      singlePetal.cubicTo(cp3x, cp3y, cp1x, cp1y, 0, 0);

      petalPath.addPath(singlePetal, Offset.zero);
    }

    canvas.drawPath(petalPath, petalPaint);

    Paint centerPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(petal.opacity * 0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset.zero, petal.size * 0.15, centerPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.orange.withOpacity(0.1)
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    Paint centerPaint = Paint()
      ..color = Colors.red.withOpacity(0.3)
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      centerPaint,
    );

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
      ..color = Colors.red[700]!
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