import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:lingua/custom_text.dart';

class DragonGameScreen extends StatefulWidget {
  const DragonGameScreen({super.key});

  @override
  State<DragonGameScreen> createState() => _DragonGameScreenState();
}

class _DragonGameScreenState extends State<DragonGameScreen> {
  static const int gridSize = 20;
  static const double cellSize = 15.0;
  
  List<Offset> dragonBody = [
    const Offset(10, 10),
    const Offset(9, 10),
    const Offset(8, 10),
  ];
  
  Offset food = const Offset(15, 10);
  String direction = 'right';
  String nextDirection = 'right';
  bool isPlaying = false;
  bool isGameOver = false;
  int score = 0;
  Timer? gameTimer;
  
  @override
  void initState() {
    super.initState();
    _generateFood();
  }
  
  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }
  
  void _startGame() {
    setState(() {
      dragonBody = [
        const Offset(10, 10),
        const Offset(9, 10),
        const Offset(8, 10),
      ];
      direction = 'right';
      nextDirection = 'right';
      isPlaying = true;
      isGameOver = false;
      score = 0;
      _generateFood();
    });
    
    gameTimer?.cancel();
    gameTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      _updateGame();
    });
  }
  
  void _updateGame() {
    if (!isPlaying || isGameOver) return;
    
    setState(() {
      direction = nextDirection;
      
      // Calculate new head position
      Offset head = dragonBody.first;
      Offset newHead;
      
      switch (direction) {
        case 'up':
          newHead = Offset(head.dx, head.dy - 1);
          break;
        case 'down':
          newHead = Offset(head.dx, head.dy + 1);
          break;
        case 'left':
          newHead = Offset(head.dx - 1, head.dy);
          break;
        case 'right':
          newHead = Offset(head.dx + 1, head.dy);
          break;
        default:
          newHead = head;
      }
      
      // Check wall collision
      if (newHead.dx < 0 || newHead.dx >= gridSize ||
          newHead.dy < 0 || newHead.dy >= gridSize) {
        _gameOver();
        return;
      }
      
      // Check self collision
      if (dragonBody.contains(newHead)) {
        _gameOver();
        return;
      }
      
      dragonBody.insert(0, newHead);
      
      // Check food collision
      if (newHead == food) {
        score += 10;
        _generateFood();
      } else {
        dragonBody.removeLast();
      }
    });
  }
  
  void _generateFood() {
    math.Random random = math.Random();
    Offset newFood;
    
    do {
      newFood = Offset(
        random.nextInt(gridSize).toDouble(),
        random.nextInt(gridSize).toDouble(),
      );
    } while (dragonBody.contains(newFood));
    
    setState(() {
      food = newFood;
    });
  }
  
  void _gameOver() {
    setState(() {
      isGameOver = true;
      isPlaying = false;
    });
    gameTimer?.cancel();
  }
  
  void _changeDirection(String newDirection) {
    // Prevent 180-degree turns
    if ((direction == 'up' && newDirection == 'down') ||
        (direction == 'down' && newDirection == 'up') ||
        (direction == 'left' && newDirection == 'right') ||
        (direction == 'right' && newDirection == 'left')) {
      return;
    }
    nextDirection = newDirection;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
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
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.3)),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                            tooltip: 'Back',
                          ),
                        ),
                        const Expanded(
                          child: CustomText(
                            '🐉 龙游戏 Dragon Game',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(width: 60),
                      ],
                    ),
                  ),
                  
                  // Score
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          '得分 Score: ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        CustomText(
                          '$score',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFD700),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Game Board
                  Expanded(
                    child: Center(
                      child: GestureDetector(
                        onVerticalDragUpdate: (details) {
                          if (details.delta.dy < -5) {
                            _changeDirection('up');
                          } else if (details.delta.dy > 5) {
                            _changeDirection('down');
                          }
                        },
                        onHorizontalDragUpdate: (details) {
                          if (details.delta.dx < -5) {
                            _changeDirection('left');
                          } else if (details.delta.dx > 5) {
                            _changeDirection('right');
                          }
                        },
                        child: Container(
                          width: gridSize * cellSize,
                          height: gridSize * cellSize,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                              width: 3,
                            ),
                          ),
                          child: Stack(
                            children: [
                              // Dragon body
                              ...dragonBody.asMap().entries.map((entry) {
                                int index = entry.key;
                                Offset pos = entry.value;
                                bool isHead = index == 0;
                                
                                return Positioned(
                                  left: pos.dx * cellSize,
                                  top: pos.dy * cellSize,
                                  child: Container(
                                    width: cellSize,
                                    height: cellSize,
                                    decoration: BoxDecoration(
                                      color: isHead 
                                        ? const Color(0xFFFFD700)
                                        : const Color(0xFFFF6B00),
                                      borderRadius: BorderRadius.circular(
                                        isHead ? cellSize / 2 : cellSize / 4
                                      ),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 1,
                                      ),
                                      boxShadow: isHead ? [
                                        BoxShadow(
                                          color: const Color(0xFFFFD700).withOpacity(0.6),
                                          blurRadius: 8,
                                          spreadRadius: 2,
                                        ),
                                      ] : null,
                                    ),
                                    child: isHead
                                      ? Center(
                                          child: CustomText(
                                            _getDirectionEmoji(),
                                            style: TextStyle(fontSize: cellSize * 0.6),
                                          ),
                                        )
                                      : null,
                                  ),
                                );
                              }),
                              
                              // Food
                              Positioned(
                                left: food.dx * cellSize,
                                top: food.dy * cellSize,
                                child: Container(
                                  width: cellSize,
                                  height: cellSize,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.6),
                                        blurRadius: 8,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: CustomText(
                                      '🔴',
                                      style: TextStyle(fontSize: cellSize * 0.8),
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Game Over / Start overlay
                              if (!isPlaying && !isGameOver)
                                Container(
                                  color: Colors.black.withOpacity(0.7),
                                  child: Center(
                                    child: ElevatedButton(
                                      onPressed: _startGame,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFFFD700),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 32,
                                          vertical: 16,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(25),
                                        ),
                                      ),
                                      child: const CustomText(
                                        '🐉 开始 Start Game',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFF6B00),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Control Buttons
                  Container(
                    margin: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Up button
                        _buildControlButton(Icons.arrow_upward, 'up'),
                        const SizedBox(height: 8),
                        // Left, Down, Right buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildControlButton(Icons.arrow_back, 'left'),
                            const SizedBox(width: 8),
                            _buildControlButton(Icons.arrow_downward, 'down'),
                            const SizedBox(width: 8),
                            _buildControlButton(Icons.arrow_forward, 'right'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
          // Full-screen Game Over overlay
          if (isGameOver)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.85),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CustomText(
                        '游戏结束',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const CustomText(
                        'Game Over',
                        style: TextStyle(
                          fontSize: 32,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                        ),
                        child: CustomText(
                          '得分 Score: $score',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFD700),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: _startGame,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFD700),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              elevation: 8,
                            ),
                            child: const CustomText(
                              '🐉 再玩一次\nPlay Again',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFF6B00),
                                height: 1.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.9),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              elevation: 8,
                            ),
                            child: const CustomText(
                              '🚪 退出\nExit',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFF6B00),
                                height: 1.3,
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
        ],
      ),
    );
  }
  
  Widget _buildControlButton(IconData icon, String dir) {
    return InkWell(
      onTap: () => _changeDirection(dir),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
        ),
        child: Icon(icon, color: Colors.white, size: 32),
      ),
    );
  }
  
  String _getDirectionEmoji() {
    switch (direction) {
      case 'up':
        return '⬆️';
      case 'down':
        return '⬇️';
      case 'left':
        return '⬅️';
      case 'right':
        return '➡️';
      default:
        return '🐉';
    }
  }
}