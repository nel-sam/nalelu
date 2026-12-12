import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/keyboard_visibility_builder.dart';

/// Hides [child] while the software keyboard is open, to leave the space above
/// the keyboard for the input being typed in. Use it for secondary controls
/// such as chart buttons.
class HideWhileTyping extends StatelessWidget {
  const HideWhileTyping({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => KeyboardVisibilityBuilder(
        builder: (context, keyboardOpen) =>
            keyboardOpen ? const SizedBox.shrink() : child,
      );
}
