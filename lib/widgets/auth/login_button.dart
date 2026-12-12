import 'dart:core';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/services/auth/token_storage.dart';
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
  final authService = AuthService();
  final tokenStorage = TokenStorage();
  late AnimationController _pulseController;
  bool isLoading = false;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true, count: 2);
  }

  dynamic _logout(AuthNotifier authNotifier) async {
    final config = context.read<ConfigNotifier>();
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    // Reintroduce if we want the browser popup window to show and perform a
    // "real" logout with the auth provider. For now, we just clear the local tokens and state.
    // final currentIdToken = authNotifier.state.idToken;
    // if (currentIdToken.isNotEmpty) {
    //   await authService.performLogout(currentIdToken);
    // }

    await tokenStorage.clearTokens();
    await config.load();
    if (!mounted) return;

    authNotifier.logout();

    if (mounted) {
      setState(() {
        isLoggedIn = false;
        isLoading = false;
      });
    }
  }

  dynamic _login(AuthNotifier authNotifier) async {
    final config = context.read<ConfigNotifier>();
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    final tokens = await authService.performOAuthLogin();

    if (!mounted) return;

    await tokenStorage.saveTokens(tokens);
    // The tokens are empty when the user cancels the login.
    if (tokens.accessToken.isNotEmpty) await config.load();
    if (!mounted) return;

    authNotifier.login(
      idToken: tokens.idToken,
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );

    if (mounted) {
      setState(() {
        isLoggedIn = true;
        isLoading = false;
      });
    }

    if (widget.onLogin != null) {
      widget.onLogin!();
    }
  }

  Future<({bool isLoggedIn})> _initialize() async {
    final result = await AuthService().verifyAuth();
    return (isLoggedIn: result);
  }

  Widget _buildButton(AuthNotifier authNotifier, bool isLoggedIn) {
    final button = ElevatedButton(
      onPressed: isLoading
          ? null
          : () => isLoggedIn ? _logout(authNotifier) : _login(authNotifier),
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
    return ChangeNotifierProvider(
      create: ((context) => AuthNotifier()),
      child: Consumer<AuthNotifier>(
        builder: (context, authNotifier, child) {
          return FutureBuilder<({bool isLoggedIn})>(
            future: _initialize(),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const NSpinner();
              }

              isLoggedIn = snapshot.data?.isLoggedIn ?? false;
              return _buildButton(authNotifier, isLoggedIn);
            },
          );
        },
      ),
    );
  }
}
