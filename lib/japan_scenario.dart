import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

void main() {
  runApp(const JapaneseScenariosApp());
}

class JapaneseScenariosApp extends StatelessWidget {
  const JapaneseScenariosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japanese Conversation Scenarios',
      theme: ThemeData(
        primarySwatch: Colors.red,
        primaryColor: const Color(0xFFB71C1C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFFB71C1C),
          foregroundColor: Colors.white,
        ),
      ),
      home: const ScenarioListScreen(),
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
      const Color(0xFFFFE4E6),
      const Color(0xFFFFB7C5),
      const Color(0xFFFFC0CB),
      const Color(0xFFFFE4E6),
      const Color(0xFFFFB7C5),
      const Color(0xFFFFFFFF),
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
      ..color = const Color(0xFFFFD700).withOpacity(petal.opacity * 0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset.zero, petal.size * 0.15, centerPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Models
class DialogueOption {
  final String japanese;
  final String romaji;
  final bool correct;
  final String explanation;

  DialogueOption({
    required this.japanese,
    required this.romaji,
    required this.correct,
    required this.explanation,
  });
}

class DialogueStep {
  final String speaker;
  final String japanese;
  final String romaji;
  final String english;
  final bool isUser;
  final List<DialogueOption>? options;

  DialogueStep({
    required this.speaker,
    required this.japanese,
    required this.romaji,
    required this.english,
    required this.isUser,
    this.options,
  });
}

class Scenario {
  final int id;
  final String title;
  final IconData icon;
  final Color color;
  final String situation;
  final List<DialogueStep> dialogue;

  Scenario({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.situation,
    required this.dialogue,
  });
}

// Data
class ScenariosData {
  static List<Scenario> getScenarios() {
    return [
      Scenario(
        id: 1,
        title: "At a Restaurant",
        icon: Icons.restaurant,
        color: Colors.orange,
        situation: "You're ordering food at a Japanese restaurant",
        dialogue: [
          DialogueStep(
            speaker: "Waiter",
            japanese: "いらっしゃいませ!",
            romaji: "Irasshaimase!",
            english: "Welcome!",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Hello, I'd like to order please",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "こんにちは、注文をお願いします",
                romaji: "Konnichiwa, chūmon wo onegaishimasu",
                correct: true,
                explanation:
                    "Perfect! This is the polite way to say you'd like to order.",
              ),
              DialogueOption(
                japanese: "おはよう、食べたい",
                romaji: "Ohayō, tabetai",
                correct: false,
                explanation:
                    "おはよう is for morning greetings, and this is too casual for a restaurant.",
              ),
              DialogueOption(
                japanese: "すみません、メニューください",
                romaji: "Sumimasen, menyū kudasai",
                correct: true,
                explanation: "Also good! This asks for the menu politely.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Waiter",
            japanese: "何になさいますか?",
            romaji: "Nani ni nasaimasu ka?",
            english: "What would you like?",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "I'll have ramen please",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "ラーメンをください",
                romaji: "Rāmen wo kudasai",
                correct: true,
                explanation: "Perfect! をください is the standard way to order.",
              ),
              DialogueOption(
                japanese: "ラーメンが欲しい",
                romaji: "Rāmen ga hoshii",
                correct: false,
                explanation:
                    "Too casual for a restaurant setting. Use ください instead.",
              ),
              DialogueOption(
                japanese: "ラーメンをお願いします",
                romaji: "Rāmen wo onegaishimasu",
                correct: true,
                explanation: "Excellent! Very polite way to order.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Waiter",
            japanese: "かしこまりました",
            romaji: "Kashikomarimashita",
            english: "Certainly, sir/madam",
            isUser: false,
          ),
        ],
      ),
      Scenario(
        id: 2,
        title: "Shopping",
        icon: Icons.shopping_cart,
        color: Colors.blue,
        situation: "You're buying something at a store",
        dialogue: [
          DialogueStep(
            speaker: "Clerk",
            japanese: "いらっしゃいませ",
            romaji: "Irasshaimase",
            english: "Welcome to our store",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Excuse me, how much is this?",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "すみません、これはいくらですか?",
                romaji: "Sumimasen, kore wa ikura desu ka?",
                correct: true,
                explanation: "Perfect! いくら means 'how much' for prices.",
              ),
              DialogueOption(
                japanese: "これはなんですか?",
                romaji: "Kore wa nan desu ka?",
                correct: false,
                explanation: "This asks 'what is this?' not 'how much?'",
              ),
              DialogueOption(
                japanese: "すみません、値段を教えてください",
                romaji: "Sumimasen, nedan wo oshiete kudasai",
                correct: true,
                explanation:
                    "Also correct! This asks them to tell you the price.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Clerk",
            japanese: "千円です",
            romaji: "Sen'en desu",
            english: "It's 1000 yen",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "I'll take it",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "これをください",
                romaji: "Kore wo kudasai",
                correct: true,
                explanation:
                    "Perfect! The standard way to say 'I'll take this.'",
              ),
              DialogueOption(
                japanese: "これが欲しい",
                romaji: "Kore ga hoshii",
                correct: false,
                explanation: "Too casual for a store. Use ください for shopping.",
              ),
              DialogueOption(
                japanese: "これをお願いします",
                romaji: "Kore wo onegaishimasu",
                correct: true,
                explanation: "Excellent! Very polite way to make a purchase.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Clerk",
            japanese: "ありがとうございます",
            romaji: "Arigatō gozaimasu",
            english: "Thank you very much",
            isUser: false,
          ),
        ],
      ),
      Scenario(
        id: 3,
        title: "Asking Directions",
        icon: Icons.map,
        color: Colors.green,
        situation: "You're lost and need to ask for directions",
        dialogue: [
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Excuse me",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "すみません",
                romaji: "Sumimasen",
                correct: true,
                explanation:
                    "Perfect! すみません is used to get someone's attention politely.",
              ),
              DialogueOption(
                japanese: "ちょっと",
                romaji: "Chotto",
                correct: false,
                explanation: "Too casual for strangers. Use すみません instead.",
              ),
              DialogueOption(
                japanese: "失礼します",
                romaji: "Shitsurei shimasu",
                correct: true,
                explanation: "Also correct! A polite way to approach someone.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Stranger",
            japanese: "はい、何でしょうか?",
            romaji: "Hai, nan deshō ka?",
            english: "Yes, what is it?",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Where is the station?",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "駅はどこですか?",
                romaji: "Eki wa doko desu ka?",
                correct: true,
                explanation:
                    "Perfect! どこ means 'where' - this is the standard way to ask.",
              ),
              DialogueOption(
                japanese: "駅はいくらですか?",
                romaji: "Eki wa ikura desu ka?",
                correct: false,
                explanation:
                    "This asks 'how much is the station?' Use どこ for 'where.'",
              ),
              DialogueOption(
                japanese: "駅に行きたいです",
                romaji: "Eki ni ikitai desu",
                correct: true,
                explanation:
                    "Good! This says 'I want to go to the station' - implies asking for directions.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "Stranger",
            japanese: "まっすぐ行って、右に曲がってください",
            romaji: "Massugu itte, migi ni magatte kudasai",
            english: "Go straight, then turn right",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Thank you very much",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "ありがとうございます",
                romaji: "Arigatō gozaimasu",
                correct: true,
                explanation:
                    "Perfect! The polite way to thank someone you don't know.",
              ),
              DialogueOption(
                japanese: "ありがとう",
                romaji: "Arigatō",
                correct: false,
                explanation:
                    "Too casual for strangers. Add ございます for politeness.",
              ),
              DialogueOption(
                japanese: "どうもありがとうございます",
                romaji: "Dōmo arigatō gozaimasu",
                correct: true,
                explanation:
                    "Excellent! どうも adds extra emphasis to your thanks.",
              ),
            ],
          ),
        ],
      ),
      Scenario(
        id: 4,
        title: "Meeting Someone",
        icon: Icons.people,
        color: Colors.pink,
        situation: "You're introducing yourself to a new person",
        dialogue: [
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Nice to meet you",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "はじめまして",
                romaji: "Hajimemashite",
                correct: true,
                explanation:
                    "Perfect! This is the standard greeting when meeting someone for the first time.",
              ),
              DialogueOption(
                japanese: "こんにちは",
                romaji: "Konnichiwa",
                correct: false,
                explanation:
                    "This is 'hello' but not for first meetings. Use はじめまして.",
              ),
              DialogueOption(
                japanese: "お会いできて嬉しいです",
                romaji: "O-ai dekite ureshii desu",
                correct: true,
                explanation:
                    "Excellent! This means 'I'm happy to meet you' - very polite.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "New Person",
            japanese: "はじめまして",
            romaji: "Hajimemashite",
            english: "Nice to meet you too",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "I am Maria",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "私はマリアです",
                romaji: "Watashi wa Maria desu",
                correct: true,
                explanation:
                    "Perfect! This is the standard way to introduce your name.",
              ),
              DialogueOption(
                japanese: "マリアです",
                romaji: "Maria desu",
                correct: true,
                explanation:
                    "Also correct! You can drop 私は in casual introductions.",
              ),
              DialogueOption(
                japanese: "私の名前はマリア",
                romaji: "Watashi no namae wa Maria",
                correct: false,
                explanation: "Missing です at the end. Should be 私の名前はマリアです.",
              ),
            ],
          ),
          DialogueStep(
            speaker: "New Person",
            japanese: "私は田中です。よろしくお願いします",
            romaji: "Watashi wa Tanaka desu. Yoroshiku onegaishimasu",
            english: "I'm Tanaka. Please treat me kindly",
            isUser: false,
          ),
          DialogueStep(
            speaker: "You",
            japanese: "",
            romaji: "",
            english: "Please treat me kindly too",
            isUser: true,
            options: [
              DialogueOption(
                japanese: "こちらこそよろしくお願いします",
                romaji: "Kochira koso yoroshiku onegaishimasu",
                correct: true,
                explanation:
                    "Perfect! こちらこそ means 'likewise' - this is the proper response.",
              ),
              DialogueOption(
                japanese: "ありがとうございます",
                romaji: "Arigatō gozaimasu",
                correct: false,
                explanation:
                    "This is 'thank you' but doesn't properly respond to よろしく.",
              ),
              DialogueOption(
                japanese: "よろしくお願いします",
                romaji: "Yoroshiku onegaishimasu",
                correct: true,
                explanation:
                    "Good! Though adding こちらこそ is more natural as a response.",
              ),
            ],
          ),
        ],
      ),
    ];
  }
}

