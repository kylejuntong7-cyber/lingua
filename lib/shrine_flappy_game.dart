import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

// Add this file as: lib/shrine_flappy_game.dart

class ShrineFlappyGame extends StatefulWidget {
  const ShrineFlappyGame({super.key});

  @override
  State<ShrineFlappyGame> createState() => _ShrineFlappyGameState();
}

class _ShrineFlappyGameState extends State<ShrineFlappyGame>
    with TickerProviderStateMixin {
  // Game state
  bool gameStarted = false;
  bool gameOver = false;
  int score = 0;
  int highScore = 0;

  // Bird properties (in screen coordinates, not centered)
  double birdY = 0; // This will be in the center initially
  double birdVelocity = 0;
  double gravity = 0.25; // Much lighter gravity
  double jumpStrength = -6.5; // Gentler jump
  late AnimationController _birdController;

  // Shrine obstacles
  List<Shrine> shrines = [];
  Timer? gameTimer;
  double shrineSpeed = 2.0; // Starting shrine movement speed
  double baseSpeed = 2.0; // Base speed for resetting
  double speedIncrement = 0.05; // Speed increase per shrine passed

  // Screen dimensions
  double gameWidth = 0;
  double gameHeight = 0;

  // Bird dimensions
  final double birdRadius = 12; // Even smaller collision radius for much easier gameplay
  
  // Difficulty progression
  int shrinesPassed = 0;

  @override
  void initState() {
    super.initState();
    _birdController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    _birdController.dispose();
    super.dispose();
  }

  void startGame() {
    setState(() {
      gameStarted = true;
      gameOver = false;
      score = 0;
      birdY = 0; // Start in center
      birdVelocity = 0;
      shrines.clear();
      shrineSpeed = baseSpeed; // Reset speed
      shrinesPassed = 0; // Reset difficulty counter
    });

    // Generate first shrine after a delay
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted && gameStarted && !gameOver) {
        generateShrine();
      }
    });

    // Start game loop
    gameTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      updateGame();
    });
  }

  void updateGame() {
    if (gameOver || !gameStarted) {
      gameTimer?.cancel();
      return;
    }

    setState(() {
      // Update bird physics
      birdVelocity += gravity;
      birdY += birdVelocity;

      // Get absolute bird position on screen
      double absoluteBirdY = gameHeight / 2 + birdY;

      // Check if bird hit ceiling or fell below screen
      if (absoluteBirdY < 80 || absoluteBirdY > gameHeight) {
        endGame();
        return;
      }

      // Update shrines
      for (var shrine in shrines) {
        shrine.x -= shrineSpeed;

        // Check collision at the exact pillar edges (no extra margin)
        double shrineLeftEdge = shrine.x - 30; // Pillar width/2
        double shrineRightEdge = shrine.x + 30; // Pillar width/2
        double birdLeftEdge = gameWidth / 2 - birdRadius;
        double birdRightEdge = gameWidth / 2 + birdRadius;

        // Check if they overlap horizontally
        bool horizontalOverlap = birdRightEdge > shrineLeftEdge && 
                                 birdLeftEdge < shrineRightEdge;

        if (horizontalOverlap) {
          // Check vertical collision at exact gap boundaries
          double gapTop = shrine.topHeight;
          double gapBottom = shrine.topHeight + shrine.gapSize;

          // Bird hit the top shrine or bottom shrine (exact edges)
          if (absoluteBirdY - birdRadius < gapTop || 
              absoluteBirdY + birdRadius > gapBottom) {
            endGame();
            return;
          }
        }

        // Increase score when passing shrine center
        if (!shrine.scored && shrine.x < gameWidth / 2 - 40) {
          shrine.scored = true;
          score++;
          shrinesPassed++;
          
          // Gradually increase speed every shrine passed (caps at reasonable speed)
          if (shrineSpeed < 5.0) {
            shrineSpeed += speedIncrement;
          }
        }
      }

      // Remove off-screen shrines
      shrines.removeWhere((shrine) => shrine.x < -150);

      // Generate new shrines
      if (shrines.isEmpty || shrines.last.x < gameWidth - 300) {
        generateShrine();
      }
    });
  }

  void generateShrine() {
    // Difficulty progression: gap size decreases as player progresses
    // Start with large gap, gradually get smaller but never too tight
    double baseGapSize = 280;
    double minGapSize = 200; // Minimum gap - still generous
    
    // Reduce gap size based on shrines passed (slower progression)
    double gapReduction = (shrinesPassed * 3.0).clamp(0, baseGapSize - minGapSize);
    double gapSize = baseGapSize - gapReduction;
    
    // Add randomness: some shrines have wider gaps (30% chance)
    if (math.Random().nextDouble() < 0.3) {
      gapSize += 40; // Bonus wider gap
    }
    
    double minHeight = 120;
    double maxHeight = gameHeight - gapSize - 250;
    
    // Ensure valid height range
    if (maxHeight < minHeight) {
      maxHeight = minHeight + 50;
    }
    
    double topHeight = minHeight + math.Random().nextDouble() * (maxHeight - minHeight);

    shrines.add(Shrine(
      x: gameWidth + 50,
      topHeight: topHeight,
      gapSize: gapSize,
    ));
  }

  void endGame() {
    setState(() {
      gameOver = true;
      if (score > highScore) {
        highScore = score;
      }
    });
    gameTimer?.cancel();
  }

  void jump() {
    if (!gameStarted) {
      startGame();
      return;
    }

    if (gameOver) {
      return;
    }

    setState(() {
      birdVelocity = jumpStrength;
    });

    _birdController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          gameWidth = constraints.maxWidth;
          gameHeight = constraints.maxHeight;

          return GestureDetector(
            onTap: jump,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF87CEEB),
                    Color(0xFFE0F6FF),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  // Bird - positioned absolutely
                  Positioned(
                    left: gameWidth / 2 - 25,
                    top: gameHeight / 2 + birdY - 25,
                    child: Transform.rotate(
                      angle: (birdVelocity * 0.04).clamp(-0.5, 0.5),
                      child: const CustomText(
                        '🌸',
                        style: TextStyle(fontSize: 50),
                      ),
                    ),
                  ),

                  // Shrines - positioned absolutely
                  ...shrines.map((shrine) => _buildShrine(shrine)),

                  // Back button - matching Japanese screen style (on top of everything)
                  Positioned(
                    top: 40,
                    left: 16,
                    child: SafeArea(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.red.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.red.withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFFFF6B00),
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Score display - positioned in top right corner (on top of everything)
                  Positioned(
                    top: 50,
                    right: 20,
                    child: SafeArea(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.red.withOpacity(0.3),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CustomText(
                              'Score: $score',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFF6B00),
                              ),
                            ),
                            CustomText(
                              'Best: $highScore',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Start/Game Over overlay
                  if (!gameStarted || gameOver)
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.black.withOpacity(0.4),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          margin: const EdgeInsets.symmetric(horizontal: 24),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (!gameStarted) ...[
                                const CustomText(
                                  '⛩️',
                                  style: TextStyle(fontSize: 64),
                                ),
                                const SizedBox(height: 16),
                                const CustomText(
                                  'Shrine Flyer',
                                  style: TextStyle(
                                    fontSize: 48,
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
                                const SizedBox(height: 20),
                                const CustomText(
                                  'Tap anywhere to start!',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 32),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ),
                                  child: const CustomText(
                                    'Tap to flap and navigate\nthrough the shrines!',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ] else if (gameOver) ...[
                                const CustomText(
                                  'Game Over!',
                                  style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Colors.red,
                                        offset: Offset(2, 2),
                                        blurRadius: 8,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),
                                CustomText(
                                  'Final Score: $score',
                                  style: const TextStyle(
                                    fontSize: 32,
                                    color: Colors.white,
                                  ),
                                ),
                                if (score == highScore && score > 0)
                                  const Padding(
                                    padding: EdgeInsets.only(top: 8.0),
                                    child: CustomText(
                                      '🎉 New High Score! 🎉',
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: Color(0xFFFFE100),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                const SizedBox(height: 40),
                                // Buttons row
                                Row(
                                  children: [
                                    // Exit button
                                    Expanded(
                                      child: Container(
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.grey[700]!,
                                              Colors.grey[600]!,
                                              Colors.grey[500]!,
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.3),
                                              blurRadius: 15,
                                              offset: const Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          onPressed: () => Navigator.pop(context),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.transparent,
                                            shadowColor: Colors.transparent,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(30),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const CustomText(
                                                'EXIT',
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  letterSpacing: 1.2,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.close,
                                                  color: Colors.grey[700],
                                                  size: 20,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // Play Again button
                                    Expanded(
                                      child: Container(
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFF6B00),
                                              Color(0xFFFFAE00),
                                              Color(0xFFFFE100),
                                            ],
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.3),
                                              blurRadius: 15,
                                              offset: const Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          onPressed: startGame,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.transparent,
                                            shadowColor: Colors.transparent,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(30),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const CustomText(
                                                'PLAY',
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                  letterSpacing: 1.2,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.refresh,
                                                  color: Color(0xFFFF6B00),
                                                  size: 20,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShrine(Shrine shrine) {
    const double shrineWidth = 70;
    
    return Stack(
      children: [
        // Top shrine
        Positioned(
          left: shrine.x - shrineWidth / 2,
          top: 0,
          child: SizedBox(
            width: shrineWidth,
            height: shrine.topHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Shrine roof
                Container(
                  width: shrineWidth + 10,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.red[800],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
                // Shrine body
                Expanded(
                  child: Container(
                    width: shrineWidth - 10,
                    decoration: BoxDecoration(
                      color: Colors.red[600],
                      border: Border.all(color: Colors.red[900]!, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Bottom shrine
        Positioned(
          left: shrine.x - shrineWidth / 2,
          top: shrine.topHeight + shrine.gapSize,
          child: SizedBox(
            width: shrineWidth,
            height: gameHeight - (shrine.topHeight + shrine.gapSize),
            child: Column(
              children: [
                // Shrine body
                Expanded(
                  child: Container(
                    width: shrineWidth - 10,
                    decoration: BoxDecoration(
                      color: Colors.red[600],
                      border: Border.all(color: Colors.red[900]!, width: 2),
                    ),
                  ),
                ),
                // Shrine roof (upside down)
                Container(
                  width: shrineWidth + 10,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.red[800],
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class Shrine {
  double x;
  double topHeight;
  double gapSize;
  bool scored;

  Shrine({
    required this.x,
    required this.topHeight,
    required this.gapSize,
    this.scored = false,
  });
}