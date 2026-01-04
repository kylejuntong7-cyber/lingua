import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';
import 'check_internet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const SpanishTranslatorApp());

class SpanishTranslatorApp extends StatelessWidget {
  const SpanishTranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spanish Translation App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: Color(0xFF1B5E20),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF1B5E20),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF1B5E20),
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
      home: const SpanishTextToSpeechScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Spanish Syllable Tokenizer
class SpanishSyllableTokenizer {
  static final RegExp _syllablePattern = RegExp(
    r'(?:[bcdfghjklmnpqrstvwxyz]*[aeiouáéíóúü]+[bcdfghjklmnpqrstvwxyz]*)',
    caseSensitive: false,
  );

  static List<String> tokenize(String text) {
    String cleanText = text.replaceAll(RegExp(r'[¡!¿?,.\s]'), '').toLowerCase();

    if (cleanText.isEmpty) return [];

    List<String> syllables = [];
    Iterable<Match> matches = _syllablePattern.allMatches(cleanText);

    for (Match match in matches) {
      String syllable = match.group(0)!;
      if (syllable.isNotEmpty) {
        syllables.add(syllable);
      }
    }

    if (syllables.isEmpty && cleanText.isNotEmpty) {
      syllables = cleanText.split('');
    }

    return syllables;
  }
}

// Spanish Pronunciation Scorer
class SpanishPronunciationScorer {
  static double calculateSyllableSimilarity(String spoken, String expected) {
    String cleanSpoken =
        spoken.replaceAll(RegExp(r'[¡!¿?,.\s]'), '').toLowerCase();
    String cleanExpected =
        expected.replaceAll(RegExp(r'[¡!¿?,.\s]'), '').toLowerCase();

    List<String> spokenTokens = SpanishSyllableTokenizer.tokenize(cleanSpoken);
    List<String> expectedTokens =
        SpanishSyllableTokenizer.tokenize(cleanExpected);

    if (expectedTokens.isEmpty) return cleanSpoken.isEmpty ? 1.0 : 0.0;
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
        double matchScore = _getSyllableMatchScore(
          spoken[i - 1],
          expected[j - 1],
        );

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
    if (spoken == expected) return 1.0;

    Map<String, List<String>> variations = {
      'b': ['v'],
      'v': ['b'],
      'c': ['s', 'z'],
      's': ['c', 'z'],
      'z': ['s', 'c'],
      'll': ['y'],
      'y': ['ll'],
      'j': ['g'],
      'g': ['j'],
    };

    String normalizedSpoken = _removeAccents(spoken);
    String normalizedExpected = _removeAccents(expected);

    if (normalizedSpoken == normalizedExpected) return 0.95;

    for (var entry in variations.entries) {
      if (expected.contains(entry.key)) {
        for (var variant in entry.value) {
          if (spoken == expected.replaceAll(entry.key, variant)) {
            return 0.8;
          }
        }
      }
    }

    if (_areSimilarSounds(spoken, expected)) return 0.6;

    return _calculateCharacterOverlap(spoken, expected) * 0.4;
  }

  static String _removeAccents(String text) {
    const accents = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'Á': 'a',
      'É': 'e',
      'Í': 'i',
      'Ó': 'o',
      'Ú': 'u',
      'ü': 'u',
      'Ü': 'u',
      'ñ': 'n',
      'Ñ': 'n'
    };

