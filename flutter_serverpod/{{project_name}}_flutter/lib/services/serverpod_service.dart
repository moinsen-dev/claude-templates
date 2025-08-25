import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:{{project_name}}_client/{{project_name}}_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class for managing Serverpod client connection and communication.
/// This service handles all client-server communication through the Serverpod framework.
class ServerpodService {
  static ServerpodService? _instance;
  static ServerpodService get instance {
    if (_instance == null) {
      throw Exception('ServerpodService not initialized. Call ServerpodService.initialize() first.');
    }
    return _instance!;
  }

  late final Client _client;
  late final SessionManager _sessionManager;

  Client get client => _client;
  SessionManager get sessionManager => _sessionManager;

  /// Initialize the Serverpod client and session manager.
  /// This should be called before using any other methods.
  static Future<ServerpodService> initialize() async {
    if (_instance != null) {
      return _instance!;
    }

    _instance = ServerpodService._();
    await _instance!._init();
    return _instance!;
  }

  ServerpodService._();

  Future<void> _init() async {
    // Get the server host from preferences or use default
    final prefs = await SharedPreferences.getInstance();
    final host = prefs.getString('server_host') ?? 'http://localhost:8080/';

    // Initialize the Serverpod client
    _client = Client(
      host,
      authenticationKeyManager: FlutterAuthenticationKeyManager(),
    );

    // Initialize session manager for authentication
    _sessionManager = SessionManager(
      caller: _client.modules.auth,
    );

    // Connect the client
    await _client.openStreamingConnection();
  }

  /// Update the server host and reconnect.
  /// Useful for switching between development and production environments.
  Future<void> updateHost(String newHost) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('server_host', newHost);
    
    // Close existing connection
    await _client.closeStreamingConnection();
    
    // Reinitialize with new host
    await _init();
  }

  /// Test server connectivity.
  /// Returns true if the server is reachable and responding.
  Future<bool> testConnection() async {
    try {
      // Try to call a simple endpoint
      final response = await _client.example.hello('Connection Test');
      return response.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get server information including version and status.
  Future<Map<String, dynamic>?> getServerInfo() async {
    try {
      return await _client.example.serverInfo();
    } catch (e) {
      return null;
    }
  }

  /// Close the Serverpod connection.
  /// Should be called when the app is being disposed.
  Future<void> dispose() async {
    await _client.closeStreamingConnection();
  }
}