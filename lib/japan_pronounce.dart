import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_fonts/google_fonts.dart';
import 'package:kana_kit/kana_kit.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';
import 'check_internet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const JapaneseTranslatorApp());

class JapaneseTranslatorApp extends StatelessWidget {
  const JapaneseTranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japanese Translation App',
      theme: ThemeData(
        primarySwatch: Colors.red,
        primaryColor: const Color(0xFFB71C1C), // Colors.red[900]
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C), // Colors.red[900]
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFFB71C1C), // Colors.red[900]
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
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.red.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.red.shade500, width: 2),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
      home: const TranslateScreen(),
      debugShowCheckedModeBanner: false,
    );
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
        size = math.Random().nextDouble() * 20 + 15,
        opacity = math.Random().nextDouble() * 0.6 + 0.2,
        color = _getRandomSakuraColor();

  static Color _getRandomSakuraColor() {
    List<Color> colors = [
      Color(0xFFFFE4E6), // Very light pink
      Color(0xFFFFB7C5), // Light pink
      Color(0xFFFFC0CB), // Pink
      Color(0xFFFFE4E6), // Very light pink
      Color(0xFFFFB7C5), // Light pink
      Color(0xFFFFFFFF), // White
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;

    // Add some swaying motion
    x += math.sin(y * 0.01) * 0.3;

    // Reset position when petal goes off screen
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

// Custom painter for sakura petals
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

    // Draw sakura petal shape (5 petals)
    Path petalPath = Path();

    for (int i = 0; i < 5; i++) {
      double angle = (i * 2 * math.pi / 5) - math.pi / 2;
      double petalLength = petal.size;
      double petalWidth = petal.size * 0.6;

      // Create individual petal
      Path singlePetal = Path();
      singlePetal.moveTo(0, 0);

      // Control points for petal curve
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

    // Draw center of flower
    Paint centerPaint = Paint()
      ..color = Color(0xFFFFD700).withOpacity(petal.opacity * 0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset.zero, petal.size * 0.15, centerPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class SyllableTokenizer {
  // Japanese mora patterns for better tokenization
  static final List<RegExp> _moraPatterns = [
    // Special combinations first (longer patterns)
    RegExp(r'[きしちにひみりぎじびぴ][ゃゅょ]'), // kya, shu, cho, etc.
    RegExp(r'[キシチニヒミリギジビピ][ャュョ]'), // Katakana equivalents
    RegExp(
      r'[っッ][かきくけこがぎぐげごさしすせそざじずぜぞたちつてとだぢづでどなにぬねのはひふへほばびぶべぼぱぴぷぺぽまみむめもやゆよらりるれろわをん]',
    ), // Small tsu + consonant
    // Regular mora
    RegExp(
      r'[あいうえおかきくけこがぎぐげごさしすせそざじずぜぞたちつてとだぢづでどなにぬねのはひふへほばびぶべぼぱぴぷぺぽまみむめもやゆよらりるれろわをん]',
    ),
    RegExp(
      r'[アイウエオカキクケコガギグゲゴサシスセソザジズゼゾタチツテトダヂヅデドナニヌネノハヒフヘホバビブベボパピプペポマミムメモヤユヨラリルレロワヲン]',
    ),
    RegExp(r'[っッ]'), // Standalone small tsu
    RegExp(r'[ー]'), // Long vowel mark
  ];

  static final RegExp _romajiMoraPattern = RegExp(
    r'(?:ch[aiueo]|sh[aiueo]|ts[u]|[kgsztdnhbpmyrw][aiueo]|ny[aiueo]|[aiueon]|nn?)',
    caseSensitive: false,
  );

  static List<String> tokenizeJapanese(String text, KanaKit kanaKit) {
    // Remove punctuation first
    String cleanText = text.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');

    // Convert entire text to romaji first
    String romajiText = kanaKit.toRomaji(cleanText).toLowerCase();

    // Then tokenize the romaji text
    return tokenizeRomaji(romajiText);
  }

  static List<String> tokenizeRomaji(String text) {
    // Remove punctuation first
    String cleanText = text.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');

    List<String> tokens = [];

    Iterable<Match> matches =
        _romajiMoraPattern.allMatches(cleanText.toLowerCase());
    int lastEnd = 0;

    for (Match match in matches) {
      // Add any unmatched characters before this match
      if (match.start > lastEnd) {
        String unmatched = cleanText.substring(lastEnd, match.start);
        tokens.addAll(unmatched.split('').where((c) => c.trim().isNotEmpty));
      }

      tokens.add(match.group(0)!);
      lastEnd = match.end;
    }

    // Add any remaining characters
    if (lastEnd < cleanText.length) {
      String remaining = cleanText.substring(lastEnd);
      tokens.addAll(remaining.split('').where((c) => c.trim().isNotEmpty));
    }

    return tokens;
  }
}

class PronunciationScorer {
  static double calculateSyllableSimilarity(
    String spoken,
    String expected,
    KanaKit kanaKit,
  ) {
    // Remove punctuation from both strings
    String cleanSpoken = spoken.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');
    String cleanExpected = expected.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');

    // Convert both to romaji for comparison
    String spokenRomaji = kanaKit.toRomaji(cleanSpoken).toLowerCase();
    String expectedRomaji = kanaKit.toRomaji(cleanExpected).toLowerCase();

    // Tokenize into syllables/mora
    List<String> spokenTokens = SyllableTokenizer.tokenizeRomaji(spokenRomaji);
    List<String> expectedTokens = SyllableTokenizer.tokenizeRomaji(
      expectedRomaji,
    );

    if (expectedTokens.isEmpty) return cleanSpoken.isEmpty ? 1.0 : 0.0;
    if (spokenTokens.isEmpty) return 0.0;

    // Use dynamic programming for optimal alignment
    return _calculateOptimalAlignment(spokenTokens, expectedTokens);
  }

  static double _calculateOptimalAlignment(
    List<String> spoken,
    List<String> expected,
  ) {
    int m = spoken.length;
    int n = expected.length;

    // DP table: dp[i][j] = max score for aligning first i spoken with first j expected
    List<List<double>> dp = List.generate(
      m + 1,
      (_) => List.filled(n + 1, 0.0),
    );

    // Fill DP table
    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        double matchScore = _getSyllableMatchScore(
          spoken[i - 1],
          expected[j - 1],
        );

        // Option 1: Match current syllables
        dp[i][j] = dp[i - 1][j - 1] + matchScore;

        // Option 2: Skip spoken syllable (insertion)
        dp[i][j] =
            dp[i][j] > dp[i - 1][j] - 0.1 ? dp[i][j] : dp[i - 1][j] - 0.1;

        // Option 3: Skip expected syllable (deletion)
        dp[i][j] =
            dp[i][j] > dp[i][j - 1] - 0.1 ? dp[i][j] : dp[i][j - 1] - 0.1;
      }
    }

    // Normalize by expected length
    return (dp[m][n] / n).clamp(0.0, 1.0);
  }

  static double _getSyllableMatchScore(String spoken, String expected) {
    if (spoken == expected) return 1.0;

    // Check for common pronunciation variations
    Map<String, List<String>> variations = {
      'shi': ['si', 'she'],
      'chi': ['ti', 'che'],
      'tsu': ['tu', 'zu'],
      'fu': ['hu'],
      'ji': ['zi', 'di'],
      'zu': ['du'],
      'wo': ['o'],
      'wa': ['ha'], // in particle context
    };

    // Check if spoken is a valid variation of expected
    if (variations[expected]?.contains(spoken) == true) return 0.8;
    if (variations[spoken]?.contains(expected) == true) return 0.8;

    // Partial match for similar sounds
    if (_areSimilarSounds(spoken, expected)) return 0.6;

    // Character overlap for partial credit
    return _calculateCharacterOverlap(spoken, expected) * 0.4;
  }

  static bool _areSimilarSounds(String a, String b) {
    // Groups of similar sounds
    List<List<String>> similarGroups = [
      ['ka', 'ga'],
      ['ki', 'gi'],
      ['ku', 'gu'],
      ['ke', 'ge'],
      ['ko', 'go'],
      ['sa', 'za'],
      ['shi', 'ji'],
      ['su', 'zu'],
      ['se', 'ze'],
      ['so', 'zo'],
      ['ta', 'da'],
      ['chi', 'ji'],
      ['tsu', 'zu'],
      ['te', 'de'],
      ['to', 'do'],
      ['ha', 'ba', 'pa'],
      ['hi', 'bi', 'pi'],
      ['fu', 'bu', 'pu'],
      ['he', 'be', 'pe'],
      ['ho', 'bo', 'po'],
      ['n', 'nn', 'ng'],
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
  final _kanaKit = KanaKit();

  String _translated = '';
  String _translatedClean = ''; // Store clean version without punctuation
  String _romaji = '';
  String _status = '';
  bool _loading = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  double _confidence = 0.0;
  List<String> _expectedSyllables = [];
  List<String> _spokenSyllables = [];

  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _sakuraController;
  late AnimationController _logoController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _fadeAnimation;
  late List<Animation<double>> _letterAnimations;

  List<SakuraPetal> petals = [];
  final int petalCount = 25;
  final String _logoText = "LINGUA LEARN";

  @override
  void initState() {
    super.initState();
    _checkInternet();
    _initSpeech();
    _initAnimations();
    _initSakura();
  }

  Future<void> _checkInternet() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('japanese_translator_first_time') ?? true;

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
      await prefs.setBool('japanese_translator_first_time', false);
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
    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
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

  void _initSakura() {
    // Initialize sakura petals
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

    _sakuraController.repeat();
  }

  Future<void> _initSpeech() async {
    _speechAvailable = await _speech.initialize(
      onStatus: (status) {
        print('Speech status: $status');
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
        print('Speech error: $error');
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
                        ..color = const Color.fromARGB(255, 20, 2, 2)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
                // Very deep shadow - nearly black red
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 40, 5, 5)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Deep shadow layer - very dark red
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 60, 10, 10)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                // Mid shadow layer - dark red
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 90, 15, 15)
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
                        ..color = const Color.fromARGB(255, 120, 20, 20)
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
                        ..color = const Color(0xFFB71C1C),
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

  Future<void> _translateText(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _loading = true;
      _translated = '';
      _translatedClean = '';
      _romaji = '';
      _status = '';
      _expectedSyllables = [];
      _spokenSyllables = [];
    });

    try {
      final result = await _translator.translate(
        text.toLowerCase(),
        from: 'en',
        to: 'ja',
      );

      final translatedText = result.text;
      // Remove punctuation before processing for romaji and syllables
      final cleanTranslated =
          translatedText.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');
      final romajiText = _kanaKit.toRomaji(cleanTranslated);
      final syllables = SyllableTokenizer.tokenizeRomaji(romajiText);

      setState(() {
        _translated = translatedText; // Keep original for display
        _translatedClean =
            cleanTranslated; // Store clean version for comparison
        _romaji = romajiText;
        _expectedSyllables = syllables;
        _status = 'Tap the microphone and try to pronounce the Japanese word!';
      });

      _fadeController.forward();

      await _flutterTts.setLanguage('ja-JP');
      await _flutterTts.speak(_translated);
    } catch (e) {
      setState(() {
        _translated = '';
        _translatedClean = '';
        _romaji = '';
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
      localeId: 'ja_JP',
      listenMode: stt.ListenMode.confirmation,
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();

        _confidence = result.confidence;

        // Show partial results while listening
        if (!result.finalResult) {
          String cleanPartial = spoken.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');
          List<String> partialSyllables = SyllableTokenizer.tokenizeRomaji(
            _kanaKit.toRomaji(cleanPartial),
          );
          setState(() {
            _spokenSyllables = partialSyllables;
            _status = 'Listening... Keep speaking!';
          });
          return;
        }

        // Final result processing
        _processFinalResult(spoken);
      },
    );

    // Auto-extend listening if no speech detected
    Future.delayed(const Duration(seconds: 8), () {
      if (_isListening && mounted) {
        _extendListening();
      }
    });
  }

  void _processFinalResult(String spoken) {
    // Remove punctuation from spoken text
    final cleanSpoken = spoken.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');
    final spokenSyllables = SyllableTokenizer.tokenizeRomaji(
      _kanaKit.toRomaji(cleanSpoken),
    );
    // Use clean version for comparison
    final similarity = PronunciationScorer.calculateSyllableSimilarity(
      cleanSpoken,
      _translatedClean,
      _kanaKit,
    );

    // Calculate syllable-by-syllable accuracy
    final syllableComparison = _compareSyllables(
      spokenSyllables,
      _expectedSyllables,
    );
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
      _confidence = accuracy; // Use syllable accuracy as confidence
    });
  }

  Map<String, dynamic> _compareSyllables(
    List<String> spoken,
    List<String> expected,
  ) {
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
        // Check for close matches
        double similarity = PronunciationScorer._getSyllableMatchScore(
          spokenSyl,
          expectedSyl,
        );
        if (similarity > 0.7) {
          status = 'close';
          correct++; // Count close matches as correct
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
      localeId: 'ja_JP',
      listenMode: stt.ListenMode.dictation,
      listenFor: const Duration(seconds: 15),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();
        _confidence = result.confidence;

        if (!result.finalResult) {
          String cleanPartial = spoken.replaceAll(RegExp(r'[。、！？!?,.\s]'), '');
          List<String> partialSyllables = SyllableTokenizer.tokenizeRomaji(
            _kanaKit.toRomaji(cleanPartial),
          );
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
    _sakuraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFB71C1C), // Colors.red[900]
                  Color.fromARGB(255, 255, 217, 0)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Sakura animation layer
          Positioned.fill(
            child: CustomPaint(
              painter: SakuraPainter(petals),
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
                              // Stop any ongoing operations before navigating back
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
                        'Japanese Translation & Pronunciation',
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
                                        Colors.red.shade50,
                                        Colors.orange.shade50,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border:
                                        Border.all(color: Colors.red.shade200),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      CustomText(
                                        _translatedClean,
                                        style: TextStyle(
                                          fontSize: 36,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red[800],
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      if (_romaji.isNotEmpty) ...[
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
                                            _romaji,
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
                                              'Expected Syllables',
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
                                                'Your Syllables',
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
                                            _translatedClean = '';
                                            _romaji = '';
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
                                '🔊',
                                'Make sure you\'re in a quiet environment',
                              ),
                              _buildTip(
                                  '📱', 'Hold your device close to your mouth'),
                              _buildTip(
                                '🎌',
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
