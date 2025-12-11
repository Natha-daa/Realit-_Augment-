// lib/core/themes/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Couleurs principales
  static const Color primary = Color(0xFF1E88E5);
  static const Color primaryDark = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFFE3F2FD);

  static const Color accent = Color(0xFFFFC107);
  static const Color accentDark = Color(0xFFFFB300);
  static const Color accentLight = Color(0xFFFFF8E1);

  // Couleurs de statut
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E9);

  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFDEDED);

  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFF3E0);

  // Échelle de gris (Tailwind équivalent)
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  // Couleurs de fond
  static const Color background = Color(0xFFF9FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1F2937);

  // Couleurs de texte
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textInverse = Color(0xFFFFFFFF);
  static const Color textDisabled = Color(0xFFD1D5DB);

  // Couleurs de bordure
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color borderMedium = Color(0xFFD1D5DB);
  static const Color borderDark = Color(0xFF9CA3AF);

  // Couleurs fonctionnelles
  static const Color overlay = Color(0x33000000);
  static const Color shadow = Color(0x0A000000);

  // Couleurs de catégories
  static const Color nature = Color(0xFF4CAF50);
  static const Color animals = Color(0xFFFF9800);
  static const Color house = Color(0xFF1E88E5);
  static const Color food = Color(0xFFE91E63);
  static const Color clothes = Color(0xFF9C27B0);
  static const Color conversations = Color(0xFFFFC107);

  // Méthode utilitaire pour obtenir la couleur d'une catégorie
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'nature':
        return nature;
      case 'animals':
        return animals;
      case 'house':
        return house;
      case 'food':
        return food;
      case 'clothes':
        return clothes;
      case 'conversations':
        return conversations;
      default:
        return primary;
    }
  }
}
