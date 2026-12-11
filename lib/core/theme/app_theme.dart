import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const lightPrimary = Color(0xFF95002A);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFFBE123C);
  static const lightOnPrimaryContainer = Color(0xFFFFD0D2);
  static const lightSecondary = Color(0xFF0051D5);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFF316BF3);
  static const lightOnSecondaryContainer = Color(0xFFFEFCFF);
  static const lightTertiary = Color(0xFF00524B);
  static const lightOnTertiary = Color(0xFFFFFFFF);
  static const lightTertiaryContainer = Color(0xFF006C63);
  static const lightOnTertiaryContainer = Color(0xFF97EADE);
  static const lightError = Color(0xFFBA1A1A);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF93000A);
  static const lightSurface = Color(0xFFFBF9F5);
  static const lightOnSurface = Color(0xFF1B1C1A);
  static const lightSurfaceDim = Color(0xFFDBDAD6);
  static const lightSurfaceBright = Color(0xFFFBF9F5);
  static const lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const lightSurfaceContainerLow = Color(0xFFF5F3EF);
  static const lightSurfaceContainer = Color(0xFFEFEEEA);
  static const lightSurfaceContainerHigh = Color(0xFFEAE8E4);
  static const lightSurfaceContainerHighest = Color(0xFFE4E2DE);
  static const lightOnSurfaceVariant = Color(0xFF5B4041);
  static const lightOutline = Color(0xFF8F6F70);
  static const lightOutlineVariant = Color(0xFFE3BDBF);
  static const lightInverseSurface = Color(0xFF30312E);
  static const lightOnInverseSurface = Color(0xFFF2F0ED);
  static const lightInversePrimary = Color(0xFFFFB2B7);

  static const darkPrimary = Color(0xFFFFB2B7);
  static const darkOnPrimary = Color(0xFF67001B);
  static const darkPrimaryContainer = Color(0xFFBE123C);
  static const darkOnPrimaryContainer = Color(0xFFFFD0D2);
  static const darkSecondary = Color(0xFFB4C5FF);
  static const darkOnSecondary = Color(0xFF002A78);
  static const darkSecondaryContainer = Color(0xFF0053DB);
  static const darkOnSecondaryContainer = Color(0xFFCDD7FF);
  static const darkTertiary = Color(0xFF82D5CA);
  static const darkOnTertiary = Color(0xFF003732);
  static const darkTertiaryContainer = Color(0xFF006C63);
  static const darkOnTertiaryContainer = Color(0xFF97EADE);
  static const darkError = Color(0xFFFFB4AB);
  static const darkOnError = Color(0xFF690005);
  static const darkErrorContainer = Color(0xFF93000A);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);
  static const darkSurface = Color(0xFF131412);
  static const darkOnSurface = Color(0xFFE4E2DE);
  static const darkSurfaceDim = Color(0xFF131412);
  static const darkSurfaceBright = Color(0xFF393937);
  static const darkSurfaceContainerLowest = Color(0xFF0E0E0D);
  static const darkSurfaceContainerLow = Color(0xFF1B1C1A);
  static const darkSurfaceContainer = Color(0xFF1F201E);
  static const darkSurfaceContainerHigh = Color(0xFF2A2A28);
  static const darkSurfaceContainerHighest = Color(0xFF343533);
  static const darkOnSurfaceVariant = Color(0xFFE3BDBF);
  static const darkOutline = Color(0xFFAA888A);
  static const darkOutlineVariant = Color(0xFF5B4041);
  static const darkInverseSurface = Color(0xFFE4E2DE);
  static const darkOnInverseSurface = Color(0xFF30312E);
  static const darkInversePrimary = Color(0xFFBB0F3A);

  static const shadow = Color(0xFF000000);
  static const scrim = Color(0xFF000000);
}

class AppFonts {
  const AppFonts._();

  static const display = 'Space Grotesk';
  static const body = 'DM Sans';
  static const monospace = 'Fira Code';
}

class _SmoothPageTransitionsBuilder extends PageTransitionsBuilder {
  const _SmoothPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.of(context).disableAnimations) return child;

    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final slideAnimation = Tween<Offset>(
      begin: const Offset(0.04, 0),
      end: Offset.zero,
    ).animate(curvedAnimation);

    return FadeTransition(
      opacity: curvedAnimation,
      child: SlideTransition(position: slideAnimation, child: child),
    );
  }
}

class AppTheme {
  const AppTheme._();

