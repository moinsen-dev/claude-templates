import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart';
import 'serverpod_service.dart';

/// Authentication service for managing user sign-in, sign-out, and user state.
/// This service wraps Serverpod's authentication functionality and provides
/// convenient methods for user management.
class AuthService extends ChangeNotifier {
  final ServerpodService _serverpodService;
  UserInfo? _currentUser;
  bool _isLoading = false;

  AuthService(this._serverpodService) {
    _init();
  }

  UserInfo? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  bool get isLoading => _isLoading;

  /// Initialize the authentication service and check for existing session.
  Future<void> _init() async {
    _setLoading(true);
    try {
      await _checkAuthStatus();
    } finally {
      _setLoading(false);
    }
  }

  /// Check if the user is currently authenticated.
  Future<void> _checkAuthStatus() async {
    try {
      if (_serverpodService.sessionManager.isSignedIn) {
        _currentUser = _serverpodService.sessionManager.signedInUser;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error checking auth status: $e');
    }
  }

  /// Sign in with email and password.
  /// Returns true if sign-in was successful, false otherwise.
  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    try {
      final result = await _serverpodService.sessionManager.signInWithEmail(
        email: email,
        password: password,
      );
      
      if (result.success) {
        _currentUser = result.userInfo;
        notifyListeners();
        return true;
      } else {
        debugPrint('Sign-in failed: ${result.failReason}');
        return false;
      }
    } catch (e) {
      debugPrint('Error during email sign-in: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Register a new user with email and password.
  /// Returns true if registration was successful, false otherwise.
  Future<bool> registerWithEmail({
    required String email,
    required String password,
    required String userName,
  }) async {
    _setLoading(true);
    try {
      final result = await _serverpodService.sessionManager.createAccountRequest(
        userName: userName,
        email: email,
        password: password,
      );
      
      if (result.success) {
        // After successful registration, sign in the user
        return await signInWithEmail(email: email, password: password);
      } else {
        debugPrint('Registration failed: ${result.failReason}');
        return false;
      }
    } catch (e) {
      debugPrint('Error during registration: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Sign out the current user.
  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _serverpodService.sessionManager.signOut();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Error during sign-out: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Get user profile information from the server.
  Future<Map<String, dynamic>?> getUserProfile() async {
    if (!isSignedIn) return null;
    
    try {
      return await _serverpodService.client.user.getUserProfile();
    } catch (e) {
      debugPrint('Error fetching user profile: $e');
      return null;
    }
  }

  /// Update user preferences on the server.
  Future<bool> updateUserPreferences(Map<String, dynamic> preferences) async {
    if (!isSignedIn) return false;
    
    try {
      return await _serverpodService.client.user.updatePreferences(preferences);
    } catch (e) {
      debugPrint('Error updating preferences: $e');
      return false;
    }
  }

  /// Reset password for the given email.
  Future<bool> resetPassword(String email) async {
    try {
      final result = await _serverpodService.sessionManager.requestPasswordReset(
        email: email,
      );
      return result.success;
    } catch (e) {
      debugPrint('Error requesting password reset: $e');
      return false;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}