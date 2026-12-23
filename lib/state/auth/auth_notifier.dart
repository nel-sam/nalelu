import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/services/auth/account_service.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/services/auth/token_storage.dart';

/// The one place that knows whether the user is logged in. Provided once at
/// the app root, so every screen sees a login or logout as soon as it happens.
///
/// The tokens themselves stay in [TokenStorage]; ask [AuthService] for an
/// access token when calling the API.
class AuthNotifier extends ChangeNotifier {
  AuthNotifier({
    AuthService? authService,
    TokenStorage? tokenStorage,
    AccountService? accountService,
  })  : _authService = authService ?? AuthService(),
        _tokenStorage = tokenStorage ?? TokenStorage(),
        _accountService = accountService ?? AccountService() {
    // A refresh token the server rejected ends the session anywhere in the app.
    _sessionEnded = AuthService.sessionEnded.listen((_) => _loggedOut());
  }

  final AuthService _authService;
  final TokenStorage _tokenStorage;
  final AccountService _accountService;
  late final StreamSubscription<void> _sessionEnded;

  // Null until [load] has read the stored session.
  bool? _isLoggedIn;
  Account? _account;

  bool get isLoaded => _isLoggedIn != null;
  bool get isLoggedIn => _isLoggedIn ?? false;

  /// The user as the API knows them. Null while logged out, and until the
  /// API answers (offline, or accounts switched off on the API).
  Account? get account => _account;
  bool get isPro => _account?.isPro ?? false;

  /// Reads the stored session. Call once at startup.
  Future<void> load() async {
    _setLoggedIn(await _authService.verifyAuth());
    if (isLoggedIn) await refreshAccount();
  }

  /// Signs in through the browser. False when the user cancels.
  /// Throws when signing in fails; the user stays logged out.
  Future<bool> login() async {
    final tokens = await _authService.performOAuthLogin();
    if (tokens == null) return false;

    await _tokenStorage.saveTokens(tokens);
    _setLoggedIn(true);
    await refreshAccount();
    return true;
  }

  /// Forgets the session on this device. Entra may still remember the user
  /// in the browser; the next sign-in asks which account to use.
  Future<void> logout() async {
    await _tokenStorage.clearTokens();
    _loggedOut();
  }

  /// Asks the API who the user is. The first call creates the user there.
  /// Being offline keeps the session; a 401 from the API ends it.
  Future<void> refreshAccount() async {
    try {
      final account = await _accountService.getMe();
      if (!isLoggedIn) return; // Logged out while waiting.
      _account = account;
      notifyListeners();
    } on AccountUnauthorizedException {
      await _authService.forgetSession();
    } catch (error) {
      debugPrint('Could not load the account: ${error.runtimeType}');
    }
  }

  void _loggedOut() {
    _account = null;
    _setLoggedIn(false, notifyAnyway: true);
  }

  void _setLoggedIn(bool value, {bool notifyAnyway = false}) {
    if (_isLoggedIn == value && !notifyAnyway) return;
    _isLoggedIn = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _sessionEnded.cancel();
    super.dispose();
  }
}
