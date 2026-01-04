import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() => runApp(const MaterialApp(home: CroissantGame()));

class CroissantGame extends StatefulWidget {
  const CroissantGame({super.key});

  @override
  State<CroissantGame> createState() => _CroissantGameState();
}

class _CroissantGameState extends State<CroissantGame>
    with TickerProviderStateMixin {
  static const int rows = 17;
  static const int cols = 17;
  static const int logicTickMs = 400;
  static const int ghostLogicTickMs = 500;
  static const int renderFrameMs = 8;
  static const int powerUpDuration = 15;

  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  late final Ticker _ticker;
  Duration _lastElapsed = Duration.zero;
  Duration _accumulator = Duration.zero;
  Duration _ghostAccumulator = Duration.zero;
  final Duration _frameDuration = const Duration(milliseconds: 16);
  final Duration _logicDuration = const Duration(milliseconds: logicTickMs);
  late final Duration _ghostLogicDuration =
      const Duration(milliseconds: ghostLogicTickMs);

  final GameState _gameState = GameState();

  int _currentDirectionRow = 0;
  int _currentDirectionCol = 0;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _initGame();
    _startTicker();
  }

  void _initAnimations() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _initGame() {
    _gameState.generateMaze();
  }

  void _startTicker() {
    _ticker = createTicker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    if (!mounted) return;

    if (_lastElapsed == Duration.zero) {
      _lastElapsed = elapsed;
      return;
    }

    final delta = elapsed - _lastElapsed;
    _lastElapsed = elapsed;
    _accumulator += delta;
    _ghostAccumulator += delta;

    while (_accumulator >= _logicDuration) {
      if (_currentDirectionRow != 0 || _currentDirectionCol != 0) {
        _gameState.movePacman(_currentDirectionRow, _currentDirectionCol);
      }

      _gameState.updateLogicTick();
      _accumulator -= _logicDuration;
    }

    while (_ghostAccumulator >= _ghostLogicDuration) {
      _ghostAccumulator -= _ghostLogicDuration;
    }

    final double alpha =
        (_accumulator.inMilliseconds / _logicDuration.inMilliseconds)
            .clamp(0.0, 1.0);
    _gameState.updateInterpolation(alpha);

    _checkCollisions();

    setState(() {});
  }

  void _checkCollisions() {
    final pacmanBox = _gameState.pacman.getBoundingBox();

    for (var ghost in _gameState.ghosts) {
      if (ghost.inBox) continue;
      
      final ghostBox = ghost.getBoundingBox();

      if (_boxesOverlap(pacmanBox, ghostBox)) {
        if (_gameState.isPoweredUp) {
          _gameState.eatGhost(ghost);
        } else {
          _gameState.loseLife();
          if (_gameState.lives <= 0) {
            _showGameOverDialog();
          } else {
            _gameState.resetPositions();
            _currentDirectionRow = 0;
            _currentDirectionCol = 0;
          }
        }
      }
    }

    if (_gameState.remainingCroissants <= 0) {
      _showVictoryDialog();
    }
  }

  bool _boxesOverlap(Rect a, Rect b) {
    return a.left < b.right &&
        a.right > b.left &&
        a.top < b.bottom &&
        a.bottom > b.top;
  }

  void _setPacmanDirection(int dr, int dc) {
    if (!mounted) return;

    _currentDirectionRow = dr;
    _currentDirectionCol = dc;

    _gameState.pacman.setDirection(dr, dc);

    setState(() {});
  }

  void _stopPacman() {
    _currentDirectionRow = 0;
    _currentDirectionCol = 0;
    setState(() {});
  }

  void _showVictoryDialog() {
    _ticker.stop();
    _currentDirectionRow = 0;
    _currentDirectionCol = 0;
    _showDialog(
      title: 'Félicitations!',
      subtitle: 'Congratulations!',
      emoji: '🎉',
      colors: [Color(0xFF001F54), Color(0xFF0055A4), Color(0xFF2B7FDB)],
      primaryColor: Color(0xFF0055A4),
    );
  }

  void _showGameOverDialog() {
    _ticker.stop();
    _currentDirectionRow = 0;
    _currentDirectionCol = 0;
    _showDialog(
      title: 'Game Over!',
      subtitle: null,
      emoji: '👻',
      colors: [Color(0xFF8B0000), Color(0xFFDC143C)],
      primaryColor: Color(0xFF8B0000),
    );
  }

  void _showDialog({
    required String title,
    String? subtitle,
    required String emoji,
    required List<Color> colors,
    required Color primaryColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 60)),
              const SizedBox(height: 16),
              Text(title,
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              if (subtitle != null) ...[
                const SizedBox(height: 8),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic)),
              ],
              const SizedBox(height: 16),
              Text('Score: ${_gameState.score}',
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber)),
              const SizedBox(height: 8),
              Text('High Score: ${_gameState.highScore}',
                  style: const TextStyle(fontSize: 18, color: Colors.white70)),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildDialogButton(
                      'Play Again', Icons.refresh, Colors.white, primaryColor,
                      () {
                    Navigator.pop(context);
                    _restartGame();
                  }),
                  _buildDialogButton(
                      'Exit', Icons.exit_to_app, Colors.amber, primaryColor,
                      () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    ).then((_) {
      if (mounted && !_ticker.isActive) _ticker.start();
    });
  }

  Widget _buildDialogButton(
      String label, IconData icon, Color bg, Color fg, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    );
  }

  void _restartGame() {
    _gameState.resetAll();
    _gameState.generateMaze();
    _lastElapsed = Duration.zero;
    _accumulator = Duration.zero;
    _ghostAccumulator = Duration.zero;
    _currentDirectionRow = 0;
    _currentDirectionCol = 0;
    _ticker.start();
    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final tileSize = min(screenWidth / cols, (screenHeight - 280) / rows);
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF001F54),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Croissant Hunt',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: _restartGame,
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Restart',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildScorePanel(),
          Expanded(child: _buildGameBoard(tileSize)),
          _buildControls(),
        ],
      ),
    );
  }

  Widget _buildScorePanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        gradient:
            LinearGradient(colors: [Color(0xFF001F54), Color(0xFF0055A4)]),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Score: ${_gameState.score} 🥐',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Text('High: ${_gameState.highScore}',
                      style:
                          const TextStyle(color: Colors.amber, fontSize: 13)),
                ],
              ),
              Row(
                children: List.generate(
                    3,
                    (i) => Padding(
                          padding: const EdgeInsets.only(left: 4),
                          child: Text(i < _gameState.lives ? '❤️' : '🖤',
                              style: const TextStyle(fontSize: 18)),
                        )),
              ),
              if (_gameState.combo > 1)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.amber.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2)
                    ],
                  ),
                  child: Text('x${_gameState.combo} COMBO!',
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                )
              else
                const SizedBox(width: 0),
            ],
          ),
          // Fixed height container to prevent UI jumping
          SizedBox(
            height: 30,
            child: _gameState.isPoweredUp
                ? Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      children: [
                        const Text('🥐 POWER-UP! ',
                            style: TextStyle(
                                color: Colors.amber,
                                fontSize: 14,
                                fontWeight: FontWeight.bold)),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: _gameState.powerUpTimer / powerUpDuration,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.amber),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          // Fixed height container for red ghost warning
          SizedBox(
            height: 28,
            child: _gameState.redGhostSmart
                ? Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        border: Border.all(color: Colors.red, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '🔴 RED GHOST ACTIVATED! 🔴',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildGameBoard(double tileSize) {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        if (details.delta.dy < -5) _setPacmanDirection(-1, 0);
        if (details.delta.dy > 5) _setPacmanDirection(1, 0);
      },
      onHorizontalDragUpdate: (details) {
        if (details.delta.dx < -5) _setPacmanDirection(0, -1);
        if (details.delta.dx > 5) _setPacmanDirection(0, 1);
      },
      child: Container(
        color: const Color(0xFF0a0a1a),
        child: Center(
          child: SizedBox(
            width: tileSize * cols,
            height: tileSize * rows,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: GamePainter(_gameState, tileSize),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        gradient:
            LinearGradient(colors: [Color(0xFF0055A4), Color(0xFF001F54)]),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Collect ',
                  style: TextStyle(color: Colors.amber, fontSize: 13)),
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) => Transform.scale(
                  scale: _pulseAnimation.value,
                  child: const Text('🥐', style: TextStyle(fontSize: 18)),
                ),
              ),
              const Text(' and ',
                  style: TextStyle(color: Colors.amber, fontSize: 13)),
              const Text('🥖', style: TextStyle(fontSize: 18)),
              const Text(' • Avoid ',
                  style: TextStyle(color: Colors.amber, fontSize: 13)),
              const Text('👻', style: TextStyle(fontSize: 18)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildControlButton(
                  Icons.arrow_back, () => _setPacmanDirection(0, -1)),
              const SizedBox(width: 8),
              Column(
                children: [
                  _buildControlButton(
                      Icons.arrow_upward, () => _setPacmanDirection(-1, 0)),
                  const SizedBox(height: 8),
                  _buildControlButton(
                      Icons.arrow_downward, () => _setPacmanDirection(1, 0)),
                ],
              ),
              const SizedBox(width: 8),
              _buildControlButton(
                  Icons.arrow_forward, () => _setPacmanDirection(0, 1)),
              const SizedBox(width: 8),
              _buildStopButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, VoidCallback onPressed) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF0055A4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white30, width: 2),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
      ),
    );
  }

  Widget _buildStopButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _stopPacman,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF8B0000),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white30, width: 2),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
            ],
          ),
          child: const Icon(Icons.stop, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}