  static const _pageTransitionsTheme = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _SmoothPageTransitionsBuilder(),
      TargetPlatform.iOS: _SmoothPageTransitionsBuilder(),
      TargetPlatform.macOS: _SmoothPageTransitionsBuilder(),
      TargetPlatform.windows: _SmoothPageTransitionsBuilder(),
      TargetPlatform.linux: _SmoothPageTransitionsBuilder(),
      TargetPlatform.fuchsia: _SmoothPageTransitionsBuilder(),
    },
  );

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.lightPrimary,
    onPrimary: AppColors.lightOnPrimary,
    primaryContainer: AppColors.lightPrimaryContainer,
    onPrimaryContainer: AppColors.lightOnPrimaryContainer,
    secondary: AppColors.lightSecondary,
    onSecondary: AppColors.lightOnSecondary,
    secondaryContainer: AppColors.lightSecondaryContainer,
    onSecondaryContainer: AppColors.lightOnSecondaryContainer,
    tertiary: AppColors.lightTertiary,
    onTertiary: AppColors.lightOnTertiary,
    tertiaryContainer: AppColors.lightTertiaryContainer,
    onTertiaryContainer: AppColors.lightOnTertiaryContainer,
    error: AppColors.lightError,
    onError: AppColors.lightOnError,
    errorContainer: AppColors.lightErrorContainer,
    onErrorContainer: AppColors.lightOnErrorContainer,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightOnSurface,
    surfaceDim: AppColors.lightSurfaceDim,
    surfaceBright: AppColors.lightSurfaceBright,
    surfaceContainerLowest: AppColors.lightSurfaceContainerLowest,
    surfaceContainerLow: AppColors.lightSurfaceContainerLow,
    surfaceContainer: AppColors.lightSurfaceContainer,
    surfaceContainerHigh: AppColors.lightSurfaceContainerHigh,
    surfaceContainerHighest: AppColors.lightSurfaceContainerHighest,
    onSurfaceVariant: AppColors.lightOnSurfaceVariant,
    outline: AppColors.lightOutline,
    outlineVariant: AppColors.lightOutlineVariant,
    inverseSurface: AppColors.lightInverseSurface,
    onInverseSurface: AppColors.lightOnInverseSurface,
    inversePrimary: AppColors.lightInversePrimary,
    shadow: AppColors.shadow,
    scrim: AppColors.scrim,
    surfaceTint: AppColors.lightPrimary,
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkOnPrimary,
    primaryContainer: AppColors.darkPrimaryContainer,
    onPrimaryContainer: AppColors.darkOnPrimaryContainer,
    secondary: AppColors.darkSecondary,
    onSecondary: AppColors.darkOnSecondary,
    secondaryContainer: AppColors.darkSecondaryContainer,
    onSecondaryContainer: AppColors.darkOnSecondaryContainer,
    tertiary: AppColors.darkTertiary,
    onTertiary: AppColors.darkOnTertiary,
    tertiaryContainer: AppColors.darkTertiaryContainer,
    onTertiaryContainer: AppColors.darkOnTertiaryContainer,
    error: AppColors.darkError,
    onError: AppColors.darkOnError,
    errorContainer: AppColors.darkErrorContainer,
    onErrorContainer: AppColors.darkOnErrorContainer,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkOnSurface,
    surfaceDim: AppColors.darkSurfaceDim,
    surfaceBright: AppColors.darkSurfaceBright,
    surfaceContainerLowest: AppColors.darkSurfaceContainerLowest,
    surfaceContainerLow: AppColors.darkSurfaceContainerLow,
    surfaceContainer: AppColors.darkSurfaceContainer,
    surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
    surfaceContainerHighest: AppColors.darkSurfaceContainerHighest,
    onSurfaceVariant: AppColors.darkOnSurfaceVariant,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkOutlineVariant,
    inverseSurface: AppColors.darkInverseSurface,
    onInverseSurface: AppColors.darkOnInverseSurface,
    inversePrimary: AppColors.darkInversePrimary,
    shadow: AppColors.shadow,
    scrim: AppColors.scrim,
    surfaceTint: AppColors.darkPrimary,
  );

  static TextTheme get textTheme => const TextTheme(
    displayLarge: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 40,
      height: 1.1,
      letterSpacing: -0.75,
      fontWeight: FontWeight.w700,
    ),
    displayMedium: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 30,
      height: 1.2,
      letterSpacing: -0.5,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 28,
      height: 34 / 28,
      letterSpacing: -0.4,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 22,
      height: 28 / 22,
      letterSpacing: -0.2,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 16,
      height: 22 / 16,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(fontFamily: AppFonts.body, fontSize: 16, height: 1.5),
    bodyMedium: TextStyle(fontFamily: AppFonts.body, fontSize: 14, height: 1.5),
    bodySmall: TextStyle(
      fontFamily: AppFonts.monospace,
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
    ),
    labelLarge: TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 15,
      height: 20 / 15,
      letterSpacing: 0.1,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 13,
      height: 18 / 13,
      letterSpacing: 0.1,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 11,
      height: 16 / 11,
      letterSpacing: 0.2,
      fontWeight: FontWeight.w500,
    ),
  );

  static SnackBarThemeData _snackBarTheme(ColorScheme scheme) =>
      SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      );

  static ThemeData get light => ThemeData(
    colorScheme: lightColorScheme,
    fontFamily: AppFonts.body,
    textTheme: textTheme,
    snackBarTheme: _snackBarTheme(lightColorScheme),
    pageTransitionsTheme: _pageTransitionsTheme,
    useMaterial3: true,
  );

  static ThemeData get dark => ThemeData(
    colorScheme: darkColorScheme,
    fontFamily: AppFonts.body,
    textTheme: textTheme,
    snackBarTheme: _snackBarTheme(darkColorScheme),
    pageTransitionsTheme: _pageTransitionsTheme,
    useMaterial3: true,
  );
}
