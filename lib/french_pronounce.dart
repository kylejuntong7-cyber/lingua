import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';
import 'package:lingua/check_internet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const FrenchTranslatorApp());

class FrenchTranslatorApp extends StatelessWidget {
  const FrenchTranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'French Text to Speech',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: Color(0xFF0055A4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF0055A4),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF0055A4),
          foregroundColor: Colors.white,
        ),
      ),
      home: const TranslateScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Eiffel Tower particle class for animation (matching FrenchScreen)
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

class FrenchSyllableTokenizer {
  static final List<RegExp> _syllablePatterns = [
    RegExp(r'[bcdfghjklmnpqrstvwxz]{2,3}[aeiouyàâäæçéèêëïîôùûüÿœ]'),
    RegExp(r'[bcdfghjklmnpqrstvwxz][aeiouyàâäæçéèêëïîôùûüÿœ]+'),
    RegExp(r'[aeiouyàâäæçéèêëïîôùûüÿœ]+'),
    RegExp(r'[bcdfghjklmnpqrstvwxz]'),
  ];

  static List<String> tokenizeFrench(String text) {
    List<String> tokens = [];
    // Remove all punctuation marks before processing
    text = text.replaceAll(RegExp(r'[^\w\sàâäæçéèêëïîôùûüÿœ]'), '');
    text = text.toLowerCase();
    int i = 0;

    while (i < text.length) {
      bool matched = false;

      if (text[i] == ' ') {
        i++;
        continue;
      }

      for (RegExp pattern in _syllablePatterns) {
        Match? match = pattern.matchAsPrefix(text, i);
        if (match != null) {
          tokens.add(match.group(0)!);
          i = match.end;
          matched = true;
          break;
        }
      }

      if (!matched) {
        if (i < text.length && text[i] != ' ') {
          tokens.add(text[i]);
          i++;
        }
      }
    }

    return tokens;
  }
}

class FrenchPronunciationScorer {
  static double calculateSyllableSimilarity(String spoken, String expected) {
    spoken = _normalize(spoken.toLowerCase());
    expected = _normalize(expected.toLowerCase());

    List<String> spokenTokens = FrenchSyllableTokenizer.tokenizeFrench(spoken);
    List<String> expectedTokens =
        FrenchSyllableTokenizer.tokenizeFrench(expected);

    if (expectedTokens.isEmpty) return spoken.isEmpty ? 1.0 : 0.0;
    if (spokenTokens.isEmpty) return 0.0;

    return _calculateOptimalAlignment(spokenTokens, expectedTokens);
  }

  static String _normalize(String text) {
    Map<String, String> accentMap = {
      'à': 'a',
      'â': 'a',
      'ä': 'a',
      'é': 'e',
      'è': 'e',
      'ê': 'e',
      'ë': 'e',
      'ï': 'i',
      'î': 'i',
      'ô': 'o',
      'ö': 'o',
      'ù': 'u',
      'û': 'u',
      'ü': 'u',
      'ÿ': 'y',
      'ç': 'c',
      'œ': 'oe',
      'æ': 'ae',
    };

    String result = text;
    accentMap.forEach((key, value) {
      result = result.replaceAll(key, value);
    });
    return result;
  }

