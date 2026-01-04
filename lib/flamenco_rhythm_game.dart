import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';
import 'package:lingua/custom_text.dart';

class FlamencoRhythmGame extends StatefulWidget {
  const FlamencoRhythmGame({super.key});

  @override
  State<FlamencoRhythmGame> createState() => _FlamencoRhythmGameState();
}

class _FlamencoRhythmGameState extends State<FlamencoRhythmGame>
    with TickerProviderStateMixin {
  int score = 0;
  int combo = 0;
  int highestCombo = 0;
  bool gameStarted = false;
  bool gameOver = false;
  List<Note> notes = [];
  Timer? noteSpawner;
  Timer? gameTimer;
  late AnimationController _dancerController;
  int timeLeft = 60; // 60 second game
  final int totalStrings = 4;
  double noteSpeed = 3.0;
  int level = 1;

  @override
  void initState() {
    super.initState();
    _dancerController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
  }

  @override
  void dispose() {
    noteSpawner?.cancel();
    gameTimer?.cancel();
    _dancerController.dispose();
    super.dispose();
  }

  void startGame() {
    setState(() {
      gameStarted = true;
      gameOver = false;
      score = 0;
      combo = 0;
      highestCombo = 0;
      timeLeft = 60;
      notes.clear();
      level = 1;
      noteSpeed = 3.0;
    });

    // Spawn notes periodically
    noteSpawner = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (mounted && !gameOver) {
        setState(() {
          notes.add(Note(
            stringIndex: math.Random().nextInt(totalStrings),
            speed: noteSpeed,
          ));
        });
      }
    });

    // Game timer countdown
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          timeLeft--;
          if (timeLeft <= 0) {
            endGame();
          }
          // Increase difficulty every 15 seconds
          if (timeLeft % 15 == 0 && timeLeft > 0) {
            level++;
            noteSpeed += 0.5;
          }
        });
      }
    });

    // Update notes position
    Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (mounted && !gameOver) {
        setState(() {
          for (var note in notes) {
            note.y += note.speed;
          }
          // Remove notes that went off screen (missed)
          notes.removeWhere((note) {
            if (note.y > MediaQuery.of(context).size.height) {
              combo = 0; // Reset combo on miss
              return true;
            }
            return false;
          });
        });
      } else {
        timer.cancel();
      }
    });
  }

  void endGame() {
    setState(() {
      gameOver = true;
      gameStarted = false;
    });
    noteSpawner?.cancel();
    gameTimer?.cancel();
  }

  void hitString(int stringIndex) {
    if (!gameStarted || gameOver) return;

    bool hit = false;
    final screenHeight = MediaQuery.of(context).size.height;
    final hitZoneStart = screenHeight * 0.7;
    final hitZoneEnd = screenHeight * 0.85;

    setState(() {
      // Check if any note is in the hit zone for this string
      for (int i = 0; i < notes.length; i++) {
        if (notes[i].stringIndex == stringIndex &&
            notes[i].y >= hitZoneStart &&
            notes[i].y <= hitZoneEnd) {
          // Calculate accuracy bonus
          final hitZoneCenter = (hitZoneStart + hitZoneEnd) / 2;
          final accuracy = 1 - (notes[i].y - hitZoneCenter).abs() / (hitZoneEnd - hitZoneStart);
          final basePoints = 10;
          final accuracyBonus = (accuracy * 5).round();
          final comboBonus = (combo * 2);
          
          score += basePoints + accuracyBonus + comboBonus;
          combo++;
          if (combo > highestCombo) {
            highestCombo = combo;
          }
          
          notes.removeAt(i);
          hit = true;
          
          // Trigger dancer animation
          _dancerController.forward(from: 0);
          break;
        }
      }

      if (!hit) {
        combo = 0; // Reset combo on miss
      }
    });
  }

  Color getStringColor(int index) {
    final colors = [
      Color(0xFFE53935), // Red
      Color(0xFFFFA726), // Orange
      Color(0xFFFFEB3B), // Yellow
      Color(0xFF66BB6A), // Green
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1B5E20),
              Color(0xFF2E7D32),
              Color(0xFF1B5E20),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Background dancer animation
              Positioned(
                bottom: 20,
                left: screenWidth / 2 - 40,
                child: AnimatedBuilder(
                  animation: _dancerController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + (_dancerController.value * 0.2),
                      child: Transform.rotate(
                        angle: math.sin(_dancerController.value * math.pi) * 0.1,
                        child: const CustomText(
                          '💃',
                          style: TextStyle(fontSize: 80),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Guitar strings
              if (gameStarted && !gameOver)
                ...List.generate(totalStrings, (index) {
                  final stringX = (screenWidth / (totalStrings + 1)) * (index + 1);
                  return Positioned(
                    left: stringX - 2,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            getStringColor(index).withOpacity(0.3),
                            getStringColor(index).withOpacity(0.6),
                            getStringColor(index),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

              // Falling notes
              if (gameStarted && !gameOver)
                ...notes.map((note) {
                  final stringX = (screenWidth / (totalStrings + 1)) * (note.stringIndex + 1);
                  return Positioned(
                    left: stringX - 20,
                    top: note.y,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: getStringColor(note.stringIndex),
                        boxShadow: [
                          BoxShadow(
                            color: getStringColor(note.stringIndex).withOpacity(0.6),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: CustomText(
                          '♪',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }),

              // Hit zone indicator
              if (gameStarted && !gameOver)
                Positioned(
                  top: screenHeight * 0.7,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: screenHeight * 0.15,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.white.withOpacity(0.5), width: 2),
                        bottom: BorderSide(color: Colors.white.withOpacity(0.5), width: 2),
                      ),
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                ),

              // String tap buttons
              if (gameStarted && !gameOver)
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(totalStrings, (index) {
                      return GestureDetector(
                        onTap: () => hitString(index),
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: getStringColor(index).withOpacity(0.3),
                            border: Border.all(
                              color: getStringColor(index),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: getStringColor(index).withOpacity(0.5),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Center(
                            child: CustomText(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: getStringColor(index),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

              // Score and info display
              if (gameStarted && !gameOver)
                Positioned(
                  top: 20,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            'Score: $score',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black54,
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          CustomText(
                            'Combo: ${combo}x',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: combo > 0 ? Color(0xFFFFEB3B) : Colors.white70,
                              shadows: const [
                                Shadow(
                                  color: Colors.black54,
                                  offset: Offset(1, 1),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          CustomText(
                            'Time: $timeLeft',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: timeLeft <= 10 ? Colors.red : Colors.white,
                              shadows: const [
                                Shadow(
                                  color: Colors.black54,
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          CustomText(
                            'Level: $level',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white70,
                              shadows: [
                                Shadow(
                                  color: Colors.black54,
                                  offset: Offset(1, 1),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              // Start screen
              if (!gameStarted && !gameOver)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CustomText(
                        '🎸',
                        style: TextStyle(fontSize: 100),
                      ),
                      const SizedBox(height: 20),
                      const CustomText(
                        'Flamenco Rhythm',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(3, 3),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      Container(
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.symmetric(horizontal: 40),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                        ),
                        child: const Column(
                          children: [
                            CustomText(
                              'How to Play:',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            CustomText(
                              '• Tap the buttons when notes\n  reach the hit zone',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                            CustomText(
                              '• Build combos for bonus points',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                            CustomText(
                              '• Score as high as you can\n  in 60 seconds!',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: startGame,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFE53935),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const CustomText(
                          '¡EMPEZAR!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Game over screen
              if (gameOver)
                Container(
                  color: Colors.black.withOpacity(0.8),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          '¡Olé!',
                          style: TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFEB3B),
                            shadows: [
                              Shadow(
                                color: Colors.black87,
                                offset: Offset(3, 3),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        Container(
                          padding: const EdgeInsets.all(30),
                          margin: const EdgeInsets.symmetric(horizontal: 40),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                          ),
                          child: Column(
                            children: [
                              CustomText(
                                'Final Score: $score',
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 15),
                              CustomText(
                                'Highest Combo: ${highestCombo}x',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFEB3B),
                                ),
                              ),
                              const SizedBox(height: 10),
                              CustomText(
                                'Level Reached: $level',
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: startGame,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFE53935),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 18,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const CustomText(
                                'Play Again',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF66BB6A),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 18,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const CustomText(
                                'Exit',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

              // Back button
              Positioned(
                top: 10,
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Note {
  final int stringIndex;
  final double speed;
  double y;

  Note({
    required this.stringIndex,
    required this.speed,
    this.y = 0,
  });
}