enum MoveResult { normal, victory, death }

class GameState {
  static const int rows = 17;
  static const int cols = 17;

  late List<List<int>> grid;
  late Pacman pacman;
  late List<Ghost> ghosts;
  final Random _random = Random();

  int remainingCroissants = 0;

  int score = 0;
  int highScore = 0;
  int combo = 0;
  int lives = 3;
  bool isPoweredUp = false;
  int powerUpTimer = 0;
  bool redGhostSmart = false;
  static const int smartThreshold = 50;

  static const int powerUpDuration = 15;

  // Ghost box coordinates - 3 columns, 2 rows
  late int boxCenterRow;
  late int boxCenterCol;

  GameState() {
    boxCenterRow = rows ~/ 2;
    boxCenterCol = cols ~/ 2;
    grid = List.generate(rows, (r) => List.generate(cols, (c) => 1));
    pacman = Pacman(row: 1, col: 1);
    ghosts = [];
  }

  void resetAll() {
    score = 0;
    combo = 0;
    lives = 3;
    isPoweredUp = false;
    powerUpTimer = 0;
    remainingCroissants = 0;
    redGhostSmart = false;
    pacman = Pacman(row: 1, col: 1);
    ghosts = [];
  }

  void generateMaze() {
    remainingCroissants = 0;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        grid[r][c] = 0;
      }
    }

    _carvePath(1, 1, _random);

    for (int r = 1; r < rows - 1; r++) {
      for (int c = 1; c < cols - 1; c++) {
        if (grid[r][c] == 0 && _random.nextInt(100) < 35) {
          grid[r][c] = 1;
        }
      }
    }

    // Create ghost box as part of the maze (must happen before placing items)
    _createGhostBox();

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c] == 1 && 
            !(r == pacman.row && c == pacman.col) &&
            !_isInGhostBox(r, c)) {
          grid[r][c] = _random.nextInt(100) < 12 ? 3 : 2;
          if (grid[r][c] == 2) remainingCroissants++;
        }
      }
    }

    grid[pacman.row][pacman.col] = 1;
    _initializeGhosts();
  }

  void _carvePath(int r, int c, Random random) {
    grid[r][c] = 1;

    List<List<int>> directions = [
      [-2, 0],
      [2, 0],
      [0, -2],
      [0, 2]
    ];
    directions.shuffle(random);

    for (var dir in directions) {
      int newR = r + dir[0];
      int newC = c + dir[1];

      if (newR > 0 &&
          newR < rows - 1 &&
          newC > 0 &&
          newC < cols - 1 &&
          grid[newR][newC] == 0 &&
          !_isInGhostBox(newR, newC)) {
        grid[r + dir[0] ~/ 2][c + dir[1] ~/ 2] = 1;
        _carvePath(newR, newC, random);
      }
    }
  }

  bool _isInGhostBox(int r, int c) {
    // Ghost box is 3 columns x 2 rows (interior) plus 1 cell border = 5x4 total
    return (r >= boxCenterRow - 2 && r <= boxCenterRow + 1 &&
            c >= boxCenterCol - 2 && c <= boxCenterCol + 2);
  }

  void _createGhostBox() {
    // Create a 5 columns x 4 rows box (3x2 interior + walls)
    for (int r = boxCenterRow - 2; r <= boxCenterRow + 1; r++) {
      for (int c = boxCenterCol - 2; c <= boxCenterCol + 2; c++) {
        if (r >= 0 && r < rows && c >= 0 && c < cols) {
          // Outer border is wall, inner area is path
          if (r == boxCenterRow - 2 || r == boxCenterRow + 1 ||
              c == boxCenterCol - 2 || c == boxCenterCol + 2) {
            grid[r][c] = 4; // Special wall type for ghost box
          } else {
            grid[r][c] = 5; // Special path type for ghost box interior
          }
        }
      }
    }
    
    // Create entrance at the top center
    grid[boxCenterRow - 2][boxCenterCol] = 5;
    
    // Ensure paths connect to the ghost box entrance
    if (boxCenterRow - 3 >= 0) {
      grid[boxCenterRow - 3][boxCenterCol] = 1;
    }
  }

  void _initializeGhosts() {
    ghosts = [
      Ghost(
          row: boxCenterRow,
          col: boxCenterCol,
          color: Colors.red,
          personality: GhostPersonality.aggressive,
          startRow: boxCenterRow,
          startCol: boxCenterCol),
      Ghost(
          row: boxCenterRow,
          col: boxCenterCol - 1,
          color: Colors.cyan,
          personality: GhostPersonality.random,
          startRow: boxCenterRow,
          startCol: boxCenterCol - 1),
      Ghost(
          row: boxCenterRow,
          col: boxCenterCol + 1,
          color: Colors.pink,
          personality: GhostPersonality.random,
          startRow: boxCenterRow,
          startCol: boxCenterCol + 1),
    ];
  }

  void updateLogicTick() {
    pacman.animate();
    if (isPoweredUp) {
      powerUpTimer--;
      if (powerUpTimer <= 0) {
        isPoweredUp = false;
      }
    }

    if (!redGhostSmart && score >= smartThreshold) {
      redGhostSmart = true;
      for (var ghost in ghosts) {
        ghost.releaseFromBox();
      }
    }

    for (var ghost in ghosts) {
      if (ghost.inBox && ghost.color == Colors.red) {
        ghost.releaseFromBox();
      }
      
      if (!ghost.inBox) {
        bool forceAggressive = ghost.color == Colors.red && redGhostSmart;
        ghost.performLogicMove(grid, pacman.row, pacman.col, isPoweredUp, forceAggressive);
      }
    }
  }

  void updateInterpolation(double alpha) {
    pacman.updateInterpolation(alpha);
    for (var ghost in ghosts) {
      ghost.updateInterpolation(alpha);
    }
  }

  void movePacman(int dr, int dc) {
    final newRow = pacman.row + dr;
    final newCol = pacman.col + dc;

    pacman.setDirection(dr, dc);

    if (newRow < 0 || newRow >= rows || newCol < 0 || newCol >= cols) return;
    if (grid[newRow][newCol] == 0 || grid[newRow][newCol] == 4) return;

    pacman.targetRow = newRow;
    pacman.targetCol = newCol;

    final cell = grid[newRow][newCol];
    if (cell == 2) {
      score += (1 + combo++);
      grid[newRow][newCol] = 1;
      remainingCroissants--;
      if (score > highScore) highScore = score;
    } else if (cell == 3) {
      score += 10;
      isPoweredUp = true;
      powerUpTimer = powerUpDuration;
      grid[newRow][newCol] = 1;
      combo = 0;
    } else {
      combo = 0;
    }

    pacman.row = newRow;
    pacman.col = newCol;
  }

  void eatGhost(Ghost ghost) {
    score += 50;
    ghost.resetPosition();
  }

  void loseLife() {
    lives--;
  }

  void resetPositions() {
    pacman.row = 1;
    pacman.col = 1;
    pacman.x = 1.0;
    pacman.y = 1.0;
    pacman.targetRow = 1;
    pacman.targetCol = 1;
    for (var ghost in ghosts) {
      ghost.resetPosition();
      if (ghost.color != Colors.red && !redGhostSmart) {
        ghost.inBox = true;
      }
    }
    isPoweredUp = false;
    powerUpTimer = 0;
  }
}

