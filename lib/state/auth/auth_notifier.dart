import 'package:material_ui/material_ui.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/services/auth/token_storage.dart';

/// The one place that knows whether the user is logged in. Provided once at
/// the app root, so every screen sees a login or logout as soon as it happens.
///
/// The tokens themselves stay in [TokenStorage]; ask [AuthService] for an
/// access token when calling the API.
class AuthNotifier extends ChangeNotifier {
  AuthNotifier({AuthService? authService, TokenStorage? tokenStorage})
      : _authService = authService ?? AuthService(),
        _tokenStorage = tokenStorage ?? TokenStorage();

  final AuthService _authService;
  final TokenStorage _tokenStorage;

  // Null until [load] has read the stored session.
  bool? _isLoggedIn;

  bool get isLoaded => _isLoggedIn != null;
  bool get isLoggedIn => _isLoggedIn ?? false;

  /// Reads the stored session. Call once at startup.
  Future<void> load() async {
    _setLoggedIn(await _authService.verifyAuth());
  }

  /// Signs in through the browser. False when the user cancels.
  /// Throws when signing in fails; the user stays logged out.
  Future<bool> login() async {
    final tokens = await _authService.performOAuthLogin();
    if (tokens == null) return false;

    await _tokenStorage.saveTokens(tokens);
    _setLoggedIn(true);
    return true;
  }

  /// Forgets the session on this device.
  Future<void> logout() async {
    await _tokenStorage.clearTokens();
    _setLoggedIn(false);
  }

  void _setLoggedIn(bool value) {
    if (_isLoggedIn == value) return;
    _isLoggedIn = value;
    notifyListeners();
  }
}
