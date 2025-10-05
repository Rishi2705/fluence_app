/// App Spacing Constants
/// 
/// This class contains spacing values used throughout the app.
/// Use these constants for consistent spacing and padding.
class AppSpacing {
  // Prevent instantiation
  AppSpacing._();

  // Base spacing unit
  static const double base = 8.0;
  
  // Common spacing values
  static const double xs = base * 0.5;    // 4.0
  static const double sm = base;          // 8.0
  static const double md = base * 2;      // 16.0
  static const double lg = base * 3;      // 24.0
  static const double xl = base * 4;      // 32.0
  static const double xxl = base * 5;     // 40.0
  static const double xxxl = base * 6;    // 48.0
  
  // Specific use-case spacing
  static const double cardPadding = md;
  static const double screenPadding = md;
  static const double sectionSpacing = lg;
  static const double buttonSpacing = sm;
  static const double iconSpacing = sm;
  
  // List spacing
  static const double listItemSpacing = sm;
  static const double listSectionSpacing = lg;
  
  // Form spacing
  static const double formFieldSpacing = md;
  static const double formSectionSpacing = lg;
}

/// App Border Radius Constants
/// 
/// This class contains border radius values used throughout the app.
class AppBorderRadius {
  // Prevent instantiation
  AppBorderRadius._();

  // Common border radius values
  static const double none = 0.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double circular = 50.0;
  
  // Specific use-case border radius
  static const double button = sm;
  static const double card = md;
  static const double modal = lg;
  static const double avatar = circular;
}

/// App Elevation Constants
/// 
/// This class contains elevation values used throughout the app.
class AppElevation {
  // Prevent instantiation
  AppElevation._();

  // Common elevation values
  static const double none = 0.0;
  static const double low = 2.0;
  static const double medium = 4.0;
  static const double high = 8.0;
  static const double higher = 12.0;
  static const double highest = 16.0;
  
  // Specific use-case elevations
  static const double card = low;
  static const double button = medium;
  static const double modal = high;
  static const double drawer = highest;
}

/// App Icon Sizes
/// 
/// This class contains icon size values used throughout the app.
class AppIconSizes {
  // Prevent instantiation
  AppIconSizes._();

  // Common icon sizes
  static const double xs = 12.0;
  static const double sm = 16.0;
  static const double md = 24.0;
  static const double lg = 32.0;
  static const double xl = 40.0;
  static const double xxl = 48.0;
  
  // Specific use-case icon sizes
  static const double appBar = md;
  static const double button = sm;
  static const double listItem = md;
  static const double avatar = xl;
}