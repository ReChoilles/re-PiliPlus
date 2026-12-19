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
    this.pressedBy,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  /// A tick here runs the press a finger would, for rows that flip the switch
  /// from their own tap.
  final Listenable? pressedBy;

  @override
  Widget build(BuildContext context) {
    return prism.Switch(
      value: value,
      onChanged: onChanged,
      semanticLabel: semanticLabel,
      pressedBy: pressedBy,
    );
  }
}
