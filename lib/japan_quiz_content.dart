import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'quiz_question_model.dart';
import 'japan_quiz_data_easy.dart';
import 'japan_quiz_data_medium.dart';
import 'japan_quiz_data_difficult.dart';
import 'package:lingua/custom_text.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FlashCardScreen extends StatefulWidget {
  final String difficulty;
  final int quizNumber;
  final Function(int stars)? onQuizComplete;

  const FlashCardScreen({
    super.key,
    required this.difficulty,
    required this.quizNumber,
    this.onQuizComplete,
  });

  @override
  State<FlashCardScreen> createState() => _FlashCardScreenState();
}

class _FlashCardScreenState extends State<FlashCardScreen>
    with TickerProviderStateMixin {
  late List<QuizQuestion> questions;
  int _currentIndex = 0;
  int _score = 0;
  String? selectedAnswer;
  final List<Map<String, String>> _answersSummary = [];
  late AnimationController _timerController;
  late AnimationController _sakuraController;
  late AnimationController _confettiController;
  List<SakuraPetal> petals = [];
  List<ConfettiParticle> confettiParticles = [];
  final int petalCount = 25;
  final int confettiCount = 30;
  bool _showConfetti = false;

  void _initializeQuestions() {
    List<QuizQuestion> allQuestions = [];

    switch (widget.difficulty) {
      case 'Easy':
        allQuestions = List.from(easyQuizQuestions);
        break;
      case 'Medium':
        allQuestions = List.from(mediumQuizQuestions);
        break;
      case 'Difficult':
        allQuestions = List.from(difficultQuizQuestions);
        break;
    }

    allQuestions.shuffle();

    int startIndex = (widget.quizNumber - 1) * 10;
    int endIndex = startIndex + 10;

    if (endIndex > allQuestions.length) {
      questions = allQuestions.sublist(
        startIndex.clamp(0, allQuestions.length),
        allQuestions.length,
      );
    } else {
      questions = allQuestions.sublist(startIndex, endIndex);
    }

    while (questions.length < 10 && allQuestions.isNotEmpty) {
      questions.add(allQuestions[questions.length % allQuestions.length]);
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeQuestions();

    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _saveAnswer("");
          _nextQuestion();
        }
      });

    _sakuraController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 32),
      vsync: this,
    );

    for (int i = 0; i < petalCount; i++) {
      petals.add(SakuraPetal());
    }

    for (int i = 0; i < confettiCount; i++) {
      confettiParticles.add(ConfettiParticle());
    }

    _sakuraController.addListener(() {
      setState(() {
        for (var petal in petals) {
          petal.update();
        }
      });
    });

    _confettiController.addListener(() {
      if (_showConfetti && mounted) {
        for (var particle in confettiParticles) {
          particle.update();
        }
      }
    });

    _timerController.forward();
    _sakuraController.repeat();
    _confettiController.repeat();
  }

  void _saveAnswer(String answer) {
    final correctAnswer = questions[_currentIndex]
        .options[questions[_currentIndex].correctAnswerIndex];

    _answersSummary.add({
      'question': questions[_currentIndex].question,
      'userAnswer': answer,
      'correctAnswer': correctAnswer,
      'explanation': questions[_currentIndex].explanation ?? '',
    });

    if (answer == correctAnswer) {
      _score++;
    }
  }

  void _nextQuestion() {
    if (_currentIndex < questions.length - 1) {
      setState(() {
        _currentIndex++;
        selectedAnswer = null;
        _timerController.reset();
        _timerController.forward();
      });
    } else {
      _timerController.stop();
      _showFinalScore();
    }
  }

  void _checkAnswer(String answer) {
    if (selectedAnswer != null) return;
    _timerController.stop();
    setState(() => selectedAnswer = answer);
    _saveAnswer(answer);
    Future.delayed(const Duration(seconds: 1), _nextQuestion);
  }

  Future<void> _saveQuizScore(int stars) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'quiz_${widget.difficulty}_${widget.quizNumber}';
      
      // Get existing score
      int existingStars = prefs.getInt(key) ?? 0;
      
      // Only save if new score is higher
      if (stars > existingStars) {
        await prefs.setInt(key, stars);
        
        // Notify parent if callback is provided
        if (widget.onQuizComplete != null) {
          widget.onQuizComplete!(stars);
        }
      }
    } catch (e) {
      print('Error saving quiz score: $e');
    }
  }

  void _showFinalScore() {
    int stars = 0;
    if (_score >= 9) {
      stars = 3;
    } else if (_score >= 6) {
      stars = 2;
    } else if (_score >= 3) {
      stars = 1;
    }

    // Save the score
    _saveQuizScore(stars);

    if (stars == 3) {
      setState(() {
        _showConfetti = true;
      });
    }

    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withOpacity(0.6),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (BuildContext buildContext, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        if (stars == 3) {
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          for (var particle in confettiParticles) {
            particle.resetWithPosition(screenWidth / 2, screenHeight * 0.3);
          }
        }
        
        return StatefulBuilder(
          builder: (context, setDialogState) {
            if (stars == 3 && confettiParticles.first.y == 100) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final RenderBox? box = context.findRenderObject() as RenderBox?;
                if (box != null) {
                  final size = box.size;
                  for (var particle in confettiParticles) {
                    particle.resetWithPosition(size.width / 2, size.height * 0.15);
                  }
                }
              });
            }
            
            if (stars == 3) {
              _confettiController.removeListener(() {});
              _confettiController.addListener(() {
                if (_showConfetti && mounted) {
                  setDialogState(() {
                    for (var particle in confettiParticles) {
                      particle.update();
                    }
                  });
                }
              });
            }
            
            return Stack(
              children: [
                Center(
                  child: Material(
                    type: MaterialType.card,
                    color: Colors.transparent,
                    child: Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 32),
                          constraints: const BoxConstraints(maxHeight: 600),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: _getDifficultyColor(),
                              width: 4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _getDifficultyColor().withOpacity(0.4),
                                blurRadius: 30,
                                spreadRadius: 5,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      _getDifficultyColor(),
                                      _getDifficultyColor().withOpacity(0.7),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: _getDifficultyColor().withOpacity(0.5),
                                      blurRadius: 20,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.emoji_events,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 20),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(3, (index) {
                                  final isEarned = index < stars;
                                  return AnimatedScale(
                                    duration:
                                        Duration(milliseconds: 500 + (index * 200)),
                                    scale: isEarned ? 1.0 : 1.0,
                                    curve: Curves.easeOutBack,
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.symmetric(horizontal: 6),
                                      child: Icon(
                                        isEarned ? Icons.star : Icons.star_border,
                                        color: isEarned
                                            ? Colors.amber.shade600
                                            : Colors.grey.shade300,
                                        size: 50,
                                        shadows: isEarned
                                            ? [
                                                Shadow(
                                                  color: Colors.amber.shade400,
                                                  blurRadius: 15,
                                                  offset: const Offset(0, 3),
                                                )
                                              ]
                                            : [],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 20),

                              CustomText(
                                'Quiz Complete!',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: _getDifficultyColor(),
                                ),
                              ),
                              const SizedBox(height: 12),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      _getDifficultyColor().withOpacity(0.15),
                                      _getDifficultyColor().withOpacity(0.05),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: _getDifficultyColor().withOpacity(0.3),
                                    width: 2,
                                  ),
                                ),
                                child: CustomText(
                                  '$_score / ${questions.length}',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: _getDifficultyColor(),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              Flexible(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.98),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 15,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: _answersSummary.length,
                                    itemBuilder: (context, index) {
                                      final entry = _answersSummary[index];
                                      final isCorrect =
                                          entry['userAnswer'] == entry['correctAnswer'];
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: isCorrect
                                                ? [
                                                    Colors.green.shade50,
                                                    Colors.green.shade50
                                                        .withOpacity(0.3),
                                                  ]
                                                : [
                                                    Colors.red.shade50,
                                                    Colors.red.shade50.withOpacity(0.3),
                                                  ],
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(
                                            color: isCorrect
                                                ? Colors.green.shade300
                                                : Colors.red.shade300,
                                            width: 2,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(8),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: isCorrect
                                                          ? [
                                                              Colors.green.shade400,
                                                              Colors.green.shade600
                                                            ]
                                                          : [
                                                              Colors.red.shade400,
                                                              Colors.red.shade600
                                                            ],
                                                    ),
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: (isCorrect
                                                                ? Colors.green
                                                                : Colors.red)
                                                            .withOpacity(0.3),
                                                        blurRadius: 8,
                                                        offset: const Offset(0, 2),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Icon(
                                                    isCorrect
                                                        ? Icons.check_rounded
                                                        : Icons.close_rounded,
                                                    color: Colors.white,
                                                    size: 18,
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: CustomText(
                                                    '${index + 1}. ${entry['question']}',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w700,
                                                      color: Colors.grey.shade800,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    'Your answer: ${entry['userAnswer'] == "" ? "No answer" : entry['userAnswer']}',
                                                    style: TextStyle(
                                                      fontSize: 13,
                                                      color: isCorrect
                                                          ? Colors.green.shade800
                                                          : Colors.red.shade800,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                  if (!isCorrect) ...[
                                                    const SizedBox(height: 6),
                                                    CustomText(
                                                      'Correct: ${entry['correctAnswer']}',
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        color: Colors.green.shade800,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                    ),
                                                    if (entry['explanation']!
                                                        .isNotEmpty) ...[
                                                      const SizedBox(height: 8),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets.all(8),
                                                        decoration: BoxDecoration(
                                                          color: Colors.blue.shade50,
                                                          borderRadius:
                                                              BorderRadius.circular(8),
                                                          border: Border.all(
                                                            color: Colors.blue.shade200,
                                                            width: 1,
                                                          ),
                                                        ),
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment.start,
                                                          children: [
                                                            Icon(
                                                              Icons.lightbulb_outline,
                                                              size: 16,
                                                              color:
                                                                  Colors.blue.shade700,
                                                            ),
                                                            const SizedBox(width: 6),
                                                            Expanded(
                                                              child: CustomText(
                                                                entry['explanation']!,
                                                                style: TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .blue.shade900,
                                                                  fontStyle:
                                                                      FontStyle.italic,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ],
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.grey.shade300,
                                            Colors.grey.shade200,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.of(context)
                                              ..pop()
                                              ..pop();
                                          },
                                          borderRadius: BorderRadius.circular(16),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 14),
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.exit_to_app,
                                                  color: Colors.grey.shade700,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 8),
                                                CustomText(
                                                  'Exit',
                                                  style: TextStyle(
                                                    color: Colors.grey.shade700,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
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
                                            _getDifficultyColor(),
                                            _getDifficultyColor().withOpacity(0.8),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                _getDifficultyColor().withOpacity(0.5),
                                            blurRadius: 12,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.of(context).pop();
                                            setState(() {
                                              _currentIndex = 0;
                                              _score = 0;
                                              _answersSummary.clear();
                                              selectedAnswer = null;
                                              _showConfetti = false;
                                              _initializeQuestions();
                                              _timerController.reset();
                                              _timerController.forward();
                                            });
                                          },
                                          borderRadius: BorderRadius.circular(16),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 14),
                                            alignment: Alignment.center,
                                            child: const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.refresh,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                                SizedBox(width: 8),
                                                CustomText(
                                                  'Restart',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16,
                                                  ),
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
                            ],
                          ),
                        ),
                        if (_showConfetti)
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: IgnorePointer(
                                child: CustomPaint(
                                  painter: ConfettiPainter(confettiParticles),
                                  child: Container(),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(
            parent: animation,
            curve: Curves.elasticOut,
            reverseCurve: Curves.easeInBack,
          ),
          child: RotationTransition(
            turns: Tween<double>(begin: 0.1, end: 0.0).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutBack,
              ),
            ),
            child: FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: child,
            ),
          ),
        );
      },
    );
  }

  Color _getDifficultyColor() {
    switch (widget.difficulty) {
      case 'Easy':
        return const Color(0xFF4CAF50);
      case 'Medium':
        return const Color(0xFFFF9800);
      case 'Difficult':
        return const Color(0xFFE91E63);
      default:
        return Colors.orange;
    }
  }

  @override
  void dispose() {
    _timerController.dispose();
    _sakuraController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[_currentIndex];
    final difficultyColor = _getDifficultyColor();

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.red[900]!,
                  const Color.fromARGB(255, 255, 217, 0)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: SakuraPainter(petals),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: difficultyColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: CustomText(
                          widget.difficulty,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      CustomText(
                        'Quiz ${widget.quizNumber}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.emoji_events,
                        color: Colors.amber,
                        size: 24,
                      ),
                      const SizedBox(width: 6),
                      CustomText(
                        '$_score',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: CustomText(
                      'Question ${_currentIndex + 1} of ${questions.length}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    flex: 3,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: double.infinity,
                          child: CustomPaint(
                            painter: CircularTimerPainter(
                              animation: _timerController,
                              color: difficultyColor,
                            ),
                            child: Container(
                              margin: const EdgeInsets.all(4),
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: SingleChildScrollView(
                                  child: CustomText(
                                    currentQuestion.question,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey.shade800,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                                ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    flex: 2,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 2.2,
                      ),
                      itemCount: currentQuestion.options.length,
                      itemBuilder: (context, index) {
                        final option = currentQuestion.options[index];
                        final isCorrect =
                            index == currentQuestion.correctAnswerIndex;
                        final isSelected = option == selectedAnswer;

                        Color buttonColor;
                        Color borderColor;
                        if (selectedAnswer == null) {
                          buttonColor = Colors.white.withOpacity(0.15);
                          borderColor = Colors.white.withOpacity(0.3);
                        } else if (isCorrect) {
                          buttonColor = Colors.green.withOpacity(0.2);
                          borderColor = Colors.green;
                        } else if (isSelected) {
                          buttonColor = Colors.red.withOpacity(0.2);
                          borderColor = Colors.red;
                        } else {
                          buttonColor = Colors.white.withOpacity(0.08);
                          borderColor = Colors.white.withOpacity(0.2);
                        }

                        return GestureDetector(
                          onTap: selectedAnswer == null
                              ? () => _checkAnswer(option)
                              : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              color: buttonColor,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: borderColor,
                                width: 2,
                              ),
                              boxShadow: [
                                if (selectedAnswer != null &&
                                    (isCorrect || isSelected))
                                  BoxShadow(
                                    color:
                                        (isCorrect ? Colors.green : Colors.red)
                                            .withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                              ],
                            ),
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            child: CustomText(
                              option,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Sakura animation classes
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

    final petalPaint = Paint()
      ..color = petal.color.withOpacity(petal.opacity)
      ..style = PaintingStyle.fill;

    final petalPath = Path();
    for (int i = 0; i < 5; i++) {
      final angle = (i * 2 * math.pi / 5) - math.pi / 2;
      final petalLength = petal.size;
      final petalWidth = petal.size * 0.6;

      final singlePetal = Path();
      singlePetal.moveTo(0, 0);
      final cp1x = math.cos(angle) * petalLength * 0.3;
      final cp1y = math.sin(angle) * petalLength * 0.3;
      final cp2x = math.cos(angle + 0.3) * petalWidth * 0.5;
      final cp2y = math.sin(angle + 0.3) * petalWidth * 0.5;
      final endx = math.cos(angle) * petalLength;
      final endy = math.sin(angle) * petalLength;
      final cp3x = math.cos(angle - 0.3) * petalWidth * 0.5;
      final cp3y = math.sin(angle - 0.3) * petalWidth * 0.5;

      singlePetal.cubicTo(cp1x, cp1y, cp2x, cp2y, endx, endy);
      singlePetal.cubicTo(cp3x, cp3y, cp1x, cp1y, 0, 0);
      petalPath.addPath(singlePetal, Offset.zero);
    }

    canvas.drawPath(petalPath, petalPaint);

    final centerPaint = Paint()
      ..color = const Color(0xFFFFD700).withOpacity(petal.opacity * 0.6)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset.zero, petal.size * 0.15, centerPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class CircularTimerPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  CircularTimerPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 24.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final borderRadius = 24.0;
    final rect = Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    final path = Path()..addRRect(rrect);
    final pathMetrics = path.computeMetrics().first;
    final totalLength = pathMetrics.length;
    final drawLength = totalLength * progress;

    final extractPath = pathMetrics.extractPath(0, drawLength);
    canvas.drawPath(extractPath, paint);
  }

  @override
  bool shouldRepaint(covariant CircularTimerPainter oldDelegate) {
    return oldDelegate.animation != animation || oldDelegate.color != color;
  }
}

// Confetti animation classes
class ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  double size;
  Color color;
  double gravity;
  double drag;
  double initialX;

  ConfettiParticle()
      : x = 200 + (math.Random().nextDouble() - 0.5) * 100,
        y = 100,
        vx = (math.Random().nextDouble() - 0.5) * 8,
        vy = -math.Random().nextDouble() * 6 - 2,
        rotation = math.Random().nextDouble() * 2 * math.pi,
        rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.04,
        size = math.Random().nextDouble() * 8 + 4,
        gravity = 0.08,
        drag = 0.995,
        initialX = 200 + (math.Random().nextDouble() - 0.5) * 100,
        color = _getRandomConfettiColor();

  static Color _getRandomConfettiColor() {
    List<Color> colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.orange,
      Colors.purple,
      Colors.pink,
      Colors.teal,
      Colors.amber,
      Colors.cyan,
    ];
    return colors[math.Random().nextInt(colors.length)];
  }

  void update() {
    x += vx * 0.3;
    y += vy * 0.3;
    vy += gravity * 0.3;
    rotation += rotationSpeed * 0.3;
    
    vx *= drag;
    vx += math.sin(y * 0.003) * 0.02;
  }

  void resetToTop() {
    x = initialX + (math.Random().nextDouble() - 0.5) * 100;
    y = -20;
    vx = (math.Random().nextDouble() - 0.5) * 8;
    vy = -math.Random().nextDouble() * 6 - 2;
    rotation = math.Random().nextDouble() * 2 * math.pi;
    rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.04;
    drag = 0.995;
  }

  void reset() {
    x = 200 + (math.Random().nextDouble() - 0.5) * 100;
    y = 100;
    vx = (math.Random().nextDouble() - 0.5) * 8;
    vy = -math.Random().nextDouble() * 6 - 2;
    rotation = math.Random().nextDouble() * 2 * math.pi;
    rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.04;
    drag = 0.995;
    initialX = x;
  }

  void resetWithPosition(double centerX, double centerY) {
    initialX = centerX;
    x = centerX + (math.Random().nextDouble() - 0.5) * 80;
    y = centerY;
    vx = (math.Random().nextDouble() - 0.5) * 8;
    vy = -math.Random().nextDouble() * 6 - 2;
    rotation = math.Random().nextDouble() * 2 * math.pi;
    rotationSpeed = (math.Random().nextDouble() - 0.5) * 0.04;
    drag = 0.995;
  }
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;

  ConfettiPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      canvas.save();
      canvas.translate(particle.x, particle.y);
      canvas.rotate(particle.rotation);

      final paint = Paint()
        ..color = particle.color
        ..style = PaintingStyle.fill;

      final shapeType = (particle.x + particle.y).toInt() % 3;
      
      switch (shapeType) {
        case 0:
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: particle.size,
              height: particle.size * 1.5,
            ),
            paint,
          );
          break;
        case 1:
          canvas.drawCircle(
            Offset.zero,
            particle.size * 0.8,
            paint,
          );
          break;
        case 2:
          final path = Path();
          path.moveTo(0, -particle.size);
          path.lineTo(particle.size * 0.8, particle.size);
          path.lineTo(-particle.size * 0.8, particle.size);
          path.close();
          canvas.drawPath(path, paint);
          break;
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}