    String result = text;
    accents.forEach((key, value) {
      result = result.replaceAll(key, value);
    });
    return result;
  }

  static bool _areSimilarSounds(String a, String b) {
    List<List<String>> similarGroups = [
      ['b', 'v'],
      ['c', 's', 'z'],
      ['ll', 'y'],
      ['j', 'g'],
      ['que', 'ke'],
      ['qui', 'ki'],
      ['gue', 'ge'],
      ['gui', 'gi'],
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

class SpanishTextToSpeechScreen extends StatefulWidget {
  const SpanishTextToSpeechScreen({super.key});

  @override
  State<SpanishTextToSpeechScreen> createState() =>
      _SpanishTextToSpeechScreenState();
}

class _SpanishTextToSpeechScreenState extends State<SpanishTextToSpeechScreen>
    with TickerProviderStateMixin {
  final _controller = TextEditingController();
  final _flutterTts = FlutterTts();
  final _translator = GoogleTranslator();
  final _speech = stt.SpeechToText();

  String _translated = '';
  String _translatedClean = '';
  String _status = '';
  bool _loading = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  double _confidence = 0.0;
  List<String> _expectedSyllables = [];
  List<String> _spokenSyllables = [];

  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _fanController;
  late AnimationController _logoController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _fadeAnimation;
  late List<Animation<double>> _letterAnimations;

  List<FlamencoFan> fans = [];
  final int fanCount = 12;
  final String _logoText = "LINGUA LEARN";

  @override
  void initState() {
    super.initState();
    _checkInternet();
    _initSpeech();
    _initAnimations();
    _initFans();
  }

  Future<void> _checkInternet() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('spanish_translator_first_time') ?? true;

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
      await prefs.setBool('spanish_translator_first_time', false);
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
    _fanController = AnimationController(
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

  void _initFans() {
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

    _fanController.repeat();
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
                Transform.translate(
                  offset: Offset(0, offset * 0.15),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 10, 20, 2)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 20, 40, 5)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 30, 60, 10)
                            .withOpacity(0.95),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 45, 90, 15)
                            .withOpacity(0.9),
                    ),
                  ),
                ),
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
                        ..color = const Color.fromARGB(255, 60, 120, 20)
                            .withOpacity(0.8),
                    ),
                  ),
                ),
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
                        ..color = const Color(0xFF1B5E20),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color.fromARGB(255, 255, 215, 0),
                      shadows: [
                        Shadow(
                            color: Color(0xFFFFC107),
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFFFFD700),
                            offset: Offset(0, 0),
                            blurRadius: 15),
                        Shadow(
                            color: Color(0xFF66BB6A),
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
      _status = '';
      _expectedSyllables = [];
      _spokenSyllables = [];
    });

    try {
      final result = await _translator.translate(
        text.toLowerCase(),
        from: 'en',
        to: 'es',
      );

      final translatedText = result.text;
      final cleanTranslated =
          translatedText.replaceAll(RegExp(r'[¡!¿?,.\s]'), '');
      final syllables = SpanishSyllableTokenizer.tokenize(cleanTranslated);

      setState(() {
        _translated = translatedText;
        _translatedClean = cleanTranslated;
        _expectedSyllables = syllables;
        _status = 'Tap the microphone and try to pronounce the Spanish word!';
      });

      _fadeController.forward();

      await _flutterTts.setLanguage('es-ES');
      await _flutterTts.speak(_translated);
    } catch (e) {
      setState(() {
        _translated = '';
        _translatedClean = '';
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
      localeId: 'es_ES',
      listenMode: stt.ListenMode.confirmation,
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      cancelOnError: false,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();
        _confidence = result.confidence;

        if (!result.finalResult) {
          String cleanPartial = spoken.replaceAll(RegExp(r'[¡!¿?,.\s]'), '');
          List<String> partialSyllables =
              SpanishSyllableTokenizer.tokenize(cleanPartial);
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
    final cleanSpoken = spoken.replaceAll(RegExp(r'[¡!¿?,.\s]'), '');
    final spokenSyllables = SpanishSyllableTokenizer.tokenize(cleanSpoken);
    final similarity = SpanishPronunciationScorer.calculateSyllableSimilarity(
      cleanSpoken,
      _translatedClean,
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
        double similarity = SpanishPronunciationScorer._getSyllableMatchScore(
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
    _fanController.dispose();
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
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                  Color(0xFF388E3C),
                  Color(0xFF66BB6A),
                ],
              ),
            ),
          ),

          // Fan animation layer
          Positioned.fill(
            child: CustomPaint(
              painter: FanPainter(fans),
            ),
          ),

          // Main content
          Column(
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
                          colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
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
                        'Spanish Translation & Pronunciation',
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
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                                        Color(0xFF2E7D32),
                                        Color(0xFF66BB6A)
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
                                      BorderSide(color: Colors.green.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide:
                                      BorderSide(color: Colors.green.shade200),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                      color: Colors.green.shade400, width: 2),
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
                                    Color(0xFF2E7D32),
                                    Color(0xFF66BB6A)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.3),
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
                                        Colors.green.shade50,
                                        Colors.lightGreen.shade50,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: Colors.green.shade200),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: CustomText(
                                    _translated,
                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[800],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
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
                                                    Colors.red.shade600
                                                  ]
                                                : [
                                                    Color(0xFF2E7D32),
                                                    Color(0xFF66BB6A)
                                                  ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: (_isListening
                                                      ? Colors.red
                                                      : Colors.green)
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
                              if (_status.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.grey.shade100,
                                        Colors.grey.shade50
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
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.blue.shade300,
                                            Colors.blue.shade400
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
                                              vertical: 14),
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
                                            Colors.grey.shade500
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
                                              vertical: 14),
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
                              _buildTip('🔊',
                                  'Make sure you\'re in a quiet environment'),
                              _buildTip(
                                  '📱', 'Hold your device close to your mouth'),
                              _buildTip('🇪🇸',
                                  'Listen to the audio first, then try to mimic'),
                              _buildTip('💪',
                                  'Practice makes perfect - don\'t give up!'),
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

// Flamenco Fan class with upward movement (from assessment screen)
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
        vy = -(math.Random().nextDouble() * 0.8 + 0.3),
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = math.Random().nextDouble() * 0.03 + 0.01,
        openAmount = math.Random().nextDouble() * math.pi / 3 + math.pi / 6,
        size = math.Random().nextDouble() * 25 + 35,
        opacity = math.Random().nextDouble() * 0.5 + 0.3,
        color = _getRandomFanColor();

  static Color _getRandomFanColor() {
    List<Color> colors = [
      Color(0xFFC62828),
      Color(0xFFD32F2F),
      Color(0xFFF44336),
      Color(0xFFFFC107),
      Color(0xFFFFFFFF),
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    y += vy;
    rotation += rotationSpeed;

    if (y < -100) {
      y = 800 + math.Random().nextDouble() * 100;
      x = math.Random().nextDouble() * 400;
      vy = -(math.Random().nextDouble() * 0.8 + 0.3);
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
