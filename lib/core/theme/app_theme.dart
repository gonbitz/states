import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Material 3 theme for the whole app.
///
/// Text uses [fontFamily], the bundled Allo typeface, so the app looks the
/// same on every platform, web included.
abstract final class AppTheme {
  static const Color seed = Color(0xFF5B5BD6);

  /// Allo by Josh Puckett (SIL Open Font License 1.1), bundled in
  /// `assets/fonts/allo`.
  static const String fontFamily = 'Allo';

  static ThemeData light({Color seedColor = seed}) =>
      _build(seedColor, Brightness.light);

  static ThemeData dark({Color seedColor = seed}) =>
      _build(seedColor, Brightness.dark);

  static ThemeData of(Color seedColor, Brightness brightness) =>
      _build(seedColor, brightness);

  static ThemeData _build(Color seedColor, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );
    final typography = Typography.material2021(
      platform: defaultTargetPlatform,
      colorScheme: scheme,
    );
    final base = ThemeData(
      colorScheme: scheme,
      typography: typography,
      fontFamily: fontFamily,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scheme.surface,
        surfaceTintColor: scheme.surfaceTint,
        scrolledUnderElevation: 2,
      ),
      cardTheme: CardThemeData(
        clipBehavior: .antiAlias,
        margin: .zero,
        shape: RoundedRectangleBorder(borderRadius: .circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: .circular(28),
          borderSide: BorderSide.none,
        ),
        contentPadding: const .symmetric(horizontal: 20, vertical: 16),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.primary,
        selectionColor: scheme.primary.withValues(alpha: 0.3),
        selectionHandleColor: scheme.primary,
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: .circular(16)),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: .circular(6)),
      ),
      // Opts into the 2024 Material 3 progress indicator look; the flag is
      // deprecated only because false will become the default.
      // ignore: deprecated_member_use
      progressIndicatorTheme: const ProgressIndicatorThemeData(year2023: false),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
