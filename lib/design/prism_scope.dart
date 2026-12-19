import 'package:flutter/widgets.dart';
import 'package:prism_ui/color_scheme.dart' as prism_scheme;
import 'package:prism_ui/surface.dart';
import 'package:prism_ui/theme_data.dart' as prism;

/// Puts prism_ui's own theme and surface stack above the app, so a component
/// taken from the design system resolves the same colors, type and level its
/// neighbours do. Material's theme still sits higher up; both read the scheme
/// built by `DesignTheme.schemeOf`.
class PrismScope extends StatelessWidget {
  const PrismScope({
    super.key,
    required this.scheme,
    required this.child,
    this.fontFamily,
    this.fontFamilyFallback,
  });

  final prism_scheme.ColorScheme scheme;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return prism.Theme(
      data: prism.ThemeData(
        colorScheme: scheme,
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
      ),
      child: SurfaceScope(level: SurfaceLevel.page, child: child),
    );
  }
}