class Pacman {
  int row;
  int col;
  double x;
  double y;
  int targetRow;
  int targetCol;
  int direction = 0;
  int mouthState = 0;

  Pacman({required this.row, required this.col})
      : x = col.toDouble(),
        y = row.toDouble(),
        targetRow = row,
        targetCol = col;

  void setDirection(int dr, int dc) {
    if (dr == -1) direction = 3;
    if (dr == 1) direction = 1;
    if (dc == -1) direction = 2;
    if (dc == 1) direction = 0;
  }

  void animate() {
    mouthState = (mouthState + 1) % 2;
  }

  void updateInterpolation(double alpha) {
    final smoothAlpha = alpha < 0.5
        ? 4 * alpha * alpha * alpha
        : 1 - pow(-2 * alpha + 2, 3) / 2;
    x = _lerp(x, targetCol.toDouble(), smoothAlpha);
    y = _lerp(y, targetRow.toDouble(), smoothAlpha);
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  Rect getBoundingBox({double tileSize = 1.0}) {
    const radius = 0.35;
    return Rect.fromCenter(
      center: Offset(x + 0.5, y + 0.5),
      width: radius * 2,
      height: radius * 2,
    );
  }
}

enum GhostPersonality { aggressive, random }

class Ghost {
  int row;
  int col;
  double x;
  double y;
  int targetRow;
  int targetCol;
  final Color color;
  final GhostPersonality personality;
  final int startRow;
  final int startCol;
  bool inBox = true;
  int moveCounter = 0;
  int prevRow = -1;
  int prevCol = -1;
  static final Random _random = Random();
  static const List<List<int>> _dirs = [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1]
  ];

