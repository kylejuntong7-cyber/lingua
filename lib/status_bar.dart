
import 'package:flutter/material.dart';

class StatusBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const StatusBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: const Color.fromARGB(255, 10, 77, 106),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () => onItemTapped(0),
            child: selectedIndex == 0
                ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    padding: EdgeInsets.all(6),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [const Color.fromARGB(255, 255, 174, 0), const Color.fromARGB(255, 255, 225, 0)],
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                  )
                : Icon(Icons.person, color: Colors.white),
          ),
          GestureDetector(
            onTap: () => onItemTapped(1),
            child: selectedIndex == 1
                ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    padding: EdgeInsets.all(6),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [const Color.fromARGB(255, 255, 174, 0), const Color.fromARGB(255, 255, 225, 0)],
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.sports_esports, color: Colors.white),
                    ),
                  )
                : Icon(Icons.sports_esports, color: Colors.white),
          ),
          GestureDetector(
            onTap: () => onItemTapped(2),
            child: selectedIndex == 2
                ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    padding: EdgeInsets.all(6),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [const Color.fromARGB(255, 255, 174, 0), const Color.fromARGB(255, 255, 225, 0)],
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.home, color: Colors.white),
                    ),
                  )
                : Icon(Icons.home, color: Colors.white),
          ),
          GestureDetector(
            onTap: () => onItemTapped(3),
            child: selectedIndex == 3
                ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    padding: EdgeInsets.all(6),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [const Color.fromARGB(255, 255, 174, 0), const Color.fromARGB(255, 255, 225, 0)],
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.music_note, color: Colors.white),
                    ),
                  )
                : Icon(Icons.music_note, color: Colors.white),
          ),
          GestureDetector(
            onTap: () => onItemTapped(4),
            child: selectedIndex == 4
                ? Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    padding: EdgeInsets.all(6),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [const Color.fromARGB(255, 255, 174, 0), const Color.fromARGB(255, 255, 225, 0)],
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      child: Icon(Icons.settings, color: Colors.white),
                    ),
                  )
                : Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
