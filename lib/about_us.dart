import 'package:flutter/material.dart';
import 'home_page.dart';
import 'assessment_screen.dart';
import 'profile.dart';
import 'settings.dart';
import 'japanese_screen.dart';
import 'mandarin_screen.dart';
import 'french_screen.dart';
import 'spanish_screen.dart';
import 'language_state.dart';
import 'enhanced_navbar.dart';
import 'japan_assessment.dart';
import 'mandarin_assessment.dart';
import 'french_assessment.dart';
import 'spanish_assessment.dart';
import 'exit_confirmation_dialog.dart';
import 'package:lingua/custom_text.dart';

class AboutUsPainter extends CustomPainter {
  final double animationValue;

  const AboutUsPainter({this.animationValue = 0.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Enhanced warm gradient background (Deep Orange to Vibrant Orange)
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          const Color.fromARGB(255, 170, 49, 12), // Deep Orange
          const Color.fromARGB(255, 160, 43, 8), // Medium Orange
          const Color.fromARGB(255, 161, 39, 1), // Vibrant Orange
          const Color.fromARGB(255, 118, 10, 10), // Bright Orange
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Abstract wave shapes with more depth
    final shapePaint1 = Paint()..color = Colors.white.withOpacity(0.08);

    final path1 = Path()
      ..moveTo(0, size.height * 0.3)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.25,
        size.width,
        size.height * 0.35,
      )
      ..lineTo(size.width, size.height * 0.45)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.4,
        0,
        size.height * 0.45,
      )
      ..close();

    canvas.drawPath(path1, shapePaint1);

    // Add animated geometric shapes (circles and triangles)
    final geometryPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Animated circles
    for (int i = 0; i < 5; i++) {
      final progress = (animationValue * 2 + i * 0.4) % 1.0;
      final x = size.width * (0.15 + i * 0.2);
      final y = size.height * (0.15 + progress * 0.4);
      final radius = 25.0 + (i % 3) * 15;

      canvas.drawCircle(Offset(x, y), radius, geometryPaint);
    }

    // Animated triangles
    for (int i = 0; i < 4; i++) {
      final progress = (animationValue * 1.5 + i * 0.5) % 1.0;
      final x = size.width * (0.2 + i * 0.25);
      final y = size.height * (0.55 + progress * 0.35);
      final size1 = 30.0 + (i % 2) * 20;
      final rotation = progress * 3.14159 * 2;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rotation);

      final trianglePath = Path()
        ..moveTo(0, -size1)
        ..lineTo(size1 * 0.866, size1 * 0.5)
        ..lineTo(-size1 * 0.866, size1 * 0.5)
        ..close();

      canvas.drawPath(trianglePath, geometryPaint);
      canvas.restore();
    }

    // Add large floating bubbles with subtle pulse
    final bubblePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 10; i++) {
      final offset = (animationValue + i * 0.2) % 2.0;
      final pulse = (animationValue * 3 + i * 0.5) % 1.0;
      final scale = 1.0 + (pulse * 0.3);

      final x = (i % 4) * size.width * 0.3 + size.width * 0.05;
      final y = (i ~/ 4) * size.height * 0.25 + offset * 50;
      final radius = (25.0 + (i % 3) * 20) * scale;

      // Create radial gradient for each bubble
      bubblePaint.shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.06),
          Colors.white.withOpacity(0.02),
          Colors.transparent,
        ],
        stops: const [0.0, 0.7, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(x, y), radius: radius));

      canvas.drawCircle(Offset(x, y), radius, bubblePaint);
    }

    // Add sparkle effect - small twinkling dots
    final sparklePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final twinkle = ((animationValue * 4 + i * 0.3) % 1.0);
      final opacity = twinkle > 0.5 ? (1.0 - twinkle) * 2 : twinkle * 2;

      sparklePaint.color = Colors.white.withOpacity(opacity * 0.6);

      final x = (i * 37) % size.width.toInt();
      final y = (i * 53) % size.height.toInt();

      canvas.drawCircle(
        Offset(x.toDouble(), y.toDouble()),
        2.0 + opacity * 2,
        sparklePaint,
      );
    }

    // Add glow effect on wave
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withOpacity(0.15),
          Colors.white.withOpacity(0.08),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, size.height * 0.28, size.width, 80));

    final glowPath = Path()
      ..moveTo(0, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.23,
        size.width,
        size.height * 0.33,
      )
      ..lineTo(size.width, size.height * 0.37)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.32,
        0,
        size.height * 0.37,
      )
      ..close();

    canvas.drawPath(glowPath, glowPaint);
  }

  @override
  bool shouldRepaint(AboutUsPainter oldDelegate) =>
      animationValue != oldDelegate.animationValue;
}

