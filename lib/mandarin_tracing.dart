import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

void main() {
  runApp(MandarinTracingApp());
}

class MandarinTracingApp extends StatelessWidget {
  const MandarinTracingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mandarin Character Tracing',
      theme: ThemeData(primarySwatch: Colors.orange, fontFamily: 'NotoSansSC'),
      home: TracingHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CharacterData {
  final String char;
  final String pinyin;
  final String meaning;
  final int strokes;

  CharacterData({
    required this.char,
    required this.pinyin,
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
  String currentLevel = 'basic';
  String currentCategory = 'numbers';
  int currentCharacterIndex = 0;
  List<Offset> drawingPoints = [];
  bool isDrawing = false;
  
  // Feedback state
  bool showFeedback = false;
  bool isCorrectTrace = false;
  String feedbackMessage = '';

  // Animation controllers
  late AnimationController _logoController;
  late AnimationController _lanternController;
  late AnimationController _feedbackController;
  late AnimationController _shakeController;
  late Animation<double> _glowAnimation;
  late Animation<double> _shakeAnimation;
  late List<Animation<double>> _letterAnimations;
  List<ChineseLantern> lanterns = [];
  final int lanternCount = 12;
  final String _logoText = "MANDARIN TRACING";

  final Map<String, Map<String, List<CharacterData>>> characterData = {
    'basic': {
      'numbers': [
        CharacterData(char: '一', pinyin: 'yī', meaning: 'one', strokes: 1),
        CharacterData(char: '二', pinyin: 'èr', meaning: 'two', strokes: 2),
        CharacterData(char: '三', pinyin: 'sān', meaning: 'three', strokes: 3),
        CharacterData(char: '四', pinyin: 'sì', meaning: 'four', strokes: 5),
        CharacterData(char: '五', pinyin: 'wǔ', meaning: 'five', strokes: 4),
        CharacterData(char: '六', pinyin: 'liù', meaning: 'six', strokes: 4),
        CharacterData(char: '七', pinyin: 'qī', meaning: 'seven', strokes: 2),
        CharacterData(char: '八', pinyin: 'bā', meaning: 'eight', strokes: 2),
        CharacterData(char: '九', pinyin: 'jiǔ', meaning: 'nine', strokes: 2),
        CharacterData(char: '十', pinyin: 'shí', meaning: 'ten', strokes: 2),
      ],
      'people': [
        CharacterData(char: '人', pinyin: 'rén', meaning: 'person', strokes: 2),
        CharacterData(char: '大', pinyin: 'dà', meaning: 'big', strokes: 3),
        CharacterData(char: '小', pinyin: 'xiǎo', meaning: 'small', strokes: 3),
        CharacterData(char: '男', pinyin: 'nán', meaning: 'male', strokes: 7),
        CharacterData(char: '女', pinyin: 'nǚ', meaning: 'female', strokes: 3),
      ],
      'family': [
        CharacterData(char: '爸', pinyin: 'bà', meaning: 'father', strokes: 8),
        CharacterData(char: '妈', pinyin: 'mā', meaning: 'mother', strokes: 6),
        CharacterData(
            char: '哥', pinyin: 'gē', meaning: 'older brother', strokes: 10),
        CharacterData(
            char: '姐', pinyin: 'jiě', meaning: 'older sister', strokes: 8),
        CharacterData(
            char: '弟', pinyin: 'dì', meaning: 'younger brother', strokes: 7),
      ],
      'nature': [
        CharacterData(char: '日', pinyin: 'rì', meaning: 'sun/day', strokes: 4),
        CharacterData(
            char: '月', pinyin: 'yuè', meaning: 'moon/month', strokes: 4),
        CharacterData(char: '火', pinyin: 'huǒ', meaning: 'fire', strokes: 4),
        CharacterData(char: '水', pinyin: 'shuǐ', meaning: 'water', strokes: 4),
        CharacterData(
            char: '木', pinyin: 'mù', meaning: 'wood/tree', strokes: 4),
      ],
      'directions': [
        CharacterData(
            char: '上', pinyin: 'shàng', meaning: 'up/above', strokes: 3),
        CharacterData(
            char: '下', pinyin: 'xià', meaning: 'down/below', strokes: 3),
        CharacterData(char: '左', pinyin: 'zuǒ', meaning: 'left', strokes: 5),
        CharacterData(char: '右', pinyin: 'yòu', meaning: 'right', strokes: 5),
        CharacterData(
            char: '中', pinyin: 'zhōng', meaning: 'middle/center', strokes: 4),
      ],
    },
    'intermediate': {
      'numbers': [
        CharacterData(char: '百', pinyin: 'bǎi', meaning: 'hundred', strokes: 6),
        CharacterData(
            char: '千', pinyin: 'qiān', meaning: 'thousand', strokes: 3),
        CharacterData(
            char: '万', pinyin: 'wàn', meaning: 'ten thousand', strokes: 3),
        CharacterData(char: '零', pinyin: 'líng', meaning: 'zero', strokes: 13),
        CharacterData(char: '半', pinyin: 'bàn', meaning: 'half', strokes: 5),
      ],
      'people': [
        CharacterData(char: '老', pinyin: 'lǎo', meaning: 'old', strokes: 6),
        CharacterData(
            char: '少', pinyin: 'shǎo', meaning: 'young/few', strokes: 4),
        CharacterData(char: '朋', pinyin: 'péng', meaning: 'friend', strokes: 8),
        CharacterData(char: '友', pinyin: 'yǒu', meaning: 'friend', strokes: 4),
        CharacterData(char: '师', pinyin: 'shī', meaning: 'teacher', strokes: 6),
      ],
      'family': [
        CharacterData(
            char: '爷', pinyin: 'yé', meaning: 'grandfather', strokes: 6),
        CharacterData(
            char: '奶', pinyin: 'nǎi', meaning: 'grandmother', strokes: 5),
        CharacterData(
            char: '儿', pinyin: 'ér', meaning: 'son/child', strokes: 2),
        CharacterData(
            char: '孙', pinyin: 'sūn', meaning: 'grandchild', strokes: 6),
        CharacterData(
            char: '家', pinyin: 'jiā', meaning: 'family/home', strokes: 10),
      ],
      'nature': [
        CharacterData(
            char: '山', pinyin: 'shān', meaning: 'mountain', strokes: 3),
        CharacterData(char: '川', pinyin: 'chuān', meaning: 'river', strokes: 3),
        CharacterData(char: '田', pinyin: 'tián', meaning: 'field', strokes: 5),
        CharacterData(
            char: '土', pinyin: 'tǔ', meaning: 'earth/soil', strokes: 3),
        CharacterData(char: '石', pinyin: 'shí', meaning: 'stone', strokes: 5),
      ],
      'directions': [
        CharacterData(char: '东', pinyin: 'dōng', meaning: 'east', strokes: 5),
        CharacterData(char: '西', pinyin: 'xī', meaning: 'west', strokes: 6),
        CharacterData(char: '南', pinyin: 'nán', meaning: 'south', strokes: 9),
        CharacterData(char: '北', pinyin: 'běi', meaning: 'north', strokes: 5),
        CharacterData(char: '前', pinyin: 'qián', meaning: 'front', strokes: 9),
      ],
    },
    'advanced': {
      'numbers': [
        CharacterData(
            char: '第', pinyin: 'dì', meaning: 'ordinal prefix', strokes: 11),
        CharacterData(
            char: '双', pinyin: 'shuāng', meaning: 'pair/double', strokes: 4),
        CharacterData(char: '单', pinyin: 'dān', meaning: 'single', strokes: 8),
        CharacterData(
            char: '倍', pinyin: 'bèi', meaning: 'times/fold', strokes: 10),
        CharacterData(char: '数', pinyin: 'shù', meaning: 'number', strokes: 13),
      ],
      'people': [
        CharacterData(char: '客', pinyin: 'kè', meaning: 'guest', strokes: 9),
        CharacterData(
            char: '主', pinyin: 'zhǔ', meaning: 'host/master', strokes: 5),
        CharacterData(
            char: '伴', pinyin: 'bàn', meaning: 'companion', strokes: 7),
        CharacterData(char: '伙', pinyin: 'huǒ', meaning: 'partner', strokes: 6),
        CharacterData(char: '员', pinyin: 'yuán', meaning: 'member', strokes: 7),
      ],
      'family': [
        CharacterData(
            char: '婚', pinyin: 'hūn', meaning: 'marriage', strokes: 11),
        CharacterData(
            char: '亲', pinyin: 'qīn', meaning: 'relative/親', strokes: 9),
        CharacterData(
            char: '嫂', pinyin: 'sǎo', meaning: 'sister-in-law', strokes: 13),
        CharacterData(char: '姨', pinyin: 'yí', meaning: 'aunt', strokes: 9),
        CharacterData(char: '舅', pinyin: 'jiù', meaning: 'uncle', strokes: 13),
      ],
      'nature': [
        CharacterData(char: '森', pinyin: 'sēn', meaning: 'forest', strokes: 12),
        CharacterData(char: '林', pinyin: 'lín', meaning: 'woods', strokes: 8),
        CharacterData(char: '海', pinyin: 'hǎi', meaning: 'sea', strokes: 10),
        CharacterData(char: '湖', pinyin: 'hú', meaning: 'lake', strokes: 12),
        CharacterData(char: '雨', pinyin: 'yǔ', meaning: 'rain', strokes: 8),
      ],
      'directions': [
        CharacterData(char: '里', pinyin: 'lǐ', meaning: 'inside', strokes: 7),
        CharacterData(char: '外', pinyin: 'wài', meaning: 'outside', strokes: 5),
        CharacterData(
            char: '边', pinyin: 'biān', meaning: 'side/edge', strokes: 5),
        CharacterData(char: '角', pinyin: 'jiǎo', meaning: 'corner', strokes: 7),
        CharacterData(char: '处', pinyin: 'chù', meaning: 'place', strokes: 5),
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

    _lanternController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    );

    _feedbackController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _glowAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _feedbackController, curve: Curves.easeInOut),
    );

    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );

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

    _letterAnimations = List.generate(_logoText.length, (index) {
      return Tween<double>(begin: 0, end: -10).animate(
        CurvedAnimation(
          parent: _logoController,
          curve: Interval(index * 0.05, 1.0, curve: Curves.elasticOut),
        ),
      );
    });

    _logoController.repeat(reverse: true);
    _lanternController.repeat();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _lanternController.dispose();
    _feedbackController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Map<String, String> get categoryLabels {
    return {
      'numbers': 'Numbers (数字)',
      'people': 'People (人物)',
      'family': 'Family (家庭)',
      'nature': 'Nature (自然)',
      'directions': 'Directions (方向)',
    };
  }

  Map<String, String> get levelLabels {
    return {
      'basic': 'Basic (基础)',
      'intermediate': 'Intermediate (中级)',
      'advanced': 'Advanced (高级)',
    };
  }

  CharacterData get currentCharacter {
    final characters = characterData[currentLevel]![currentCategory]!;
    if (currentCharacterIndex >= characters.length) {
      currentCharacterIndex = 0;
    }
    return characters[currentCharacterIndex];
  }

  List<CharacterData> get currentCharacters {
    return characterData[currentLevel]![currentCategory]!;
  }

  void setLevel(String level) {
    setState(() {
      currentLevel = level;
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
      showFeedback = false;
    });
  }

  void checkTracing() {
    if (drawingPoints.isEmpty) {
      return;
    }

    // Simple validation based on drawing coverage
    // In a real app, you'd use more sophisticated pattern matching
    final hasEnoughPoints = drawingPoints.length > 20;
    final coverage = _calculateCoverage();
    
    setState(() {
      isCorrectTrace = hasEnoughPoints && coverage > 0.3;
      showFeedback = true;
      
      if (isCorrectTrace) {
        feedbackMessage = '太好了! (Excellent!)';
        _feedbackController.forward(from: 0);
      } else {
        feedbackMessage = '再试一次 (Try Again)';
        _shakeController.forward(from: 0);
        _feedbackController.forward(from: 0);
      }
    });

    // Hide feedback after delay
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          showFeedback = false;
        });
      }
    });
  }

  double _calculateCoverage() {
    if (drawingPoints.isEmpty) return 0;
    
    // Calculate bounding box of drawn points
    double minX = double.infinity, minY = double.infinity;
    double maxX = -double.infinity, maxY = -double.infinity;
    
    for (var point in drawingPoints) {
      if (point != Offset.infinite) {
        minX = math.min(minX, point.dx);
        minY = math.min(minY, point.dy);
        maxX = math.max(maxX, point.dx);
        maxY = math.max(maxY, point.dy);
      }
    }
    
    if (minX == double.infinity) return 0;
    
    // Calculate coverage ratio
    final width = maxX - minX;
    final height = maxY - minY;
    final area = width * height;
    
    // Normalize against canvas size (approximate)
    return math.min(area / (300 * 300), 1.0);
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
                    fontSize: 20,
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
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFD700),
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
                colors: [Colors.orange[50]!, Colors.yellow[50]!],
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
                        color: Color(0xFFFF6B00),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close),
                      color: Color(0xFFFF6B00),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFFAE00).withOpacity(0.3),
                        Color(0xFFFFD700).withOpacity(0.3)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFFFAE00), width: 2),
                  ),
                  child: Column(
                    children: [
                      CustomText(
                        character.char,
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF6B00),
                          fontFamily: 'NotoSansSC',
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        '${character.pinyin} - ${character.meaning}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFFFF8C00),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        'Strokes: ${character.strokes}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFFF6B00),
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
                          'General Stroke Tips:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF6B00),
                          ),
                        ),
                        SizedBox(height: 15),
                        _buildTip('Write from top to bottom'),
                        _buildTip('Write from left to right'),
                        _buildTip('Horizontal strokes before vertical'),
                        _buildTip('Outside before inside'),
                        _buildTip('Center strokes before symmetrical sides'),
                        _buildTip('Enter the enclosure, then close it'),
                        _buildTip('Bottom stroke last'),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6B00),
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

  Widget _buildTip(String tip) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.yellow[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFFFAE00), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, color: Color(0xFFFF6B00), size: 20),
          SizedBox(width: 8),
          Expanded(
            child: CustomText(tip,
                style: TextStyle(fontSize: 14, color: Color(0xFFFF6B00))),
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
          // Background gradient - matching assessment screen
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
          SafeArea(
            child: Column(
              children: [
                // Header with back button
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(child: _buildAnimatedLogo()),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Title section
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const CustomText(
                        '描红',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFD700),
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      const CustomText(
                        'Character Tracing',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                // Main content in scrollable container
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.3), width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 0,
                            blurRadius: 15,
                            offset: Offset(0, 8),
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
                SizedBox(height: 20),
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
        ...levelLabels.entries
            .map((entry) => _buildLevelButton(entry.value, entry.key)),
        _buildCategoryDropdown(),
        _buildActionButton('Clear', clearCanvas, Icons.clear),
        _buildActionButton('Check', checkTracing, Icons.check_circle_outline),
        _buildActionButton('Stroke Tips', showStrokeOrder, Icons.help_outline),
      ],
    );
  }

  Widget _buildLevelButton(String label, String value) {
    final isActive = currentLevel == value;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: isActive
            ? LinearGradient(colors: [Color(0xFFFFAE00), Color(0xFFFFE100)])
            : null,
        color: isActive ? null : Colors.white.withOpacity(0.2),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: () => setLevel(value),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: CustomText(
              label.toUpperCase(),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
                fontSize: 11,
                color: Colors.white,
              ),
            ),
          ),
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
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
      ),
      child: DropdownButton<String>(
        value: currentCategory,
        onChanged: (value) => setCategory(value!),
        underline: SizedBox(),
        dropdownColor: Color(0xFFFF8C00),
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
        iconEnabledColor: Colors.white,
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
          colors: [Color(0xFFFFAE00), Color(0xFFFFE100)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: Colors.white),
                SizedBox(width: 8),
                CustomText(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    fontSize: 11,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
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
              SizedBox(width: 20),
              Expanded(child: _buildCanvas()),
            ],
          );
        } else {
          return Column(
            children: [
              _buildCharacterDisplay(),
              SizedBox(height: 20),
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
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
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
              fontFamily: 'NotoSansSC',
              shadows: [
                Shadow(
                  color: Colors.black54,
                  offset: Offset(2, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          CustomText(
            character.pinyin,
            style: TextStyle(
              fontSize: 24,
              color: Color(0xFFFFD700),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          CustomText(
            character.meaning,
            style: TextStyle(fontSize: 16, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFAE00).withOpacity(0.3),
                  Color(0xFFFFE100).withOpacity(0.3)
                ],
              ),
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
                      'Stroke Count: ${character.strokes}',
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
                  'Trace the character in the canvas!',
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
    return AnimatedBuilder(
      animation: Listenable.merge([_feedbackController, _shakeController]),
      builder: (context, child) {
        double shake = 0;
        if (!isCorrectTrace && showFeedback) {
          shake = math.sin(_shakeAnimation.value * math.pi * 4) * 10;
        }
        
        return Transform.translate(
          offset: Offset(shake, 0),
          child: Container(
            height: 350,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Color(0xFFFFAE00), width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
                if (showFeedback)
                  BoxShadow(
                    color: (isCorrectTrace ? Colors.green : Colors.red)
                        .withOpacity(_glowAnimation.value * 0.6),
                    blurRadius: 30 * _glowAnimation.value,
                    spreadRadius: 10 * _glowAnimation.value,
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
                        color: Color(0xFFFFAE00).withOpacity(0.15),
                        fontFamily: 'NotoSansSC',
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
                  // Feedback overlay
                  if (showFeedback)
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        decoration: BoxDecoration(
                          color: (isCorrectTrace ? Colors.green : Colors.red)
                              .withOpacity(0.9 * _glowAnimation.value),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: (isCorrectTrace ? Colors.green : Colors.red)
                                  .withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isCorrectTrace ? Icons.check_circle : Icons.cancel,
                              color: Colors.white,
                              size: 50 * _glowAnimation.value,
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              feedbackMessage,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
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
                          colors: [Color(0xFFFFAE00), Color(0xFFFFE100)])
                      : null,
                  color: isActive ? null : Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: Colors.black26,
                            spreadRadius: 0,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: CustomText(
                    character.char,
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'NotoSansSC',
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
      showFeedback = false;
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

// Grid painter for canvas background
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Color(0xFFFFAE00).withOpacity(0.15)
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
      ..color = Color(0xFFFF6B00).withOpacity(0.3)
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
      ..color = Color(0xFFFF6B00)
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