  Ghost({
    required this.row,
    required this.col,
    required this.color,
    required this.personality,
    required this.startRow,
    required this.startCol,
  })  : x = col.toDouble(),
        y = row.toDouble(),
        targetRow = row,
        targetCol = col;

  void performLogicMove(
      List<List<int>> grid, int pacmanRow, int pacmanCol, bool isPoweredUp,
      [bool forceAggressive = false]) {
    final moves = _getValidMoves(grid);
    if (moves.isEmpty) return;

    List<int> chosen;
    
    if (isPoweredUp) {
      chosen = _runAwayFrom(moves, pacmanRow, pacmanCol);
    } else if (forceAggressive) {
      // Use smarter pathfinding for red ghost when activated
      chosen = _smartPathfinding(grid, moves, pacmanRow, pacmanCol);
    } else if (personality == GhostPersonality.aggressive) {
      chosen = _moveTowards(moves, pacmanRow, pacmanCol);
    } else {
      chosen = moves[_random.nextInt(moves.length)];
    }

    prevRow = row;
    prevCol = col;
    targetRow = chosen[0];
    targetCol = chosen[1];
    row = targetRow;
    col = targetCol;
  }
  
  List<int> _smartPathfinding(List<List<int>> grid, List<List<int>> moves, 
      int targetR, int targetC) {
    // Score each move based on: direct distance + path availability
    List<MapEntry<List<int>, double>> scoredMoves = [];
    
    for (var move in moves) {
      double score = 0;
      int moveR = move[0];
      int moveC = move[1];
      
      // Primary: Manhattan distance (lower is better)
      int manhattanDist = (moveR - targetR).abs() + (moveC - targetC).abs();
      score = manhattanDist.toDouble();
      
      // Look ahead: check if this direction has more open paths
      int openPaths = 0;
      for (var dir in _dirs) {
        int checkR = moveR + dir[0];
        int checkC = moveC + dir[1];
        if (checkR >= 0 && checkR < grid.length && 
            checkC >= 0 && checkC < grid[0].length &&
            grid[checkR][checkC] != 0 && grid[checkR][checkC] != 4) {
          openPaths++;
          
          // Extra bonus if this path moves closer to target
          int futureDistToTarget = (checkR - targetR).abs() + (checkC - targetC).abs();
          if (futureDistToTarget < manhattanDist) {
            openPaths += 2; // Bonus for paths that continue toward target
          }
        }
      }
      
      // Penalize moves with few options (likely dead ends)
      score -= openPaths * 0.5;
      
      // Avoid oscillating: penalize moving back to previous position
      if (prevRow >= 0 && moveR == prevRow && moveC == prevCol) {
        score += 5; // Strong penalty for going back to previous position
      }
      
      scoredMoves.add(MapEntry(move, score));
    }
    
    // Sort by score (lower is better) and return best move
    scoredMoves.sort((a, b) => a.value.compareTo(b.value));
    
    return scoredMoves.first.key;
  }

