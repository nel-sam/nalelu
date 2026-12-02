import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:url_launcher/url_launcher.dart';

class KeyboardMessage extends StatelessWidget {
  final String detailsText;
  final String instructionsButtonText;
  final String continueLinkText;
  final Future<void> Function() onContinue;

  final String androidUrl = 'https://support.google.com/gboard/answer/7068494';
  final String iosUrl =
      'https://support.apple.com/guide/iphone/add-or-change-keyboards-iph73b71eb/ios';

  const KeyboardMessage({
    super.key,
    required this.detailsText,
    required this.instructionsButtonText,
    required this.continueLinkText,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: naleluLightTheme,
      child: Builder(
        builder: (context) {
          final colorScheme = Theme.of(context).colorScheme;
          final textTheme = Theme.of(context).textTheme;

          return Scaffold(
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final horizontalPadding =
                      constraints.maxWidth < 350 ? 20.0 : 24.0;
                  final verticalPadding =
                      constraints.maxHeight < 650 ? 16.0 : 24.0;

                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      verticalPadding,
                      horizontalPadding,
                      verticalPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'nalelu',
                                  style: textTheme.titleLarge?.copyWith(
                                    color: colorScheme.primary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  detailsText,
                                  style: textTheme.headlineMedium?.copyWith(
                                    fontSize: 22,
                                    height: 1.15,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _buildKeyboard(context),
                                const SizedBox(height: 14),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildSetupCard(
                                        context: context,
                                        title: 'iPhone & iPad',
                                        subtitle: instructionsButtonText,
                                        uri: Uri.parse(iosUrl),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildSetupCard(
                                        context: context,
                                        title: 'Android',
                                        subtitle: instructionsButtonText,
                                        uri: Uri.parse(androidUrl),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          height: 46,
                          child: FilledButton(
                            onPressed: onContinue,
                            style: FilledButton.styleFrom(
                              backgroundColor: colorScheme.primary,
                              foregroundColor: colorScheme.onPrimary,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              shape: const StadiumBorder(),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  continueLinkText,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: colorScheme.onPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.arrow_forward,
                                  size: 17,
                                  color: colorScheme.onPrimary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildKeyboard(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AspectRatio(
        aspectRatio: 342 / 252,
        child: SvgPicture.asset(
          'assets/banners/new_keyboard.svg',
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildSetupCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Uri uri,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return OutlinedButton(
      onPressed: () async {
        if (!await canLaunchUrl(uri)) {
          throw StateError('Could not launch $uri');
        }
        if (!await launchUrl(uri)) {
          throw StateError('Could not open $uri');
        }
      },
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 58),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        side: BorderSide(
          color: colorScheme.primary.withValues(alpha: 0.25),
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        foregroundColor: colorScheme.onSurface,
        backgroundColor: colorScheme.surfaceContainerLowest,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontSize: 11.5,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 9.5,
                    height: 1.15,
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Icon(
            Icons.open_in_new,
            size: 14,
            color: colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