  static double _calculateOptimalAlignment(
      List<String> spoken, List<String> expected) {
    int m = spoken.length;
    int n = expected.length;

    List<List<double>> dp =
        List.generate(m + 1, (_) => List.filled(n + 1, 0.0));

    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        double matchScore =
            _getSyllableMatchScore(spoken[i - 1], expected[j - 1]);

        dp[i][j] = dp[i - 1][j - 1] + matchScore;
        dp[i][j] =
            dp[i][j] > dp[i - 1][j] - 0.1 ? dp[i][j] : dp[i - 1][j] - 0.1;
        dp[i][j] =
            dp[i][j] > dp[i][j - 1] - 0.1 ? dp[i][j] : dp[i][j - 1] - 0.1;
      }
    }

    return (dp[m][n] / n).clamp(0.0, 1.0);
  }

  static double _getSyllableMatchScore(String spoken, String expected) {
    spoken = _normalize(spoken);
    expected = _normalize(expected);

    if (spoken == expected) return 1.0;

    Map<String, List<String>> variations = {
      'an': ['en', 'on'],
      'en': ['an', 'on'],
      'on': ['an', 'en'],
      'in': ['ain', 'ein'],
      'ain': ['in', 'ein'],
      'eu': ['e', 'eux'],
      'ou': ['u', 'oux'],
      'ch': ['sh'],
      'j': ['g'],
    };

    if (variations[expected]?.contains(spoken) == true) return 0.8;
    if (variations[spoken]?.contains(expected) == true) return 0.8;

    if (_areSimilarSounds(spoken, expected)) return 0.6;

    return _calculateCharacterOverlap(spoken, expected) * 0.4;
  }

  static bool _areSimilarSounds(String a, String b) {
    List<List<String>> similarGroups = [
      ['b', 'p'],
      ['d', 't'],
      ['g', 'k'],
      ['v', 'f'],
      ['z', 's'],
      ['j', 'ch'],
      ['an', 'en', 'on'],
      ['in', 'ain', 'ein'],
      ['eu', 'e', 'eux'],
      ['ou', 'u'],
    ];

    return similarGroups.any((group) => group.contains(a) && group.contains(b));
  }

  static double _calculateCharacterOverlap(String a, String b) {
    if (a.isEmpty && b.isEmpty) return 1.0;
    if (a.isEmpty || b.isEmpty) return 0.0;

    int matches = 0;
    int maxLength = a.length > b.length ? a.length : b.length;
    int minLength = a.length < b.length ? a.length : b.length;

    for (int i = 0; i < minLength; i++) {
      if (a[i] == b[i]) matches++;
    }

    return matches / maxLength;
  }
}

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen>
    with TickerProviderStateMixin {
  final _controller = TextEditingController();
  final _flutterTts = FlutterTts();
  final _translator = GoogleTranslator();
  final _speech = stt.SpeechToText();

  String _translated = '';
  String _status = '';
  bool _loading = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  double _confidence = 0.0;
  List<String> _expectedSyllables = [];
  List<String> _spokenSyllables = [];
  bool _internetChecked = false;

  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _eiffelController;
  late AnimationController _logoController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _fadeAnimation;
  late List<Animation<double>> _letterAnimations;

  List<EiffelTower> eiffelTowers = [];
  final int towerCount = 15;
  final String _logoText = "LINGUA LEARN";

  @override
  void initState() {
    super.initState();
    _checkInternetAndInitialize();
    _initSpeech();
    _initAnimations();
    _initEiffelTowers();
  }

  Future<void> _checkInternetAndInitialize() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('french_translator_first_time') ?? true;

    final shouldProceed = await InternetCheckDialog.checkAndProceed(
      context,
      isFirstTime: isFirstTime,
    );

    if (!shouldProceed) {
      // User chose to go back
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    }

    // Save that user has seen the first-time info
    if (isFirstTime) {
      await prefs.setBool('french_translator_first_time', false);
    }

    setState(() {
      _internetChecked = true;
    });
  }

  void _initAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _eiffelController = AnimationController(
      duration: const Duration(seconds: 100000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
  }

  void _initEiffelTowers() {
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

    _eiffelController.repeat();
  }

  Future<void> _initSpeech() async {
    _speechAvailable = await _speech.initialize(
      onStatus: (status) {
        setState(() {
          _isListening = status == 'listening';
        });

        if (status == 'listening') {
          _pulseController.repeat(reverse: true);
        } else {
          _pulseController.stop();
          _pulseController.reset();
        }

        if (status == 'done' || status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
      onError: (error) {
        setState(() {
          _status = 'Speech recognition error: ${error.errorMsg}';
          _isListening = false;
        });
        _pulseController.stop();
      },
    );
    setState(() {});
  }

  Widget _buildAnimatedLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_logoText.length, (index) {
        String letter = _logoText[index];
        return AnimatedBuilder(
          animation: _logoController,
          builder: (context, child) {
            final offset = _letterAnimations[index].value;
            return Stack(
              children: [
                // Deepest shadow layer - very dark, almost black
                Transform.translate(
                  offset: Offset(0, offset * 0.15),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 2, 5, 15)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
                // Very deep shadow - nearly black blue
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 0, 10, 30)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Deep shadow layer - very dark blue
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 0, 15, 40)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Mid shadow layer - dark blue
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 0, 31, 84)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
                // Outer stroke layer - dark stroke that moves with animation
                Transform.translate(
                  offset: Offset(0, offset * 0.85),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 5
                        ..color = const Color(0xFF002395).withOpacity(0.8),
                    ),
                  ),
                ),
                // Inner stroke - also moves with animation
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 3
                        ..color = const Color(0xFF0055A4),
                    ),
                  ),
                ),
                // Animated white letter with enhanced glow
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                            color: Colors.white,
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFF87CEEB),
                            offset: Offset(0, 0),
                            blurRadius: 15),
                        Shadow(
                            color: Color(0xFF5B9BD5),
                            offset: Offset(0, 2),
                            blurRadius: 8),
                        Shadow(
                            color: Colors.black45,
                            offset: Offset(0, 4),
                            blurRadius: 8),
                      ],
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

  Future<void> _translateText(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _loading = true;
      _translated = '';
      _status = '';
      _expectedSyllables = [];
      _spokenSyllables = [];
    });

    try {
      final result = await _translator.translate(
        text.toLowerCase(),
        from: 'en',
        to: 'fr',
      );

      final translatedText = result.text;
      final syllables = FrenchSyllableTokenizer.tokenizeFrench(translatedText);

      setState(() {
        _translated = translatedText;
        _expectedSyllables = syllables;
        _status = 'Press the microphone and try to pronounce the French word!';
      });

      _fadeController.forward();

      await _flutterTts.setLanguage('fr-FR');
      await _flutterTts.speak(_translated);
    } catch (e) {
      setState(() {
        _translated = '';
        _expectedSyllables = [];
        _status = 'Translation failed: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _listenAndCompare() async {
    if (!_speechAvailable) {
      setState(() => _status = 'Speech recognition not available');
      return;
    }

    setState(() {
      _isListening = true;
      _status = 'Listening... Speak now!';
      _confidence = 0.0;
      _spokenSyllables = [];
    });

    await _speech.listen(
      localeId: 'fr_FR',
      listenMode: stt.ListenMode.confirmation,
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();
        _confidence = result.confidence;

        if (!result.finalResult) {
          List<String> partialSyllables =
              FrenchSyllableTokenizer.tokenizeFrench(spoken);
          setState(() {
            _spokenSyllables = partialSyllables;
            _status = 'Listening... Keep speaking!';
          });
          return;
        }

        _processFinalResult(spoken);
      },
    );

    Future.delayed(const Duration(seconds: 8), () {
      if (_isListening && mounted) {
        _extendListening();
      }
    });
  }

  void _processFinalResult(String spoken) {
    final spokenSyllables = FrenchSyllableTokenizer.tokenizeFrench(spoken);
    final similarity = FrenchPronunciationScorer.calculateSyllableSimilarity(
      spoken,
      _translated,
    );

    final syllableComparison =
        _compareSyllables(spokenSyllables, _expectedSyllables);
    final correctCount = syllableComparison['correct'] as int;
    final totalExpected = _expectedSyllables.length;
    final accuracy = totalExpected > 0 ? (correctCount / totalExpected) : 0.0;

    String message;
    String detailMessage =
        '$correctCount out of $totalExpected syllables correct';

    if (accuracy >= 1.0) {
      message = 'Perfect pronunciation! 🎉\n$detailMessage';
    } else if (accuracy >= 0.8) {
      message = 'Excellent pronunciation! 👍\n$detailMessage';
    } else if (accuracy >= 0.6) {
      message = 'Good pronunciation! 👏\n$detailMessage';
    } else if (accuracy >= 0.4) {
      message = 'Keep practicing! 📚\n$detailMessage';
    } else {
      message = 'Try again! 💪\n$detailMessage';
    }

    setState(() {
      _spokenSyllables = spokenSyllables;
      _status = message;
      _isListening = false;
      _confidence = accuracy;
    });
  }

  Map<String, dynamic> _compareSyllables(
      List<String> spoken, List<String> expected) {
    int correct = 0;
    int total = expected.length;
    List<Map<String, dynamic>> comparison = [];

    int maxLen =
        spoken.length > expected.length ? spoken.length : expected.length;

    for (int i = 0; i < maxLen; i++) {
      String spokenSyl = i < spoken.length ? spoken[i] : '';
      String expectedSyl = i < expected.length ? expected[i] : '';

      bool isCorrect = false;
      String status = '';

      if (i >= expected.length) {
        status = 'extra';
      } else if (i >= spoken.length) {
        status = 'missing';
      } else if (spokenSyl.toLowerCase() == expectedSyl.toLowerCase()) {
        status = 'correct';
        isCorrect = true;
        correct++;
      } else {
        double similarity = FrenchPronunciationScorer._getSyllableMatchScore(
          spokenSyl,
          expectedSyl,
        );
        if (similarity > 0.7) {
          status = 'close';
          correct++;
          isCorrect = true;
        } else {
          status = 'incorrect';
        }
      }

      comparison.add({
        'spoken': spokenSyl,
        'expected': expectedSyl,
        'status': status,
        'isCorrect': isCorrect,
      });
    }

    return {'correct': correct, 'total': total, 'comparison': comparison};
  }

  Future<void> _extendListening() async {
    if (!_isListening) return;

    setState(() {
      _status = 'Still listening... (extended time)';
    });

    await _speech.listen(
      localeId: 'fr_FR',
      listenMode: stt.ListenMode.dictation,
      listenFor: const Duration(seconds: 15),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();
        _confidence = result.confidence;

        if (!result.finalResult) {
          List<String> partialSyllables =
              FrenchSyllableTokenizer.tokenizeFrench(spoken);
          setState(() {
            _spokenSyllables = partialSyllables;
            _status = 'Still listening...';
          });
          return;
        }

        _processFinalResult(spoken);
      },
    );
  }

  void _stopListening() {
    _speech.stop();
    setState(() {
      _isListening = false;
      _status = 'Listening stopped';
    });
  }

  Color _getScoreColor(double score) {
    if (score > 0.85) return Colors.green;
    if (score > 0.7) return Colors.lightGreen;
    if (score > 0.5) return Colors.orange;
    return Colors.red;
  }

  @override
  void dispose() {
    _controller.dispose();
    _flutterTts.stop();
    _speech.stop();
    _pulseController.dispose();
    _fadeController.dispose();
    _logoController.dispose();
    _eiffelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient - matching FrenchScreen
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
          Column(
            children: [
              const SizedBox(height: 40),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.5)),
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
                              if (_isListening) {
                                _stopListening();
                              }
                              _flutterTts.stop();
                              Navigator.of(context).pop();
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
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
                      child: const CustomText(
                        'French Translation & Pronunciation',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Input Card
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.5), width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF002395),
                                        Color(0xFF0055A4)
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.translate,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const CustomText(
                                  'Enter an English word',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _controller,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                hintText: 'e.g., hello, thank you, goodbye...',
                                hintStyle: TextStyle(
                                    color: Colors.white.withOpacity(0.5)),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Colors.white.withOpacity(0.5)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide:
                                      BorderSide(color: Colors.white, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.1),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                              onSubmitted: _translateText,
                            ),
                            const SizedBox(height: 16),
                            Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF002395),
                                    Color(0xFF0055A4)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _loading
                                    ? null
                                    : () => _translateText(_controller.text),
                                icon: _loading
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(Icons.play_arrow),
                                label: CustomText(
                                  _loading
                                      ? 'Translating...'
                                      : 'Translate & Pronounce',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Translation Result Card
                      if (_translated.isNotEmpty)
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.5),
                                  width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Colors.green,
                                            Colors.lightGreen
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const CustomText(
                                      'Translation',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  padding: const EdgeInsets.all(25),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: Colors.white.withOpacity(0.3)),
                                  ),
                                  child: CustomText(
                                    _translated,
                                    style: const TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),

                                // Syllables breakdown
                                if (_expectedSyllables.isNotEmpty) ...[
                                  const SizedBox(height: 20),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                          color: Colors.white.withOpacity(0.3)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.hearing,
                                              color:
                                                  Colors.white.withOpacity(0.9),
                                              size: 18,
                                            ),
                                            const SizedBox(width: 8),
                                            const CustomText(
                                              'Expected Syllables',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          children: _expectedSyllables
                                              .map(
                                                (syllable) => Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 15,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFF0055A4)
                                                        .withOpacity(0.8),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    border: Border.all(
                                                      color: Colors.white
                                                          .withOpacity(0.5),
                                                    ),
                                                  ),
                                                  child: CustomText(
                                                    syllable,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                        ),
                                        if (_spokenSyllables.isNotEmpty) ...[
                                          const SizedBox(height: 15),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.record_voice_over,
                                                color: Colors.white
                                                    .withOpacity(0.9),
                                                size: 18,
                                              ),
                                              const SizedBox(width: 8),
                                              const CustomText(
                                                'Your Syllables',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: _spokenSyllables
                                                .map(
                                                  (syllable) => Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 15,
                                                      vertical: 8,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFF2B7FDB)
                                                          .withOpacity(0.8),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      border: Border.all(
                                                        color: Colors.white
                                                            .withOpacity(0.5),
                                                      ),
                                                    ),
                                                    child: CustomText(
                                                      syllable,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // Pronunciation Check Card
                      if (_translated.isNotEmpty && _speechAvailable)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.5), width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF0055A4),
                                          Color(0xFF2B7FDB)
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.mic,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const CustomText(
                                    'Pronunciation Check',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),

                              // Microphone button
                              GestureDetector(
                                onTap: _isListening
                                    ? _stopListening
                                    : _listenAndCompare,
                                child: AnimatedBuilder(
                                  animation: _pulseAnimation,
                                  builder: (context, child) {
                                    return Transform.scale(
                                      scale: _isListening
                                          ? _pulseAnimation.value
                                          : 1.0,
                                      child: Container(
                                        width: 90,
                                        height: 90,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: _isListening
                                                ? [
                                                    Colors.red.shade400,
                                                    Colors.red.shade600,
                                                  ]
                                                : [
                                                    Color(0xFF002395),
                                                    Color(0xFF0055A4),
                                                  ],
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 3,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: (_isListening
                                                      ? Colors.red
                                                      : Colors.blue)
                                                  .withOpacity(0.4),
                                              blurRadius: 20,
                                              spreadRadius: 3,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          _isListening ? Icons.stop : Icons.mic,
                                          color: Colors.white,
                                          size: 36,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Status text
                              if (_status.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                        color: Colors.white.withOpacity(0.3)),
                                  ),
                                  child: Column(
                                    children: [
                                      CustomText(
                                        _status,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      if (_confidence > 0) ...[
                                        const SizedBox(height: 15),
                                        Row(
                                          children: [
                                            const CustomText(
                                              'Confidence: ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                ),
                                                child: FractionallySizedBox(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  widthFactor: _confidence,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4),
                                                      color: _getScoreColor(
                                                          _confidence),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            CustomText(
                                              '${(_confidence * 100).toInt()}%',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    _getScoreColor(_confidence),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),

                              const SizedBox(height: 20),

                              // Action buttons
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF0055A4).withOpacity(0.8),
                                            Color(0xFF2B7FDB).withOpacity(0.8),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.5)),
                                      ),
                                      child: ElevatedButton.icon(
                                        onPressed: _translated.isEmpty
                                            ? null
                                            : () async {
                                                await _flutterTts
                                                    .speak(_translated);
                                              },
                                        icon: const Icon(Icons.volume_up),
                                        label: const CustomText('Repeat Audio'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.5)),
                                      ),
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          setState(() {
                                            _controller.clear();
                                            _translated = '';
                                            _status = '';
                                            _expectedSyllables = [];
                                            _spokenSyllables = [];
                                            _confidence = 0.0;
                                          });
                                          _fadeController.reset();
                                        },
                                        icon: const Icon(Icons.refresh),
                                        label: const CustomText('Clear'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                      // Tips Card
                      if (_translated.isEmpty)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.5), width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Colors.amber, Colors.orange],
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.lightbulb,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const CustomText(
                                    'Pronunciation Tips',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              _buildTip(
                                  '🎯', 'Speak clearly and at a moderate pace'),
                              _buildTip(
                                '🔊',
                                'Make sure you\'re in a quiet environment',
                              ),
                              _buildTip(
                                  '📱', 'Hold your device close to your mouth'),
                              _buildTip(
                                '🇫🇷',
                                'Listen to the audio first, then try to imitate',
                              ),
                              _buildTip(
                                '💪',
                                'Practice makes perfect - don\'t give up!',
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTip(String emoji, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 15),
          Expanded(
            child: CustomText(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.white,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