  void releaseFromBox() {
    inBox = false;
  }

  void updateInterpolation(double alpha) {
    final smoothAlpha = alpha < 0.5
        ? 4 * alpha * alpha * alpha
        : 1 - pow(-2 * alpha + 2, 3) / 2;
    x = _lerp(x, targetCol.toDouble(), smoothAlpha);
    y = _lerp(y, targetRow.toDouble(), smoothAlpha);
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  List<List<int>> _getValidMoves(List<List<int>> grid) {
    final moves = <List<int>>[];
    for (var dir in _dirs) {
      int newR = row + dir[0], newC = col + dir[1];
      if (newR >= 0 &&
          newR < grid.length &&
          newC >= 0 &&
          newC < grid[0].length &&
          grid[newR][newC] != 0 &&
          grid[newR][newC] != 4) {
        moves.add([newR, newC]);
      }
    }
    return moves;
  }

  List<int> _moveTowards(List<List<int>> moves, int targetR, int targetC) {
    moves.sort((a, b) => _distSq(a[0], a[1], targetR, targetC)
        .compareTo(_distSq(b[0], b[1], targetR, targetC)));
    return moves.first;
  }

  List<int> _runAwayFrom(List<List<int>> moves, int targetR, int targetC) {
    moves.sort((a, b) => _distSq(b[0], b[1], targetR, targetC)
        .compareTo(_distSq(a[0], a[1], targetR, targetC)));
    return moves.first;
  }

  int _distSq(int r1, int c1, int r2, int c2) =>
      (r1 - r2) * (r1 - r2) + (c1 - c2) * (c1 - c2);

  void resetPosition() {
    row = startRow;
    col = startCol;
    x = col.toDouble();
    y = row.toDouble();
    targetRow = row;
    targetCol = col;
  }

  Rect getBoundingBox({double tileSize = 1.0}) {
    const radius = 0.35;
    return Rect.fromCenter(
      center: Offset(x + 0.5, y + 0.5),
      width: radius * 2,
      height: radius * 2,
    );
  }
}

class GamePainter extends CustomPainter {
  final GameState state;
  final double tileSize;

