import 'package:serverpod/serverpod.dart';

/// Example endpoint demonstrating basic Serverpod functionality.
/// This endpoint provides simple methods for testing client-server communication.
class ExampleEndpoint extends Endpoint {
  /// Returns a greeting message.
  /// This is the most basic endpoint method - it takes a name and returns a greeting.
  Future<String> hello(Session session, String name) async {
    return 'Hello $name! Welcome to {{project-name}}!';
  }

  /// Returns server information.
  /// Demonstrates how to access session information and return structured data.
  Future<Map<String, dynamic>> serverInfo(Session session) async {
    return {
      'projectName': '{{project-name}}',
      'version': '1.0.0',
      'serverTime': DateTime.now().toIso8601String(),
      'sessionId': session.sessionId,
      'isAuthenticated': await session.isSignedIn,
    };
  }

  /// Echoes back the provided data.
  /// Useful for testing serialization and deserialization.
  Future<Map<String, dynamic>> echo(
    Session session,
    Map<String, dynamic> data,
  ) async {
    return {
      'echo': data,
      'timestamp': DateTime.now().toIso8601String(),
      'receivedAt': 'server',
    };
  }

  /// Performs a simple calculation.
  /// Demonstrates parameter validation and error handling.
  Future<double> calculate(
    Session session,
    double a,
    double b,
    String operation,
  ) async {
    switch (operation.toLowerCase()) {
      case 'add':
        return a + b;
      case 'subtract':
        return a - b;
      case 'multiply':
        return a * b;
      case 'divide':
        if (b == 0) {
          throw Exception('Division by zero is not allowed');
        }
        return a / b;
      default:
        throw Exception('Unknown operation: $operation. Supported: add, subtract, multiply, divide');
    }
  }
}