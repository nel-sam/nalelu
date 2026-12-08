import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/widgets/auth/login_button.dart';

class CoachIntro extends StatelessWidget {
  final VoidCallback onNext;

  const CoachIntro({super.key, required this.onNext});

  Future<({bool isLoggedIn})> _initialize() async {
    final result = await AuthService().verifyAuth();
    return (isLoggedIn: result);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Stack(
      children: [
        Positioned.fill(
          child: Center(
            child: Icon(
              Icons.quiz_outlined,
              size: 320,
              color: primary.withValues(alpha: 0.08),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(
                NA.t('coach_intro_title'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              Text(
                NA.t('coach_intro_body'),
                textAlign: TextAlign.center,
                style: NA.fontStyleNormal(context),
              ),
              FutureBuilder<({bool isLoggedIn})>(
                future: _initialize(),
                builder: (context, snapshot) {
                  final isLoggedIn = snapshot.data?.isLoggedIn ?? false;

                  if (isLoggedIn) {
                    return SizedBox();
                  }

                  return Expanded(
                    child: Column(
                      children: [
                        const Spacer(),
                        Text(
                          NA.t('coach_login_suggestion'),
                          textAlign: TextAlign.center,
                          style: NA.fontStyleNormal(context),
                        ),
                        LoginButton(),
                      ],
                    ),
                  );
                },
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward),
                label: Text(NA.t('next')),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
