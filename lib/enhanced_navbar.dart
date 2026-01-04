import 'package:flutter/material.dart';

class EnhancedNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const EnhancedNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  State<EnhancedNavBar> createState() => _EnhancedNavBarState();
}

class _EnhancedNavBarState extends State<EnhancedNavBar>
    with TickerProviderStateMixin {
  late AnimationController _rippleController;
  late AnimationController _bounceController;
  int _lastTappedIndex = -1;

  final List<NavItem> _navItems = [
    NavItem(icon: Icons.person, label: 'Profile'),
    NavItem(icon: Icons.assignment, label: 'Assessment'),
    NavItem(icon: Icons.home, label: 'Home'),
    NavItem(icon: Icons.info, label: 'About'),
    NavItem(icon: Icons.settings, label: 'Settings'),
  ];

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _rippleController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _handleTap(int index) {
    setState(() {
      _lastTappedIndex = index;
    });
    _rippleController.forward(from: 0);
    _bounceController.forward(from: 0).then((_) {
      _bounceController.reverse();
    });
    widget.onItemTapped(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF0D1B2A).withOpacity(0.98),
            const Color(0xFF0A1628).withOpacity(0.98),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 5,
            offset: const Offset(0, -8),
          ),
          BoxShadow(
            color: const Color(0xFFFFB300).withOpacity(0.05),
            blurRadius: 20,
            spreadRadius: -5,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Animated indicator line
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutExpo,
            left:
                (MediaQuery.of(context).size.width / 5) * widget.selectedIndex,
            top: 0,
            child: Container(
              width: MediaQuery.of(context).size.width / 5,
              height: 3,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.transparent,
                    Color(0xFFFFB300),
                    Color(0xFFFFD54F),
                    Color(0xFFFFB300),
                    Colors.transparent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withOpacity(0.6),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // Navigation items
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              return _buildNavItem(index, _navItems[index]);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, NavItem item) {
    final bool isSelected = widget.selectedIndex == index;
    final bool isLastTapped = _lastTappedIndex == index;

    return GestureDetector(
      onTap: () => _handleTap(index),
      child: AnimatedBuilder(
        animation: Listenable.merge([_rippleController, _bounceController]),
        builder: (context, child) {
          final double rippleScale =
              isLastTapped ? 1.0 + (_rippleController.value * 0.3) : 1.0;
          final double rippleOpacity =
              isLastTapped ? 1.0 - _rippleController.value : 0.0;
          final double bounceScale =
              isLastTapped ? 1.0 - (_bounceController.value * 0.15) : 1.0;

          return SizedBox(
            width: 70,
            height: 70,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Ripple effect
                if (isLastTapped)
                  Transform.scale(
                    scale: rippleScale,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFFFFB300)
                                .withOpacity(rippleOpacity * 0.3),
                            const Color(0xFFFFB300).withOpacity(0),
                          ],
                        ),
                      ),
                    ),
                  ),

                // Main icon container
                Transform.scale(
                  scale: bounceScale,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: isSelected ? 56 : 48,
                    height: isSelected ? 56 : 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFFFFB300), Color(0xFFFF6F00)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: isSelected ? null : Colors.white.withOpacity(0.08),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: const Color(0xFFFFB300).withOpacity(0.5),
                                blurRadius: 20,
                                spreadRadius: 3,
                              ),
                              BoxShadow(
                                color: const Color(0xFFFF6F00).withOpacity(0.3),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          color: Colors.white,
                          size: isSelected ? 26 : 22,
                        ),
                        if (isSelected) ...[
                          const SizedBox(height: 2),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                // Hover glow effect
                if (!isSelected)
                  Positioned.fill(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: 0.0,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withOpacity(0.1),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class NavItem {
  final IconData icon;
  final String label;

  NavItem({required this.icon, required this.label});
}
