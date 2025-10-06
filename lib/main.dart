import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/app_constants.dart';
import 'widgets/animated_background.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/location_screen.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/background_demo_screen.dart';

void main() {
  runApp(const GlobaLinkApp());
}

class GlobaLinkApp extends StatelessWidget {
  const GlobaLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return AnimatedBackground(
          type: AnimationType.combined,
          primaryColor: AppColors.primary,
          secondaryColor: AppColors.secondary,
          particleCount: 25,
          animationSpeed: 0.8,
          child: child ?? const SizedBox.shrink(),
        );
      },
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: AppColors.primary,
          onPrimary: Colors.white,
          secondary: AppColors.secondary,
          onSecondary: Colors.white,
          error: AppColors.error,
          onError: Colors.white,
          background: AppColors.background,
          onBackground: AppColors.textPrimary,
          surface: AppColors.surface,
          onSurface: AppColors.textPrimary,
        ),
        textTheme: GoogleFonts.interTextTheme().copyWith(
          titleLarge: AppTextStyles.heading2,
          bodyMedium: AppTextStyles.bodyMedium,
          bodySmall: AppTextStyles.bodySmall,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardTheme(
          color: AppColors.surface,
          elevation: 0,
          shape: AppBorders.rounded(AppSizes.radiusM),
          margin: const EdgeInsets.all(0),
        ),
        dividerTheme: DividerThemeData(
          color: AppColors.textTertiary.withOpacity(0.12),
          thickness: 1,
          space: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: AppBorders.rounded(AppSizes.radiusM),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: AppBorders.rounded(AppSizes.radiusM),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            shape: AppBorders.rounded(AppSizes.radiusS),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: AppBorders.inputTransparent(AppBorders.radiusM),
          enabledBorder: AppBorders.inputTransparent(AppBorders.radiusM),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppBorders.radiusM,
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.primary.withOpacity(0.12),
          surfaceTintColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return AppTextStyles.caption.copyWith(
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              size: isSelected ? 26 : 24,
            );
          }),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: AppColors.primary,
          onPrimary: Colors.white,
          secondary: AppColors.secondary,
          onSecondary: Colors.white,
          error: AppColors.error,
          onError: Colors.white,
          background: AppColors.backgroundDark,
          onBackground: AppColors.textPrimaryDark,
          surface: AppColors.surfaceDark,
          onSurface: AppColors.textPrimaryDark,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
          titleLarge: AppTextStyles.heading2.copyWith(color: AppColors.textPrimaryDark),
          bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryDark),
          bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiaryDark),
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          foregroundColor: AppColors.textPrimaryDark,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardTheme(
          color: AppColors.surfaceDark,
          elevation: 0,
          shape: AppBorders.rounded(AppSizes.radiusM),
          margin: const EdgeInsets.all(0),
        ),
        dividerTheme: DividerThemeData(
          color: AppColors.textSecondaryDark.withOpacity(0.12),
          thickness: 1,
          space: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: AppBorders.rounded(AppSizes.radiusM),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: AppBorders.rounded(AppSizes.radiusM),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            shape: AppBorders.rounded(AppSizes.radiusS),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surfaceDark,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: AppBorders.inputTransparent(AppBorders.radiusM),
          enabledBorder: AppBorders.inputTransparent(AppBorders.radiusM),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppBorders.radiusM,
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.surfaceDark,
          indicatorColor: AppColors.primary.withOpacity(0.16),
          surfaceTintColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return AppTextStyles.caption.copyWith(
              color: isSelected ? AppColors.primary : AppColors.textSecondaryDark,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: isSelected ? AppColors.primary : AppColors.textSecondaryDark,
              size: isSelected ? 26 : 24,
            );
          }),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/auth': (context) => const AuthScreen(),
        '/location': (context) => const LocationScreen(),
        '/main': (context) => const MainNavigationScreen(),
        '/demo': (context) => const BackgroundDemoScreen(),
      },
    );
  }
}
