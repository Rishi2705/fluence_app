import 'package:flutter/material.dart';

/// App Colors Class
/// 
/// This class contains all the colors used throughout the app.
/// When you want to change colors, modify them here and they will
/// be reflected throughout the entire application.
class AppColors {
  // Prevent instantiation
  AppColors._();

  // Primary Colors - Fluence Cashback Golden Theme
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color primaryGoldDark = Color(0xFFB8860B);
  static const Color primaryGoldLight = Color(0xFFFFD700);
  
  // Secondary Colors - Orange Accent
  static const Color secondaryOrange = Color(0xFFFF9F00);
  static const Color secondaryOrangeDark = Color(0xFFE68900);
  static const Color secondaryOrangeLight = Color(0xFFFFA726);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);
  
  // Social Media Brand Colors
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color tiktokBlack = Color(0xFF000000);
  static const Color instagramPink = Color(0xFFE4405F);
  static const Color phoneGreen = Color(0xFF25D366);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Background Colors - Cream and Warm Tones
  static const Color backgroundLight = Color(0xFFFFFAF0); // Cream background
  static const Color backgroundDark = Color(0xFF1A1A1A);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color creamBackground = Color(0xFFFFF8F0); // Splash screen cream
  
  // Text Colors
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB3B3B3);
  
  // Border Colors
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF424242);
  
  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x1AFFFFFF);

  /// Light Theme Color Scheme
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primaryGold,
    onPrimary: white,
    secondary: secondaryOrange,
    onSecondary: white,
    tertiary: primaryGoldLight,
    onTertiary: black,
    error: error,
    onError: white,
    surface: surfaceLight,
    onSurface: textPrimaryLight,
    background: backgroundLight,
    onBackground: textPrimaryLight,
    outline: borderLight,
    outlineVariant: grey300,
    shadow: shadowLight,
    surfaceVariant: grey100,
    onSurfaceVariant: textSecondaryLight,
  );

  /// Dark Theme Color Scheme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primaryGoldLight,
    onPrimary: black,
    secondary: secondaryOrangeLight,
    onSecondary: black,
    tertiary: primaryGold,
    onTertiary: white,
    error: error,
    onError: white,
    surface: surfaceDark,
    onSurface: textPrimaryDark,
    background: backgroundDark,
    onBackground: textPrimaryDark,
    outline: borderDark,
    outlineVariant: grey600,
    shadow: shadowDark,
    surfaceVariant: grey800,
    onSurfaceVariant: textSecondaryDark,
  );
}