  final Paint wallPaint = Paint()..color = const Color(0xFF0055A4);
  final Paint pathPaint = Paint()..color = const Color(0xFF0a0a1a);
  final Paint ghostBoxWallPaint = Paint()
    ..color = const Color(0xFF4B0082)
    ..style = PaintingStyle.fill;
  final Paint ghostBoxPathPaint = Paint()
    ..color = const Color(0xFF1a0a2e)
    ..style = PaintingStyle.fill;
  final Paint pacmanPaint = Paint()..color = Colors.yellow;
  final Paint ghostPaint = Paint();
  final Paint eyeBlack = Paint()..color = Colors.black;
  final Paint eyeWhite = Paint()..color = Colors.white;
  final TextPainter _textPainter =
      TextPainter(textDirection: TextDirection.ltr);

  static const List<double> _pacmanAngles = [
    pi / 6,
    2 * pi / 3,
    7 * pi / 6,
    5 * pi / 3
  ];
  static const List<Offset> _eyeOffsets = [
    Offset(0.15, -0.2),
    Offset(0.15, 0),
    Offset(-0.15, -0.2),
    Offset(0.15, -0.25),
  ];

  GamePainter(this.state, this.tileSize);

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas);
    _drawGhosts(canvas);
    _drawPacman(canvas);
  }

  void _drawGrid(Canvas canvas) {
    for (int r = 0; r < state.grid.length; r++) {
      for (int c = 0; c < state.grid[r].length; c++) {
        final rect =
            Rect.fromLTWH(c * tileSize, r * tileSize, tileSize, tileSize);
        
        final cellType = state.grid[r][c];
        
        if (cellType == 0) {
          canvas.drawRect(rect, wallPaint);
        } else if (cellType == 4) {
          canvas.drawRect(rect, ghostBoxWallPaint);
        } else if (cellType == 5) {
          canvas.drawRect(rect, ghostBoxPathPaint);
        } else {
          canvas.drawRect(rect, pathPaint);
        }

        if (cellType == 2) {
          _drawEmoji(canvas, '🥐', c + 0.5, r + 0.5, 0.5);
        } else if (cellType == 3) {
          _drawEmoji(canvas, '🥖', c + 0.5, r + 0.5, 0.6);
        }
      }
    }
  }

  void _drawPacman(Canvas canvas) {
    final center = Offset(
        (state.pacman.x + 0.5) * tileSize, (state.pacman.y + 0.5) * tileSize);

    double startAngle = 0, sweepAngle = 2 * pi;
    if (state.pacman.mouthState == 1) {
      startAngle = _pacmanAngles[state.pacman.direction];
      sweepAngle = 5 * pi / 3;
    }

    canvas.drawArc(
      Rect.fromCenter(
          center: center, width: tileSize * 0.7, height: tileSize * 0.7),
      startAngle,
      sweepAngle,
      true,
      pacmanPaint,
    );

    canvas.drawCircle(center + _eyeOffsets[state.pacman.direction] * tileSize,
        tileSize * 0.07, eyeBlack);
  }

  void _drawGhosts(Canvas canvas) {
    for (var ghost in state.ghosts) {
      final center =
          Offset((ghost.x + 0.5) * tileSize, (ghost.y + 0.5) * tileSize);
      final sz = tileSize * 0.7;
      
      Color ghostColor;
      if (state.isPoweredUp) {
        ghostColor = Colors.blue;
      } else if (ghost.color == Colors.red && state.redGhostSmart) {
        ghostColor = Colors.red.shade900;
      } else {
        ghostColor = ghost.color;
      }
      
      ghostPaint.color = ghostColor;

      final path = Path()
        ..addRRect(RRect.fromRectAndCorners(
          Rect.fromCenter(
              center: center - Offset(0, sz * 0.08),
              width: sz,
              height: sz * 0.8),
          topLeft: Radius.circular(sz / 2),
          topRight: Radius.circular(sz / 2),
        ));

      final y = center.dy + sz * 0.25;
      path.lineTo(center.dx - sz / 2, y);
      path.quadraticBezierTo(
          center.dx - sz / 3, center.dy + sz / 3, center.dx - sz / 6, y);
      path.quadraticBezierTo(
          center.dx, center.dy + sz / 3, center.dx + sz / 6, y);
      path.quadraticBezierTo(
          center.dx + sz / 3, center.dy + sz / 3, center.dx + sz / 2, y);
      path.close();

      canvas.drawPath(path, ghostPaint);

      final eyeColorInside = state.isPoweredUp ? Colors.white : Colors.black;
      canvas.drawCircle(center + Offset(-sz / 4, -sz / 6), sz / 8, eyeWhite);
      canvas.drawCircle(center + Offset(sz / 4, -sz / 6), sz / 8, eyeWhite);
      canvas.drawCircle(center + Offset(-sz / 4, -sz / 6), sz / 12,
          Paint()..color = eyeColorInside);
      canvas.drawCircle(center + Offset(sz / 4, -sz / 6), sz / 12,
          Paint()..color = eyeColorInside);
    }
  }

  void _drawEmoji(
      Canvas canvas, String emoji, double gridX, double gridY, double scale) {
    _textPainter.text =
        TextSpan(text: emoji, style: TextStyle(fontSize: tileSize * scale));
    _textPainter.layout();
    _textPainter.paint(
        canvas,
        Offset(gridX * tileSize - _textPainter.width / 2,
            gridY * tileSize - _textPainter.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}