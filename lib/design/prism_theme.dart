import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/color.dart' as prism_color;
import 'package:prism_ui/color_scheme.dart' as prism_scheme;
import 'package:prism_ui/shape.dart' as prism_shape;
import 'package:prism_ui/surface.dart' as prism_surface;
import 'package:prism_ui/typography.dart' as prism_type;

/// Everything the app draws comes from here: one seed builds prism's scheme,
/// and that scheme restyles every Material widget.
///
/// The rules are prism_ui's own: structure is drawn with a step in lightness
/// ([prism_surface.SurfaceLevel]), corners are superellipses
/// ([prism_shape.AppShape]), type is Apple's scale
/// ([prism_type.AppTextStyle]), and color only marks state — never a surface.
abstract final class DesignTheme {
  /// A scheme in prism's four styles, taken to pure black when asked.
  static prism_scheme.ColorScheme schemeOf({
    required Color seedColor,
    required Brightness brightness,
    String variantName = '',
    bool pureBlack = false,
  }) {
    final scheme = prism_color.seededColorScheme(
      seedColor: seedColor,
      brightness: brightness,
      style: styleOf(variantName),
    );
    return prism_color.ColorSchemeExtension(scheme).toPureBlack(pureBlack);
  }

  /// PiliPlus keeps its variants in preferences; prism names four styles that
  /// each move something a reader sees at once.
  static prism_color.ColorStyle styleOf(String variantName) =>
      switch (variantName) {
        'monochrome' => prism_color.ColorStyle.monochrome,
        'tonalSpot' || 'neutral' || 'materialHc' => prism_color.ColorStyle.soft,
        'fidelity' || 'content' || 'vibrant' || 'expressive' || 'rainbow' =>
          prism_color.ColorStyle.tinted,
        _ => prism_color.ColorStyle.vivid,
      };

  /// Material's scheme taking prism's roles. `base` keeps the roles prism does
  /// not name — `surfaceDim`, `surfaceTint`, the fixed accents — so nothing is
  /// left unset.
  static ColorScheme materialSchemeOf(
    prism_scheme.ColorScheme prismScheme, {
    required ColorScheme base,
  }) => base.copyWith(
    primary: prismScheme.primary,
    onPrimary: prismScheme.onPrimary,
    primaryContainer: prismScheme.primaryContainer,
    onPrimaryContainer: prismScheme.onPrimaryContainer,
    secondary: prismScheme.secondary,
    secondaryContainer: prismScheme.secondaryContainer,
    onSecondaryContainer: prismScheme.onSecondaryContainer,
    tertiary: prismScheme.tertiary,
    tertiaryContainer: prismScheme.tertiaryContainer,
    onTertiaryContainer: prismScheme.onTertiaryContainer,
    error: prismScheme.error,
    onError: prismScheme.onError,
    errorContainer: prismScheme.errorContainer,
    onErrorContainer: prismScheme.onErrorContainer,
    surface: prismScheme.surface,
    onSurface: prismScheme.onSurface,
    surfaceBright: prismScheme.surfaceBright,
    surfaceContainerLowest: prismScheme.surfaceContainerLowest,
    surfaceContainerLow: prismScheme.surfaceContainerLow,
    surfaceContainer: prismScheme.surfaceContainer,
    surfaceContainerHigh: prismScheme.surfaceContainerHigh,
    surfaceContainerHighest: prismScheme.surfaceContainerHighest,
    onSurfaceVariant: prismScheme.onSurfaceVariant,
    outline: prismScheme.outline,
    outlineVariant: prismScheme.outlineVariant,
    shadow: prismScheme.shadow,
    scrim: prismScheme.scrim,
    inverseSurface: prismScheme.inverseSurface,
    onInverseSurface: prismScheme.onInverseSurface,
    inversePrimary: prismScheme.inversePrimary,
  );

  /// The fills of prism's four nested levels, for the surfaces this app styles.
  static Color pageOf(prism_scheme.ColorScheme scheme) =>
      prism_surface.SurfaceLevel.page.colorOf(scheme);

  static Color cardOf(prism_scheme.ColorScheme scheme) =>
      prism_surface.SurfaceLevel.card.colorOf(scheme);

  static Color blockOf(prism_scheme.ColorScheme scheme) =>
      prism_surface.SurfaceLevel.block.colorOf(scheme);