// Screens
class ScenarioListScreen extends StatefulWidget {
  const ScenarioListScreen({super.key});

  @override
  State<ScenarioListScreen> createState() => _ScenarioListScreenState();
}

class _ScenarioListScreenState extends State<ScenarioListScreen>
    with TickerProviderStateMixin {
  late AnimationController _sakuraController;
  late AnimationController _logoController;
  late List<Animation<double>> _letterAnimations;
  List<SakuraPetal> petals = [];
  final int petalCount = 25;
  final String _logoText = "LINGUA LEARN";

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _initSakura();
  }

  void _initAnimations() {
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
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

  @override
  void dispose() {
    _logoController.dispose();
    _sakuraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scenarios = ScenariosData.getScenarios();

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFB71C1C),
                  Color.fromARGB(255, 255, 217, 0),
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
          SafeArea(
            child: Column(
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
                          'Japanese Conversation Scenarios',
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
                      const SizedBox(height: 8),
                      CustomText(
                        'Practice real-life conversations',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Scenario cards
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    itemCount: scenarios.length,
                    itemBuilder: (context, index) {
                      final scenario = scenarios[index];
                      return ScenarioCard(scenario: scenario);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScenarioCard extends StatelessWidget {
  final Scenario scenario;

  const ScenarioCard({super.key, required this.scenario});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ScenarioScreen(scenario: scenario),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            scenario.color.withOpacity(0.3),
                            scenario.color.withOpacity(0.2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: scenario.color.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        scenario.icon,
                        color: scenario.color,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            scenario.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D1810),
                            ),
                          ),
                          const SizedBox(height: 4),
                          CustomText(
                            scenario.situation,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        scenario.color.withOpacity(0.2),
                        scenario.color.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomText(
                    '${scenario.dialogue.where((d) => d.isUser).length} interactions',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: scenario.color.withOpacity(0.9),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ScenarioScreen extends StatefulWidget {
  final Scenario scenario;

  const ScenarioScreen({super.key, required this.scenario});

  @override
  State<ScenarioScreen> createState() => _ScenarioScreenState();
}

class _ScenarioScreenState extends State<ScenarioScreen>
    with TickerProviderStateMixin {
  int currentStep = 0;
  int? selectedOption;
  bool showFeedback = false;
  int score = 0;
  bool completed = false;
  FlutterTts flutterTts = FlutterTts();

  late AnimationController _sakuraController;
  late AnimationController _fadeController;
  List<SakuraPetal> petals = [];
  final int petalCount = 20;

  @override
  void initState() {
    super.initState();
    _initTts();
    _initAnimations();
    _initSakura();
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("ja-JP");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setPitch(1.0);
  }

  void _initAnimations() {
    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  void _initSakura() {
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

  Future<void> _speak(String text) async {
    await flutterTts.speak(text);
  }

  void _handleOptionSelect(DialogueOption option, int index) {
    setState(() {
      selectedOption = index;
      showFeedback = true;
      if (option.correct) {
        score++;
      }
    });
  }

  void _handleNext() {
    if (currentStep < widget.scenario.dialogue.length - 1) {
      setState(() {
        currentStep++;
        selectedOption = null;
        showFeedback = false;
      });
      _fadeController.forward(from: 0.0);
    } else {
      setState(() {
        completed = true;
      });
    }
  }

  void _handleRestart() {
    setState(() {
      currentStep = 0;
      selectedOption = null;
      showFeedback = false;
      score = 0;
      completed = false;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    _sakuraController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (completed) {
      return _buildCompletionScreen();
    }

    final currentDialogue = widget.scenario.dialogue[currentStep];

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFB71C1C),
                  Color.fromARGB(255, 255, 217, 0),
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
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: currentDialogue.isUser
                        ? _buildUserTurn(currentDialogue)
                        : _buildNpcTurn(currentDialogue),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final totalSteps = widget.scenario.dialogue.length;
    final totalQuestions =
        widget.scenario.dialogue.where((d) => d.isUser).length;

    return Container(
      padding: const EdgeInsets.all(20),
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
                    // Stop TTS before navigating back
                    flutterTts.stop();
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF2D1810),
                    size: 24,
                  ),
                  tooltip: 'Back',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      widget.scenario.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            offset: Offset(1, 1),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    CustomText(
                      'Step ${currentStep + 1} / $totalSteps',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.95),
                  Colors.white.withOpacity(0.85),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CustomText(
                      'Progress',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF2D1810),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B00), Color(0xFFFFAE00)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CustomText(
                        'Score: $score / $totalQuestions',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: (currentStep + 1) / totalSteps,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFB71C1C),
                    ),
                    minHeight: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNpcTurn(DialogueStep dialogue) {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.grey.shade300,
                      Colors.grey.shade200,
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: CustomText(
                    '👤',
                    style: TextStyle(fontSize: 28),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.scenario.color.withOpacity(0.3),
                            widget.scenario.color.withOpacity(0.2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CustomText(
                        dialogue.speaker,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: widget.scenario.color.withOpacity(0.9),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.grey.shade100,
                            Colors.grey.shade50,
                          ],
                        ),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(20),
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomText(
                                  dialogue.japanese,
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D1810),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.red.shade400,
                                      Colors.red.shade500,
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.red.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.volume_up,
                                      color: Colors.white),
                                  onPressed: () => _speak(dialogue.japanese),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: CustomText(
                              dialogue.romaji,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          CustomText(
                            dialogue.english,
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B00), Color(0xFFFFAE00)],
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
              child: ElevatedButton(
                onPressed: _handleNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      'Continue',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserTurn(DialogueStep dialogue) {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  widget.scenario.color.withOpacity(0.3),
                  widget.scenario.color.withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: widget.scenario.color.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person,
                  color: widget.scenario.color.withOpacity(0.9),
                  size: 20,
                ),
                const SizedBox(width: 8),
                CustomText(
                  'Your Turn!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: widget.scenario.color.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade50,
                  Colors.purple.shade50,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.translate,
                  color: Colors.blue.shade700,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomText(
                    dialogue.english,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ...dialogue.options!.asMap().entries.map((entry) {
            final index = entry.key;
            final option = entry.value;
            return _buildOptionCard(option, index);
          }),
          if (showFeedback) ...[
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B00), Color(0xFFFFAE00)],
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
              child: ElevatedButton(
                onPressed: _handleNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      'Continue',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOptionCard(DialogueOption option, int index) {
    final isSelected = selectedOption == index;
    final showAsCorrect = showFeedback && option.correct;
    final showAsIncorrect = showFeedback && isSelected && !option.correct;

    Color borderColor = Colors.grey.shade300;
    Color backgroundColor = Colors.white;
    Color textColor = const Color(0xFF2D1810);

    if (showAsCorrect) {
      borderColor = Colors.green.shade400;
      backgroundColor = Colors.green.shade50;
    } else if (showAsIncorrect) {
      borderColor = Colors.red.shade400;
      backgroundColor = Colors.red.shade50;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            backgroundColor,
            backgroundColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: showFeedback ? null : () => _handleOptionSelect(option, index),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CustomText(
                                  option.japanese,
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      widget.scenario.color.withOpacity(0.7),
                                      widget.scenario.color.withOpacity(0.5),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.volume_up,
                                      color: Colors.white, size: 20),
                                  onPressed: () => _speak(option.japanese),
                                  iconSize: 20,
                                  padding: const EdgeInsets.all(8),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: CustomText(
                              option.romaji,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (showFeedback && (isSelected || option.correct))
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: option.correct
                              ? Colors.green.shade100
                              : Colors.red.shade100,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          option.correct ? Icons.check_circle : Icons.cancel,
                          color: option.correct ? Colors.green : Colors.red,
                          size: 28,
                        ),
                      ),
                  ],
                ),
                if (showFeedback && (isSelected || option.correct)) ...[
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: option.correct
                            ? [
                                Colors.green.shade100,
                                Colors.green.shade50,
                              ]
                            : [
                                Colors.red.shade100,
                                Colors.red.shade50,
                              ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: option.correct
                            ? Colors.green.shade300
                            : Colors.red.shade300,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          option.correct ? Icons.lightbulb : Icons.info_outline,
                          color: option.correct ? Colors.green : Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomText(
                            option.explanation,
                            style: TextStyle(
                              fontSize: 14,
                              color: option.correct
                                  ? Colors.green.shade900
                                  : Colors.red.shade900,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionScreen() {
    final totalQuestions =
        widget.scenario.dialogue.where((d) => d.isUser).length;
    final percentage = ((score / totalQuestions) * 100).round();

    String message;
    String emoji;
    Color color;

    if (percentage >= 80) {
      message = '素晴らしい!(Subarashii!)\nExcellent work!';
      emoji = '🎉';
      color = Colors.green;
    } else if (percentage >= 60) {
      message = 'よくできました!(Yoku dekimashita!)\nWell done!';
      emoji = '👍';
      color = Colors.blue;
    } else {
      message = '頑張りましょう!(Ganbarimashō!)\nKeep practicing!';
      emoji = '📚';
      color = Colors.orange;
    }

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFB71C1C),
                  Color.fromARGB(255, 255, 217, 0),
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
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.95),
                        Colors.white.withOpacity(0.85),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                color.withOpacity(0.3),
                                color.withOpacity(0.2),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: color.withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: CustomText(
                              emoji,
                              style: const TextStyle(fontSize: 52),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6B00), Color(0xFFFFAE00)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const CustomText(
                            'Scenario Complete!',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade100,
                                Colors.grey.shade50,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.star, color: color, size: 28),
                                  const SizedBox(width: 8),
                                  CustomText(
                                    'You scored $score out of $totalQuestions',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2D1810),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      color.withOpacity(0.3),
                                      color.withOpacity(0.2),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: CustomText(
                                  '$percentage%',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                color.withOpacity(0.2),
                                color.withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: color.withOpacity(0.3)),
                            boxShadow: [
                              BoxShadow(
                                color: color.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: CustomText(
                            message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: color,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.blue.shade400,
                                      Colors.blue.shade500,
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
                                  onPressed: _handleRestart,
                                  icon: const Icon(Icons.refresh,
                                      color: Colors.white),
                                  label: const CustomText(
                                    'Try Again',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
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
                                      Colors.grey.shade600,
                                      Colors.grey.shade700,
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
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.home,
                                      color: Colors.white),
                                  label: const CustomText(
                                    'Back',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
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
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
