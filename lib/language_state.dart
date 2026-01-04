import 'package:flutter/material.dart';

class LanguageState extends ChangeNotifier {
  static final LanguageState _instance = LanguageState._internal();
  factory LanguageState() => _instance;
  LanguageState._internal();

  static const String _defaultLang = 'Select Language';
  String _selectedLanguage = _defaultLang;

  String get selectedLanguage => _selectedLanguage;
  String get defaultLanguage => _defaultLang;

  bool get hasLanguageSelected => _selectedLanguage != _defaultLang;

  void setLanguage(String language) {
    if (_selectedLanguage != language) {
      _selectedLanguage = language;
      notifyListeners();
    }
  }

  void resetLanguage() {
    if (_selectedLanguage != _defaultLang) {
      _selectedLanguage = _defaultLang;
      notifyListeners();
    }
  }

  // Get language-specific colors for UI theming
  Map<String, dynamic> getLanguageTheme() {
    switch (_selectedLanguage) {
      case 'Japanese':
        return {
          'primary': const Color(0xFFD32F2F), // Red
          'secondary': const Color(0xFFFF6B00),
          'gradient': [const Color(0xFFD32F2F), const Color(0xFFFF6B00), const Color(0xFFFFE100)],
        };
      case 'Mandarin':
        return {
          'primary': const Color(0xFFFF8F00), // Orange
          'secondary': const Color(0xFFFFC107),
          'gradient': [const Color(0xFFFF8F00), const Color(0xFFFFC107)],
        };
      case 'French':
        return {
          'primary': const Color(0xFF1976D2), // Blue
          'secondary': const Color(0xFF03A9F4),
          'gradient': [const Color(0xFF1976D2), const Color(0xFF03A9F4)],
        };
      case 'Spanish':
        return {
          'primary': const Color(0xFF388E3C), // Green
          'secondary': const Color(0xFF4CAF50),
          'gradient': [const Color(0xFF388E3C), const Color(0xFF4CAF50)],
        };
      default:
        return {
          'primary': const Color(0xFF0A4C6A),
          'secondary': const Color(0xFF0B3B58),
          'gradient': [const Color(0xFF0A4C6A), const Color(0xFF0B3B58)],
        };
    }
  }

  // Available languages list
  static const List<String> availableLanguages = [
    _defaultLang,
    'Japanese',
    'Mandarin',
    'French',
    'Spanish',
  ];
}
