import 'package:material_ui/material_ui.dart';

/// Builds with whether the software keyboard is open, and rebuilds when it
/// opens or closes.
///
/// Watches the window rather than MediaQuery: a Scaffold that resizes for the
/// keyboard hides the keyboard from the MediaQuery of its body.
class KeyboardVisibilityBuilder extends StatefulWidget {
  const KeyboardVisibilityBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, bool keyboardOpen) builder;

  @override
  State<KeyboardVisibilityBuilder> createState() =>
      _KeyboardVisibilityBuilderState();
}

class _KeyboardVisibilityBuilderState extends State<KeyboardVisibilityBuilder>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() => setState(() {});

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, View.of(context).viewInsets.bottom > 0);
}
