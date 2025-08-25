import 'package:serverpod/serverpod.dart';

/// User management endpoint with authentication features.
/// Demonstrates how to work with user authentication and sessions.
class UserEndpoint extends Endpoint {
  /// Gets the current user's profile information.
  /// Requires the user to be signed in.
  Future<Map<String, dynamic>?> getUserProfile(Session session) async {
    // Check if user is authenticated
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User not authenticated');
    }

    // Return user profile information
    // In a real app, you would fetch this from your database
    return {
      'userId': userId,
      'projectName': '{{project-name}}',
      'lastLogin': DateTime.now().toIso8601String(),
      'preferences': {
        'theme': 'light',
        'notifications': true,
      },
    };
  }

  /// Updates user preferences.
  /// Requires authentication and validates input data.
  Future<bool> updatePreferences(
    Session session,
    Map<String, dynamic> preferences,
  ) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User not authenticated');
    }

    // Validate preferences
    final allowedKeys = {'theme', 'notifications', 'language'};
    final invalidKeys = preferences.keys.where((key) => !allowedKeys.contains(key));
    
    if (invalidKeys.isNotEmpty) {
      throw Exception('Invalid preference keys: ${invalidKeys.join(', ')}');
    }

    // In a real app, save preferences to database
    // For now, just simulate success
    session.log('User $userId updated preferences: $preferences');
    
    return true;
  }

  /// Gets public user statistics (no auth required).
  /// Demonstrates public endpoints that don't require authentication.
  Future<Map<String, dynamic>> getPublicStats(Session session) async {
    return {
      'projectName': '{{project-name}}',
      'totalUsers': 1250, // Mock data
      'activeToday': 47,
      'serverUptime': '${DateTime.now().difference(DateTime(2024, 1, 1)).inDays} days',
      'lastUpdated': DateTime.now().toIso8601String(),
    };
  }

  /// Signs out the current user.
  /// Cleans up the user session.
  Future<bool> signOut(Session session) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      return false; // Already signed out
    }

    // Sign out the user
    await session.auth.signOut();
    session.log('User $userId signed out');
    
    return true;
  }
}