  static Color insetOf(prism_scheme.ColorScheme scheme) =>
      prism_surface.SurfaceLevel.inset.colorOf(scheme);

  /// What floats over content: menus, popups, toasts and the dock.
  static Color floatOf(prism_scheme.ColorScheme scheme) =>
      prism_surface.SurfaceLevel.floatingOf(scheme).colorOf(scheme);

  /// Apple's Dynamic Type scale on Material's roles, so a widget that asks for
  /// `bodyMedium` gets prism's subheadline rather than Material's 14.
  static TextTheme textThemeOf({
    required prism_scheme.ColorScheme scheme,
    String? fontFamily,
    FontWeight? fontWeight,
  }) {
    TextStyle style(
      prism_type.AppTextStyle scale, {
      bool emphasized = false,
      Color? color,
    }) => TextStyle(
      fontFamily: fontFamily,
      fontSize: scale.size,
      height: scale.leading / scale.size,
      fontWeight:
          fontWeight ?? (emphasized ? scale.emphasizedWeight : scale.weight),
      letterSpacing: 0,
      color: color,
    );

    final onSurface = scheme.onSurface;
    final onSurfaceVariant = scheme.onSurfaceVariant;
    return TextTheme(
      displayLarge: style(prism_type.AppTextStyle.display, color: onSurface),
      displayMedium: style(
        prism_type.AppTextStyle.largeTitle,
        color: onSurface,
      ),
      displaySmall: style(prism_type.AppTextStyle.title1, color: onSurface),
      headlineLarge: style(
        prism_type.AppTextStyle.pageTitle,
        color: onSurface,
      ),
      headlineMedium: style(prism_type.AppTextStyle.title2, color: onSurface),
      headlineSmall: style(prism_type.AppTextStyle.title3, color: onSurface),
      titleLarge: style(prism_type.AppTextStyle.headline, color: onSurface),
      titleMedium: style(prism_type.AppTextStyle.callout, color: onSurface),
      titleSmall: style(prism_type.AppTextStyle.subheadline, color: onSurface),
      bodyLarge: style(prism_type.AppTextStyle.body, color: onSurface),
      bodyMedium: style(prism_type.AppTextStyle.subheadline, color: onSurface),
      bodySmall: style(
        prism_type.AppTextStyle.footnote,
        color: onSurfaceVariant,
      ),
      labelLarge: style(
        prism_type.AppTextStyle.callout,
        emphasized: true,
        color: onSurface,
      ),
      labelMedium: style(
        prism_type.AppTextStyle.footnote,
        emphasized: true,
        color: onSurfaceVariant,
      ),
      labelSmall: style(
        prism_type.AppTextStyle.caption2,
        emphasized: true,
        color: onSurfaceVariant,
      ),
    );
  }

