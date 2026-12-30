import 'package:material_ui/material_ui.dart';

/// The layout of an exercise whose question scrolls: its [header] and
/// [question] scroll together, so with the keyboard open the question isn't
/// hidden behind the header, and the [actions] row stays at the bottom.
class PinnedActionsLayout extends StatelessWidget {
  const PinnedActionsLayout({
    super.key,
    required this.header,
    required this.question,
    required this.actions,
  });

  final Widget header;
  final Widget question;
  final Widget actions;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Column(children: [header, question]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: actions,
          ),
        ],
      );
}
