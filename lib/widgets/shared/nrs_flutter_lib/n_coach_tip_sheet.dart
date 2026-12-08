import 'package:material_ui/material_ui.dart';

Future<void> showCoachTipSheet({
  required BuildContext context,
  required String coachLabel,
  required String avatar,
  required String title,
  required String description,
  String examplesTitle = '',
  List<NCoachTipExample> examples = const [],
  required String linkText,
  required WidgetBuilder linkDestination,
  required String dismissText,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => NCoachTipSheet(
      coachLabel: coachLabel,
      avatar: avatar,
      title: title,
      description: description,
      examplesTitle: examplesTitle,
      examples: examples,
      linkText: linkText,
      linkDestination: linkDestination,
      dismissText: dismissText,
    ),
  );
}

class NCoachTipExample {
  const NCoachTipExample({
    required this.number,
    required this.reading,
  });

  final String number;
  final String reading;
}

class NCoachTipSheet extends StatelessWidget {
  const NCoachTipSheet({
    Key? key,
    required this.coachLabel,
    required this.avatar,
    required this.title,
    required this.description,
    required this.examplesTitle,
    required this.examples,
    required this.linkText,
    required this.linkDestination,
    required this.dismissText,
  }) : super(key: key);

  final String coachLabel;
  final String avatar;
  final String title;
  final String description;
  final String examplesTitle;
  final List<NCoachTipExample> examples;
  final String linkText;

  /// The page the link opens. The sheet closes first, so the page opens on
  /// top of the screen that showed the tip.
  final WidgetBuilder linkDestination;
  final String dismissText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 72,
                  height: 6,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: colors.primary,
                    child: Text(
                      avatar,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coachLabel.toUpperCase(),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              if (examples.isNotEmpty) ...[
                const SizedBox(height: 26),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        examplesTitle.toUpperCase(),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Row spacing keeps every card the same width; padding
                      // on all but the last card made the last one wider.
                      Row(
                        spacing: 10,
                        children: [
                          for (final example in examples)
                            Expanded(child: _ExampleCard(example: example)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              TextButton.icon(
                onPressed: () {
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  navigator
                      .push(MaterialPageRoute<void>(builder: linkDestination));
                },
                icon: const Icon(Icons.format_list_bulleted),
                label: Text(linkText),
                style: TextButton.styleFrom(
                  foregroundColor: colors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 64,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    shape: const StadiumBorder(),
                    textStyle: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: Text(dismissText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.example});

  final NCoachTipExample example;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            example.number,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          // Full size when it fits; a longer reading like ひとつ shrinks just
          // enough to stay on one line instead of wrapping.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              example.reading,
              maxLines: 1,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: colors.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