  /// [base] with prism's type, fills, corners and press language laid over it.
  /// Anything a page already tuned — page transitions, Cupertino handles —
  /// stays as it was.
  static ThemeData applyTo(
    ThemeData base, {
    required prism_scheme.ColorScheme scheme,
    String? fontFamily,
    FontWeight? fontWeight,
  }) {
    final page = pageOf(scheme);
    final card = cardOf(scheme);
    final block = blockOf(scheme);
    final float = floatOf(scheme);
    final onSurface = scheme.onSurface;
    final onSurfaceVariant = scheme.onSurfaceVariant;
    const transparent = Color(0x00000000);
    final headline = prism_type.AppTextStyle.headline;

    return base.copyWith(
      scaffoldBackgroundColor: page,
      canvasColor: page,
      textTheme: textThemeOf(
        scheme: scheme,
        fontFamily: fontFamily,
        fontWeight: fontWeight,
      ),
      // A press is prism's ink: a state layer over the whole surface, faded in
      // and out over 200ms, in place of Material's ripple.
      splashFactory: NoSplash.splashFactory,
      highlightColor: onSurface.withValues(alpha: 0.1),
      hoverColor: onSurface.withValues(alpha: 0.04),
      iconTheme: IconThemeData(color: onSurface),
      appBarTheme: base.appBarTheme.copyWith(
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: page,
        surfaceTintColor: transparent,
        foregroundColor: onSurface,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: headline.size,
          height: headline.leading / headline.size,
          fontWeight: fontWeight ?? headline.weight,
          letterSpacing: 0,
          color: onSurface,
        ),
      ),
      cardTheme: base.cardTheme.copyWith(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shadowColor: transparent,
        surfaceTintColor: transparent,
        shape: prism_shape.AppShape.all(prism_shape.AppCorner.md),
      ),
      dialogTheme: base.dialogTheme.copyWith(
        backgroundColor: page,
        surfaceTintColor: transparent,
        shape: prism_shape.AppShape.all(prism_shape.AppCorner.alert),
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: headline.size,
          fontWeight: headline.emphasizedWeight,
          color: onSurface,
        ),
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurfaceVariant,
        ),
        constraints: const BoxConstraints(minWidth: 280, maxWidth: 420),
      ),
      bottomSheetTheme: base.bottomSheetTheme.copyWith(
        backgroundColor: page,
        surfaceTintColor: transparent,
        elevation: 0,
        shape: prism_shape.AppShape.top(prism_shape.AppCorner.listGroup),
      ),
      popupMenuTheme: base.popupMenuTheme.copyWith(
        color: float,
        surfaceTintColor: transparent,
        elevation: 0,
        shape: prism_shape.AppShape.all(prism_shape.AppCorner.lg),
        textStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurface,
        ),
      ),
      snackBarTheme: base.snackBarTheme.copyWith(
        behavior: SnackBarBehavior.floating,
        backgroundColor: block,
        elevation: 0,
        shape: prism_shape.AppShape.all(prism_shape.AppCorner.lg),
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurface,
        ),
        actionTextColor: scheme.primary,
        closeIconColor: onSurfaceVariant,
      ),
      dividerTheme: DividerThemeData(
        color: onSurface.withValues(alpha: 0.14),
        thickness: 0.5,
        space: 0.5,
      ),
      navigationBarTheme: base.navigationBarTheme.copyWith(
        backgroundColor: page,
        surfaceTintColor: transparent,
        elevation: 0,
        indicatorColor: block,
      ),
      bottomNavigationBarTheme: base.bottomNavigationBarTheme.copyWith(
        backgroundColor: page,
        elevation: 0,
        selectedItemColor: scheme.primary,
        unselectedItemColor: onSurfaceVariant,
      ),
      progressIndicatorTheme: base.progressIndicatorTheme.copyWith(
        color: scheme.primary,
      ),
      // A field is outlined in prism's own superellipse and strokes only while
      // focused; a lone field never takes a fill, or it reads as one more card.
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        filled: false,
        isDense: true,
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurfaceVariant,
        ),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurfaceVariant,
        ),
        border: OutlineInputBorder(
          borderRadius: prism_shape.AppRadius.md,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: prism_shape.AppRadius.md,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: prism_shape.AppRadius.md,
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: prism_shape.AppRadius.md,
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: prism_shape.AppRadius.md,
          borderSide: BorderSide(color: scheme.error, width: 2),
        ),
      ),
      sliderTheme: base.sliderTheme.copyWith(
        trackHeight: 20,
        activeTrackColor: scheme.primary,
        inactiveTrackColor: block,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary,
      ),
      tooltipTheme: base.tooltipTheme.copyWith(
        decoration: BoxDecoration(
          color: block,
          borderRadius: prism_shape.AppRadius.sm,
        ),
        textStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.caption2.size,
          color: onSurface,
        ),
      ),
      listTileTheme: base.listTileTheme.copyWith(
        minVerticalPadding: 12,
        minTileHeight: 52,
        horizontalTitleGap: 16,
        minLeadingWidth: 24,
        iconColor: onSurface,
        textColor: onSurface,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          color: onSurface,
        ),
        subtitleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.footnote.size,
          color: onSurfaceVariant,
        ),
      ),
      // A tab is a pill of block under prism, not an underline, and the bar
      // carries no rule under it.
      tabBarTheme: base.tabBarTheme.copyWith(
        labelColor: onSurface,
        unselectedLabelColor: onSurfaceVariant,
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
          fontWeight: prism_type.AppTextStyle.subheadline.emphasizedWeight,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: prism_type.AppTextStyle.subheadline.size,
        ),
        indicator: ShapeDecoration(
          color: block,
          shape: prism_shape.AppShape.all(prism_shape.AppCorner.sm),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: transparent,
        dividerHeight: 0,
        overlayColor: WidgetStatePropertyAll(
          onSurface.withValues(alpha: 0.06),
        ),
        splashFactory: NoSplash.splashFactory,
      ),
    );
  }
}
