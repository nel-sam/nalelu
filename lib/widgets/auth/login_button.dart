import 'dart:core';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/auth/auth_notifier.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';

class LoginButton extends StatefulWidget {
  final Function()? onLogin;

  const LoginButton({super.key, this.onLogin});

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true, count: 2);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _logout() async {
    final auth = context.read<AuthNotifier>();
    final config = context.read<ConfigNotifier>();
    setState(() => isLoading = true);

    // Reintroduce if we want the browser popup window to show and perform a
    // "real" logout with the auth provider. For now, we just clear the local tokens and state.
    // final currentIdToken = authNotifier.state.idToken;
    // if (currentIdToken.isNotEmpty) {
    //   await authService.performLogout(currentIdToken);
    // }

    await auth.logout();
    await config.load();
    if (mounted) setState(() => isLoading = false);
  }

  Future<void> _login() async {
    final auth = context.read<AuthNotifier>();
    final config = context.read<ConfigNotifier>();
    // Read before the await: the context may be gone afterwards.
    final messenger = ScaffoldMessenger.maybeOf(context);
    setState(() => isLoading = true);

    final bool loggedIn;
    try {
      loggedIn = await auth.login();
    } catch (error) {
      // Entra, the network or the keychain failed. Stay logged out and say so.
      debugPrint('Login failed: ${error.runtimeType}');
      if (mounted) setState(() => isLoading = false);
      messenger?.showSnackBar(SnackBar(content: Text(NA.t('login_failed'))));
      return;
    }

    // The user closed the sign-in page: still logged out.
    if (!loggedIn) {
      if (mounted) setState(() => isLoading = false);
      return;
    }

    await config.load();
    if (mounted) setState(() => isLoading = false);
    widget.onLogin?.call();
  }

  Widget _buildButton(bool isLoggedIn) {
    final button = ElevatedButton(
      onPressed: isLoading ? null : () => isLoggedIn ? _logout() : _login(),
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
        foregroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        minimumSize: const Size(110, 42),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
      ),
      child: isLoading
          ? const CircularProgressIndicator(
              constraints: BoxConstraints.tightFor(width: 20, height: 20))
          : Text(isLoggedIn ? NA.t('logout') : NA.t('login')),
    );

    if (!isLoggedIn) {
      return ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 1.08).animate(
          CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
        ),
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.primary.withAlpha(21),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          child: button,
        ),
      );
    }

    return button;
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthNotifier>();
    if (!auth.isLoaded) return const NSpinner();
    return _buildButton(auth.isLoggedIn);
  }
}
