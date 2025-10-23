import 'package:flutter/material.dart';

class AppColors {
  // Principales
  static const primaryGreen = Color(0xFF2E7D32);
  static const primaryGreenDark = Color(0xFF1B5E20);
  static const secondaryYellow = Color(0xFFF7FCD5);
  
  // Textos
  static const textPrimary = Color(0xFF333333);
  static const textSecondary = Color(0xFF666666);
  static const textTertiary = Color(0xFF999999);
  static const textBlack = Color(0xFF000000);
  
  // Fondos
  static const backgroundWhite = Color(0xFFFFFFFF);
  static const backgroundGrayLight = Color(0xFFF5F5F5);
  static const backgroundGray = Color(0xFFEEEEEE);
  
  // Bordes
  static const borderGray = Color(0xFFE0E0E0);
  static const borderLight = Color(0xFFF0F0F0);
  
  // Estados
  static const successGreen = Color(0xFF2E7D32);
  static const errorRed = Color(0xFFDC2626);
  static const warningOrange = Color(0xFFF59E0B);
  
  // Gradientes
  static const greenLightGradient = LinearGradient(
    colors: [Color(0xFFE8F5E8), Color(0xFFF0F8F0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Colores específicos para componentes
  static const deliveryCardBackground = Color(0xFFFEFEFE);
  static const promoBadgeBackground = Color(0xFFFFEB3B);
  static const promoBadgeText = Color(0xFFDC2626);
  static const mapPinRed = Color(0xFFDC2626);
}
