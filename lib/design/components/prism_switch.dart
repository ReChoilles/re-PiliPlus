import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/switch.dart' as prism;

/// prism_ui's switch: solid while off, a thumb that lifts past the track while
/// pressed, and no ripple. Same shape a settings row ends with on iOS 27.
class PrismSwitch extends StatelessWidget {
  const PrismSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return prism.Switch(
      value: value,
      onChanged: onChanged,
      semanticLabel: semanticLabel,
    );
  }
}