class ResearcherInfo {
  final String name;
  final String role;
  final String description;
  final String imagePath;
  final String email;
  final String mobile;
  final String facebook;
  final String linkedin;
  final String github;

  ResearcherInfo({
    required this.name,
    required this.role,
    required this.description,
    required this.imagePath,
    this.email = '',
    this.mobile = '',
    this.facebook = '',
    this.linkedin = '',
    this.github = '',
  });
}

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen>
    with TickerProviderStateMixin, ExitConfirmationMixin {
  int _selectedIndex = 3;
  final String _logoText = "LINGUA LEARN";
  late AnimationController _logoController;
  late AnimationController _contentController;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;
  late List<Animation<double>> _letterAnimations;
  final LanguageState _languageState = LanguageState();

  // Team members data
  final List<ResearcherInfo> _teamMembers = [
    ResearcherInfo(
      name: 'Jonas Bartolay',
      role: 'Lead Researcher',
      description:
          'Specializes in language acquisition and cognitive learning methodologies.',
      imagePath: 'assets/images/male_avatar.png',
      email: 'jonas.bartolay@lingualearn.com',
      mobile: '+63 912 345 6789',
      facebook: 'facebook.com/jonasbartolay',
      linkedin: 'linkedin.com/in/jonasbartolay',
      github: 'github.com/jonasbartolay',
    ),
    ResearcherInfo(
      name: 'Raymond Kyle Juntong',
      role: 'Creative Director',
      description:
          'Expert in UI/UX design and creating intuitive user experiences.',
      imagePath: 'assets/images/male_avatar.png',
      email: 'kyle.juntong@lingualearn.com',
      mobile: '+63 923 456 7890',
      facebook: 'facebook.com/kylejuntong',
      linkedin: 'linkedin.com/in/kylejuntong',
      github: 'github.com/kylejuntong',
    ),
    ResearcherInfo(
      name: 'Glerisse Venn Alba',
      role: 'Content Architect',
      description:
          'Technical writer and documentation specialist ensuring clear and comprehensive guides.',
      imagePath: 'assets/images/female_avatar.png',
      email: 'venn.alba@lingualearn.com',
      mobile: '+63 934 567 8901',
      facebook: 'facebook.com/glerissealba',
      linkedin: 'linkedin.com/in/glerissealba',
      github: 'github.com/glerissealba',
    ),
    ResearcherInfo(
      name: 'Jay Peñon',
      role: 'Technical Specialist',
      description:
          'Backend developer and technical support expert ensuring robust application performance.',
      imagePath: 'assets/images/male_avatar.png',
      email: 'jay.penon@lingualearn.com',
      mobile: '+63 945 678 9012',
      facebook: 'facebook.com/jaypenon',
      linkedin: 'linkedin.com/in/jaypenon',
      github: 'github.com/jaypenon',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Background animation controller
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(
      _backgroundController,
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
    _contentController.forward();

    _languageState.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _contentController.dispose();
    _backgroundController.dispose();
    _languageState.removeListener(() {});
    super.dispose();
  }

  void _navigateWithFade(BuildContext context, Widget targetPage) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => targetPage,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        _navigateWithFade(context, const ProfileScreen());
        break;
      case 1:
        Widget assessmentScreen;
        switch (_languageState.selectedLanguage) {
          case 'Japanese':
            assessmentScreen =
                const JapaneseAssessmentScreen(selectedLanguage: 'Japanese');
            break;
          case 'Mandarin':
            assessmentScreen =
                const MandarinAssessmentScreen(selectedLanguage: 'Mandarin');
            break;
          case 'French':
            assessmentScreen =
                const FrenchAssessmentScreen(selectedLanguage: 'French');
            break;
          case 'Spanish':
            assessmentScreen =
                const SpanishAssessmentScreen(selectedLanguage: 'Spanish');
            break;
          default:
            assessmentScreen = AssessmentScreen(
                selectedLanguage: _languageState.selectedLanguage);
        }
        _navigateWithFade(context, assessmentScreen);
        break;
      case 2:
        Widget targetScreen;
        switch (_languageState.selectedLanguage) {
          case 'Japanese':
            targetScreen = const JapaneseScreen();
            break;
          case 'Mandarin':
            targetScreen = const MandarinScreen();
            break;
          case 'French':
            targetScreen = const FrenchScreen();
            break;
          case 'Spanish':
            targetScreen = const SpanishScreen();
            break;
          default:
            targetScreen = const HomeScreen();
        }
        _navigateWithFade(context, targetScreen);
        break;
      case 3:
        break;
      case 4:
        _navigateWithFade(context, const SettingsScreen());
        break;
    }
  }

  void _showResearcherDetails(ResearcherInfo researcher) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color.fromARGB(255, 180, 52, 15),
              const Color.fromARGB(255, 150, 40, 10),
              const Color.fromARGB(255, 130, 30, 8),
              const Color.fromARGB(255, 100, 20, 5),
            ],
            stops: const [0.0, 0.35, 0.65, 1.0],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Stack(
          children: [
            // Large decorative circle - top right
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFFFB300).withOpacity(0.15),
                      const Color(0xFFFFB300).withOpacity(0.08),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
            // Large decorative circle - bottom left
            Positioned(
              bottom: -120,
              left: -120,
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFFF6F00).withOpacity(0.12),
                      const Color(0xFFFF6F00).withOpacity(0.06),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
            // Medium circle - middle right
            Positioned(
              top: 200,
              right: -50,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withOpacity(0.08),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Small floating circles and shapes
            Positioned(
              top: 120,
              left: 40,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.15),
                    width: 2,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 350,
              left: 60,
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
            ),
            Positioned(
              bottom: 200,
              right: 50,
              child: Transform.rotate(
                angle: 0.5,
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.12),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 280,
              left: 30,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFB300).withOpacity(0.1),
                ),
              ),
            ),
            // Additional decorative shapes
            Positioned(
              top: 180,
              right: 80,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            Positioned(
              top: 280,
              right: 30,
              child: Transform.rotate(
                angle: 0.8,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFFB300).withOpacity(0.15),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 420,
              left: 30,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.12),
                    width: 2,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 350,
              left: 80,
              child: Transform.rotate(
                angle: 1.2,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 150,
              left: 70,
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFF6F00).withOpacity(0.08),
                ),
              ),
            ),
            Positioned(
              top: 240,
              left: 20,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFFB300).withOpacity(0.12),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 320,
              right: 60,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.07),
                ),
              ),
            ),
            Positioned(
              bottom: 240,
              right: 90,
              child: Transform.rotate(
                angle: 0.3,
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 100,
              right: 110,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFB300).withOpacity(0.09),
                ),
              ),
            ),
            Positioned(
              top: 160,
              left: 100,
              child: Transform.rotate(
                angle: 1.5,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.08),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 320,
              right: 40,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.11),
                    width: 1.5,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 460,
              right: 100,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            // Main content
            Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.5),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFFB300).withOpacity(0.3),
                        Colors.transparent,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(
                      color: const Color(0xFFFFD700),
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      researcher.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey[800]!,
                                Colors.grey[900]!,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 60,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomText(
                  researcher.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFD700),
                        Color(0xFFFFB300),
                        Color(0xFFFF6F00)
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withOpacity(0.4),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: CustomText(
                    researcher.role,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: CustomText(
                    researcher.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.95),
                      height: 1.5,
                      shadows: const [
                        Shadow(
                          color: Colors.black12,
                          offset: Offset(0, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.25),
                          Colors.white.withOpacity(0.15),
                          Colors.white.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.4), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFFB300),
                                      Color(0xFFFF6F00)
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.contact_mail,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const CustomText(
                                'Contact Information',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          if (researcher.email.isNotEmpty)
                            _buildContactItem(
                              Icons.email,
                              'Email',
                              researcher.email,
                            ),
                          if (researcher.mobile.isNotEmpty)
                            _buildContactItem(
                              Icons.phone,
                              'Mobile',
                              researcher.mobile,
                            ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFFB300),
                                      Color(0xFFFF6F00)
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.share,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const CustomText(
                                'Social Media',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          if (researcher.facebook.isNotEmpty)
                            _buildContactItem(
                              Icons.facebook,
                              'Facebook',
                              researcher.facebook,
                            ),
                          if (researcher.linkedin.isNotEmpty)
                            _buildContactItem(
                              Icons.work,
                              'LinkedIn',
                              researcher.linkedin,
                            ),
                          if (researcher.github.isNotEmpty)
                            _buildContactItem(
                              Icons.code,
                              'GitHub',
                              researcher.github,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.2),
              Colors.white.withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFB300)],
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withOpacity(0.8),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 3),
                  CustomText(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 20, 5, 2)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Very deep shadow - nearly black orange
                Transform.translate(
                  offset: Offset(0, offset * 0.3),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 40, 10, 5)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Deep shadow layer - very dark orange-red
                Transform.translate(
                  offset: Offset(0, offset * 0.5),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 80, 15, 8)
                            .withOpacity(0.95),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Mid shadow layer - dark orange
                Transform.translate(
                  offset: Offset(0, offset * 0.7),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.fill
                        ..color = const Color.fromARGB(255, 118, 10, 10)
                            .withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Outer stroke layer - dark stroke that moves with animation
                Transform.translate(
                  offset: Offset(0, offset * 0.85),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 5
                        ..color = const Color.fromARGB(255, 100, 20, 5)
                            .withOpacity(0.8),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Inner stroke - also moves with animation
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 3
                        ..color = const Color.fromARGB(255, 140, 35, 10),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                // Animated gold letter with enhanced glow
                Transform.translate(
                  offset: Offset(0, offset),
                  child: CustomText(
                    letter,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFD700),
                      letterSpacing: 1,
                      shadows: [
                        Shadow(
                            color: Color(0xFFFFD700),
                            offset: Offset(0, 0),
                            blurRadius: 25),
                        Shadow(
                            color: Color(0xFFFFB300),
                            offset: Offset(0, 0),
                            blurRadius: 15),
                        Shadow(
                            color: Color(0xFFFF6F00),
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

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.15),
            Colors.white.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFB300).withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                CustomText(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResearcherCard(ResearcherInfo researcher) {
    return GestureDetector(
      onTap: () => _showResearcherDetails(researcher),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFFB300),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  researcher.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[800],
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    researcher.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    researcher.role,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFFB300),
                    ),
                  ),
                  const SizedBox(height: 6),
                  CustomText(
                    researcher.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.touch_app,
                        size: 14,
                        color: const Color(0xFFFFB300),
                      ),
                      const SizedBox(width: 4),
                      CustomText(
                        'Tap for more info',
                        style: TextStyle(
                          fontSize: 11,
                          color: const Color(0xFFFFB300),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildWithExitConfirmation(
      Scaffold(
        body: AnimatedBuilder(
          animation: _backgroundAnimation,
          builder: (context, child) {
            return CustomPaint(
              painter: AboutUsPainter(
                animationValue: _backgroundAnimation.value,
              ),
              child: child,
            );
          },
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: _buildAnimatedLogo(),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: FadeTransition(
                    opacity: _contentController,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFFB300),
                                      Color(0xFFFF6F00)
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFFFB300)
                                          .withOpacity(0.4),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.translate,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const CustomText(
                                'About Lingua Learn',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 16),
                              CustomText(
                                'Lingua Learn is a mobile language learning platform designed to help learners explore and practice Japanese, Mandarin, French, and Spanish.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 15,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildFeatureItem(
                          Icons.palette,
                          'Visual Design',
                          'Engaging interface with modern aesthetics',
                        ),
                        _buildFeatureItem(
                          Icons.public,
                          'Cultural Trivia',
                          'Learn about cultures while mastering languages',
                        ),
                        _buildFeatureItem(
                          Icons.touch_app,
                          'User-Friendly',
                          'Intuitive navigation for seamless learning',
                        ),
                        _buildFeatureItem(
                          Icons.code,
                          'Built with Flutter',
                          'Cross-platform technology for the best experience',
                        ),
                        const SizedBox(height: 32),
                        // Researchers Section
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.3)),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFFFB300),
                                          Color(0xFFFF6F00)
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.groups,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const CustomText(
                                    'Development Team',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              ..._teamMembers
                                  .map((member) => _buildResearcherCard(member))
                                  ,
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                EnhancedNavBar(
                  selectedIndex: _selectedIndex,
                  onItemTapped: _onItemTapped,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
