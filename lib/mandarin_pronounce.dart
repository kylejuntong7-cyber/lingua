import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'check_internet.dart';

void main() => runApp(const MandarinTranslatorApp());

class MandarinTranslatorApp extends StatelessWidget {
  const MandarinTranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mandarin Translation App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: Color(0xFFFF6B00),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFFF6B00),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFFFF6B00),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 4,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
      home: const TranslateScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Chinese Lantern class for animation
class ChineseLantern {
  double x;
  double y;
  double vy;
  double swing;
  double swingSpeed;
  double swingAmount;
  double size;
  Color color;
  double opacity;

  ChineseLantern()
      : x = math.Random().nextDouble() * 400,
        y = 800 + math.Random().nextDouble() * 200,
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        swing = math.Random().nextDouble() * 2 * math.pi,
        swingSpeed = math.Random().nextDouble() * 0.02 + 0.01,
        swingAmount = math.Random().nextDouble() * 15 + 10,
        size = math.Random().nextDouble() * 30 + 40,
        opacity = math.Random().nextDouble() * 0.5 + 0.4,
        color = _getRandomLanternColor();

  static Color _getRandomLanternColor() {
    List<Color> colors = [
      Color(0xFFFF0000),
      Color(0xFFDC143C),
      Color(0xFFFF4500),
      Color(0xFFFFD700),
      Color(0xFFFF6347),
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

// Custom painter for Chinese lanterns
class LanternPainter extends CustomPainter {
  final List<ChineseLantern> lanterns;

  LanternPainter(this.lanterns);

  @override
  void paint(Canvas canvas, Size size) {
    for (var lantern in lanterns) {
      _drawLantern(canvas, lantern);
    }
  }

  void _drawLantern(Canvas canvas, ChineseLantern lantern) {
    canvas.save();

    double displayX = lantern.getSwingX();
    canvas.translate(displayX, lantern.y);

    Paint bodyPaint = Paint()
      ..color = lantern.color.withOpacity(lantern.opacity)
      ..style = PaintingStyle.fill;

    RRect lanternBody = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset.zero,
        width: lantern.size * 0.6,
        height: lantern.size,
      ),
      Radius.circular(lantern.size * 0.15),
    );
    canvas.drawRRect(lanternBody, bodyPaint);

    Paint rimPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity * 0.8)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(0, -lantern.size * 0.52),
        width: lantern.size * 0.65,
        height: lantern.size * 0.08,
      ),
      rimPaint,
    );

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(0, lantern.size * 0.52),
        width: lantern.size * 0.65,
        height: lantern.size * 0.08,
      ),
      rimPaint,
    );

    Paint linePaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity * 0.6)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(-lantern.size * 0.25, -lantern.size * 0.15),
      Offset(lantern.size * 0.25, -lantern.size * 0.15),
      linePaint,
    );

    canvas.drawLine(
      Offset(-lantern.size * 0.25, lantern.size * 0.15),
      Offset(lantern.size * 0.25, lantern.size * 0.15),
      linePaint,
    );

    Paint stringPaint = Paint()
      ..color = Colors.black.withOpacity(lantern.opacity * 0.3)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, -lantern.size * 0.6),
      Offset(0, -lantern.size * 0.8),
      stringPaint,
    );

    Paint tasselPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(lantern.opacity)
      ..style = PaintingStyle.fill;

    Path tasselPath = Path();
    tasselPath.moveTo(0, lantern.size * 0.6);
    tasselPath.lineTo(-lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.lineTo(lantern.size * 0.05, lantern.size * 0.75);
    tasselPath.close();
    canvas.drawPath(tasselPath, tasselPaint);

    Paint glowPaint = Paint()
      ..color = lantern.color.withOpacity(lantern.opacity * 0.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, lantern.size * 0.3);

    canvas.drawRRect(lanternBody, glowPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class PinyinTokenizer {
  static List<String> tokenizePinyin(String text) {
    List<String> syllables = text.toLowerCase().split(' ');
    return syllables.where((s) => s.isNotEmpty).toList();
  }
}

class PronunciationScorer {
  static double calculateSimilarity(String spoken, String expected) {
    List<String> spokenTokens = PinyinTokenizer.tokenizePinyin(spoken);
    List<String> expectedTokens = PinyinTokenizer.tokenizePinyin(expected);

    if (expectedTokens.isEmpty) return spoken.isEmpty ? 1.0 : 0.0;
    if (spokenTokens.isEmpty) return 0.0;

    return _calculateOptimalAlignment(spokenTokens, expectedTokens);
  }

  static double _calculateOptimalAlignment(
    List<String> spoken,
    List<String> expected,
  ) {
    int m = spoken.length;
    int n = expected.length;

    List<List<double>> dp = List.generate(
      m + 1,
      (_) => List.filled(n + 1, 0.0),
    );

    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        double matchScore = spoken[i - 1] == expected[j - 1] ? 1.0 : 0.5;
        dp[i][j] = dp[i - 1][j - 1] + matchScore;
        dp[i][j] =
            dp[i][j] > dp[i - 1][j] - 0.1 ? dp[i][j] : dp[i - 1][j] - 0.1;
        dp[i][j] =
            dp[i][j] > dp[i][j - 1] - 0.1 ? dp[i][j] : dp[i][j - 1] - 0.1;
      }
    }

    return (dp[m][n] / n).clamp(0.0, 1.0);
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
  String _pinyin = '';
  String _status = '';
  bool _loading = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  double _confidence = 0.0;
  List<String> _expectedSyllables = [];
  List<String> _spokenSyllables = [];

  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _lanternController;
  late AnimationController _logoController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _fadeAnimation;
  late List<Animation<double>> _letterAnimations;

  List<ChineseLantern> lanterns = [];
  final int lanternCount = 20;
  final String _logoText = "LINGUA LEARN";

  final Map<String, String> _pinyinMap = {
    '你好': 'nǐ hǎo',
    '谢谢': 'xiè xie',
    '再见': 'zài jiàn',
    '早上好': 'zǎo shàng hǎo',
    '晚安': 'wǎn ān',
    '对不起': 'duì bu qǐ',
    '是': 'shì',
    '不': 'bù',
    '好': 'hǎo',
    '爱': 'ài',
    '我': 'wǒ',
    '你': 'nǐ',
  };

  @override
  void initState() {
    super.initState();
    _checkInternet();
    _initSpeech();
    _initAnimations();
    _initLanterns();
  }

  Future<void> _checkInternet() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('mandarin_translator_first_time') ?? true;

    final shouldProceed = await InternetCheckDialog.checkAndProceed(
      context,
      isFirstTime: isFirstTime,
    );

    if (!shouldProceed) {
      // User chose to go back
      Navigator.of(context).pop();
      return;
    }

    // Save that user has seen the first-time info
    if (isFirstTime) {
      await prefs.setBool('mandarin_translator_first_time', false);
    }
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
    _lanternController = AnimationController(
      duration: const Duration(seconds: 25),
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

  void _initLanterns() {
    for (int i = 0; i < lanternCount; i++) {
      lanterns.add(ChineseLantern());
    }

    _lanternController.addListener(() {
      setState(() {
        for (var lantern in lanterns) {
          lantern.update();
        }
      });
    });

    _lanternController.repeat();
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
                        ..color = const Color.fromARGB(255, 20, 10, 2)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
                // Very deep shadow - nearly black orange
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 40, 20, 5)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Deep shadow layer - very dark orange
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 80, 30, 10)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Mid shadow layer - dark orange
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 120, 45, 15)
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
                        ..color = const Color.fromARGB(255, 160, 60, 20)
                            .withOpacity(0.8),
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
                        ..color = const Color(0xFFFF6B00),
                    ),
                  ),
                ),
                // Animated gold letter with enhanced glow
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color.fromARGB(255, 255, 191, 0),
                      shadows: [
                        Shadow(
                            color: Color(0xFFFFD700),
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFFFFBF00),
                            offset: Offset(0, 0),
                            blurRadius: 15),
                        Shadow(
                            color: Color(0xFFFF6B00),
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

  String _getPinyin(String chinese) {
    for (var entry in _pinyinMap.entries) {
      if (chinese.contains(entry.key)) {
        return _pinyinMap[entry.key] ?? '';
      }
    }
    return '';
  }

  Future<void> _translateText(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _loading = true;
      _translated = '';
      _pinyin = '';
      _status = '';
      _expectedSyllables = [];
      _spokenSyllables = [];
    });

    try {
      final result = await _translator.translate(
        text.toLowerCase(),
        from: 'en',
        to: 'zh-cn',
      );

      final translatedText = result.text;
      final pinyinText = _getPinyin(translatedText);
      final syllables = PinyinTokenizer.tokenizePinyin(pinyinText);

      setState(() {
        _translated = translatedText;
        _pinyin = pinyinText;
        _expectedSyllables = syllables;
        _status = 'Tap the microphone and try to pronounce the Chinese word!';
      });

      _fadeController.forward();

      await _flutterTts.setLanguage('zh-CN');
      await _flutterTts.speak(_translated);
    } catch (e) {
      setState(() {
        _translated = '';
        _pinyin = '';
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
      localeId: 'zh_CN',
      listenMode: stt.ListenMode.confirmation,
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();
        _confidence = result.confidence;

        if (!result.finalResult) {
          List<String> partialSyllables = PinyinTokenizer.tokenizePinyin(
            _getPinyin(spoken),
          );
          setState(() {
            _spokenSyllables = partialSyllables;
            _status = 'Listening... Keep speaking!';
          });
          return;
        }

        _processFinalResult(spoken);
      },
    );
  }

  void _processFinalResult(String spoken) {
    final spokenPinyin = _getPinyin(spoken);
    final spokenSyllables = PinyinTokenizer.tokenizePinyin(spokenPinyin);
    final similarity = PronunciationScorer.calculateSimilarity(
      spokenPinyin,
      _pinyin,
    );

    final correctCount = _compareWords(spoken, _translated);
    final accuracy = correctCount > 0 ? 0.9 : similarity;

    String message;
    if (accuracy >= 0.9) {
      message = 'Perfect pronunciation! 🎉';
    } else if (accuracy >= 0.7) {
      message = 'Excellent pronunciation! 👍';
    } else if (accuracy >= 0.5) {
      message = 'Good pronunciation! 👏';
    } else if (accuracy >= 0.3) {
      message = 'Keep practicing! 📚';
    } else {
      message = 'Try again! 💪';
    }

    setState(() {
      _spokenSyllables = spokenSyllables;
      _status = message;
      _isListening = false;
      _confidence = accuracy;
    });
  }

  int _compareWords(String spoken, String expected) {
    if (spoken == expected) return 1;
    if (spoken.contains(expected) || expected.contains(spoken)) return 1;
    return 0;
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
    _lanternController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFF6B00),
                  Color(0xFFFF8C00),
                  Color(0xFFFFA500),
                  Color(0xFFFFD700),
                ],
              ),
            ),
          ),

          // Lantern animation layer
          Positioned.fill(
            child: CustomPaint(
              painter: LanternPainter(lanterns),
            ),
          ),

          // Main content
          Column(
            children: [
              const SizedBox(height: 40),

              // Header with back button and animated logo
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // Back button row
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
                              if (_isListening) {
                                _stopListening();
                              }
                              _flutterTts.stop();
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
                      child: const CustomText(
                        'Mandarin Translation & Pronunciation',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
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
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.9),
                              Colors.white.withOpacity(0.8),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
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
                                        Color(0xFFFF6B00),
                                        Color(0xFFFFAE00)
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
                                  'Enter English Word',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D1810),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _controller,
                              decoration: InputDecoration(
                                hintText: 'e.g., hello, thank you, goodbye...',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide:
                                      BorderSide(color: Colors.orange.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide:
                                      BorderSide(color: Colors.orange.shade200),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Colors.orange.shade400, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.8),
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
                                    Color(0xFFFF6B00),
                                    Color(0xFFFFAE00)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orange.withOpacity(0.3),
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
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.95),
                                  Colors.white.withOpacity(0.85),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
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
                                        color: Color(0xFF2D1810),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  padding: const EdgeInsets.all(25),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.orange.shade50,
                                        Colors.amber.shade50,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: Colors.orange.shade200),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      CustomText(
                                        _translated,
                                        style: TextStyle(
                                          fontSize: 36,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.orange[800],
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      if (_pinyin.isNotEmpty) ...[
                                        const SizedBox(height: 15),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.white.withOpacity(0.9),
                                            borderRadius:
                                                BorderRadius.circular(25),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.1),
                                                blurRadius: 5,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: CustomText(
                                            _pinyin,
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontStyle: FontStyle.italic,
                                              color: Colors.grey.shade700,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),

                                // Syllables breakdown
                                if (_expectedSyllables.isNotEmpty) ...[
                                  const SizedBox(height: 20),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.purple.shade50,
                                          Colors.pink.shade50,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                          color: Colors.purple.shade200),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.hearing,
                                              color: Colors.purple.shade600,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 8),
                                            const CustomText(
                                              'Expected Pinyin',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: Color(0xFF2D1810),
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
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.purple.shade200,
                                                        Colors.purple.shade300,
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.purple
                                                            .withOpacity(0.2),
                                                        blurRadius: 4,
                                                        offset:
                                                            const Offset(0, 2),
                                                      ),
                                                    ],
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
                                                color: Colors.orange.shade600,
                                                size: 18,
                                              ),
                                              const SizedBox(width: 8),
                                              const CustomText(
                                                'Your Pinyin',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                  color: Color(0xFF2D1810),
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
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          Colors
                                                              .orange.shade200,
                                                          Colors
                                                              .orange.shade300,
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.orange
                                                              .withOpacity(0.2),
                                                          blurRadius: 4,
                                                          offset: const Offset(
                                                              0, 2),
                                                        ),
                                                      ],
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
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.95),
                                Colors.white.withOpacity(0.85),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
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
                                          Colors.orange,
                                          Colors.deepOrange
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
                                      color: Color(0xFF2D1810),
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
                                                    const Color(0xFFFF6B00),
                                                    const Color(0xFFFFAE00),
                                                  ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: (_isListening
                                                      ? Colors.red
                                                      : Colors.orange)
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
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.grey.shade100,
                                        Colors.grey.shade50,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      CustomText(
                                        _status,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF2D1810),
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
                                                color: Color(0xFF2D1810),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: Colors.grey.shade300,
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
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          _getScoreColor(
                                                                  _confidence)
                                                              .withOpacity(0.7),
                                                          _getScoreColor(
                                                              _confidence),
                                                        ],
                                                      ),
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
                                            Colors.blue.shade300,
                                            Colors.blue.shade400,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.blue.withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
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
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.grey.shade400,
                                            Colors.grey.shade500,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          setState(() {
                                            _controller.clear();
                                            _translated = '';
                                            _pinyin = '';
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
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.95),
                                Colors.white.withOpacity(0.85),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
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
                                    'Tips for Better Pronunciation',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2D1810),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              _buildTip(
                                  '🎯', 'Speak clearly and at a moderate pace'),
                              _buildTip(
                                '📊',
                                'Make sure you\'re in a quiet environment',
                              ),
                              _buildTip(
                                  '📱', 'Hold your device close to your mouth'),
                              _buildTip(
                                '🏮',
                                'Listen to the audio first, then try to mimic',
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
                color: Color(0xFF2D1810),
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
