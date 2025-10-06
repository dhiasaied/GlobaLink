import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);
  
  // Secondary colors
  static const Color secondary = Color(0xFFEC4899); // Pink
  static const Color secondaryDark = Color(0xFFDB2777);
  static const Color secondaryLight = Color(0xFFF472B6);
  
  // Accent colors
  static const Color accent = Color(0xFF10B981); // Emerald
  static const Color accentDark = Color(0xFF059669);
  static const Color accentLight = Color(0xFF34D399);
  
  // Neutral colors
  static const Color background = Color(0xFFFFFFFF); // Pure white background
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color card = Color(0xFFFFFFFF);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1A1A1A); // Darker for better contrast on white
  static const Color textSecondary = Color(0xFF4A4A4A); // Darker secondary text
  static const Color textTertiary = Color(0xFF6B6B6B); // Darker tertiary text
  
  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Dark theme colors
  static const Color backgroundDark = Color(0xFF1A1A1A);
  static const Color surfaceDarkTheme = Color(0xFF2A2A2A);
  static const Color cardDark = Color(0xFF3A3A3A);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);
  static const Color textTertiaryDark = Color(0xFF808080);
  
  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6366F1),
      Color(0xFF8B5CF6),
      Color(0xFFEC4899),
    ],
  );
  
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6366F1),
      Color(0xFF8B5CF6),
    ],
  );
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textTertiary,
  );
  
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    color: AppColors.textTertiary,
  );
}

class AppSizes {
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  
  static const double iconS = 16.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;
}

class AppStrings {
  static const String appName = 'GlobaLink';
  static const String appSlogan = 'Connect to the world';
  static const String appTagline = 'Meet people who share your vibes and languages';
  
  // Auth
  static const String continueWithGoogle = 'Continue with Google';
  static const String termsAndPrivacy = 'By continuing, you accept our Terms of Use and Privacy Policy';
  
  // Location
  static const String whereAreYou = 'Where are you?';
  static const String enableLocation = 'Enable location';
  static const String locationDescription = 'Share your location to discover nearby profiles';
  
  // Navigation
  static const String chatTab = 'Chat';
  static const String spotlightTab = 'Spotlight';
  static const String swipeTab = 'Swipe';
  static const String friendsTab = 'Friends';
  static const String profileTab = 'My Profile';
  
  // Common
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String save = 'Save';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String share = 'Share';
  static const String like = 'Like';
  static const String pass = 'Pass';
  static const String superLike = 'Super Like';
  static const String madeWithLove = 'Made with ❤';
}

// Non‑gradient design system helpers
class AppShadows {
  static List<BoxShadow> get subtle => [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 8,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get medium => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 16,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get strong => [
    BoxShadow(
      color: Colors.black.withOpacity(0.12),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 12),
    ),
  ];
}

class AppBorders {
  static BorderRadius get radiusS => BorderRadius.circular(AppSizes.radiusS);
  static BorderRadius get radiusM => BorderRadius.circular(AppSizes.radiusM);
  static BorderRadius get radiusL => BorderRadius.circular(AppSizes.radiusL);
  static BorderRadius get radiusXL => BorderRadius.circular(AppSizes.radiusXL);

  static OutlineInputBorder inputTransparent(BorderRadius radius) => OutlineInputBorder(
    borderRadius: radius,
    borderSide: BorderSide.none,
  );

  static RoundedRectangleBorder rounded(double radius) => RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(radius),
  );
}

class AppOpacity {
  static const double overlayWeak = 0.06;
  static const double overlay = 0.1;
  static const double overlayStrong = 0.16;

  static Color overlayOnLight(Color base) => base.withOpacity(overlay);
  static Color overlayOnDark(Color base) => base.withOpacity(0.2);
}

class AppDecorations {
  // Solid, non‑gradient surfaces
  static BoxDecoration get surfaceCard => BoxDecoration(
    color: AppColors.surface,
    borderRadius: AppBorders.radiusM,
    boxShadow: AppShadows.subtle,
  );

  static BoxDecoration get surfaceElevated => BoxDecoration(
    color: AppColors.surface,
    borderRadius: AppBorders.radiusL,
    boxShadow: AppShadows.medium,
  );

  static BoxDecoration get surfaceOutline => BoxDecoration(
    color: AppColors.surface,
    borderRadius: AppBorders.radiusM,
    border: Border.all(color: AppColors.textTertiary.withOpacity(0.2)),
  );

  static BoxDecoration tintedSurface(Color tint, {double opacity = 0.08}) => BoxDecoration(
    color: tint.withOpacity(opacity),
    borderRadius: AppBorders.radiusM,
  );

  static BoxDecoration get darkCard => BoxDecoration(
    color: AppColors.surfaceDark,
    borderRadius: AppBorders.radiusM,
    boxShadow: AppShadows.subtle,
  );
}

class AppAnimations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);

  static const Curve ease = Curves.easeInOut;
  static const Curve emphasize = Curves.easeOutCubic;
  static const Curve entrance = Curves.easeOutBack;
}
