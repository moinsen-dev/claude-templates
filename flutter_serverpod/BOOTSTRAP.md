# Flutter Serverpod Full-Stack Template

A comprehensive full-stack Flutter application template using Serverpod backend framework. Build your entire app in Dart with automatic code generation, type-safe APIs, built-in authentication, and PostgreSQL database integration.

## Features

- **Full-Stack Dart Development**: Write both client and server code in Dart
- **Serverpod Backend Framework**: Modern, scalable backend with automatic code generation  
- **Type-Safe API Communication**: Automatic client-server code generation from endpoints
- **Built-in Authentication**: Email, Google, Apple, and Firebase authentication support
- **PostgreSQL Database Integration**: Type-safe ORM with migrations and relationships
- **YAML-Based Models**: Define data models once, generate code for client and server
- **Real-time Communication**: WebSocket support for real-time features
- **Session Management**: Built-in user session handling and security
- **Docker Development Environment**: Containerized PostgreSQL for consistent development
- **Production Ready**: Cloud deployment configurations and best practices
- **VS Code Integration**: Enhanced development experience with Serverpod extension
- **Hot Reload Support**: Fast development iteration for both client and server
- **Comprehensive Testing**: Unit and integration testing setup for all components
- **Clean Architecture**: Well-structured project organization following Serverpod conventions

## Dependencies

- **Server**: serverpod, serverpod_auth_server, serverpod_serialization
- **Client**: serverpod_flutter, serverpod_auth_shared_flutter  
- **Flutter**: flutter, flutter_bloc, go_router, shared_preferences
- **Database**: postgres, serverpod_postgres
- **Testing**: test, flutter_test, mockito
- **Development**: build_runner, json_annotation

## Tools

- **Serverpod CLI**: Project management, code generation, and migrations
- **Docker**: PostgreSQL database container for development
- **VS Code Extension**: Enhanced IDE support with syntax highlighting
- **PostgreSQL**: Robust relational database with full Serverpod integration
- **Dart Analysis**: Static code analysis and linting
- **GitHub Actions**: CI/CD pipeline for automated testing and deployment

## Setup

```bash
# Install Serverpod CLI globally
dart pub global activate serverpod_cli

# Install Docker (required for database)
# On macOS: brew install docker
# On Windows: Install Docker Desktop
# On Linux: Install docker and docker-compose

# Navigate to project directory
cd {{project-name-kebab}}

# Start the database (required before running server)
cd {{project_name}}_server
docker compose up -d

# Install server dependencies and generate code
dart pub get
serverpod generate

# Create initial database migration
serverpod create-migration

# Start the development server
dart bin/main.dart

# In a new terminal, install Flutter app dependencies
cd ../{{project_name}}_flutter
flutter pub get

# Run the Flutter app
flutter run
```

Additional setup for authentication:

```bash
# Configure authentication providers (optional)
# 1. Set up Google Sign-In in Google Cloud Console
# 2. Set up Apple Sign-In in Apple Developer Portal  
# 3. Set up Firebase project for Firebase Auth
# 4. Update config/development.yaml with your credentials

# Apply database migrations (if any pending)
cd {{project_name}}_server
serverpod create-migration --apply
```

Development workflow:

```bash
# After modifying models or endpoints, regenerate code
cd {{project_name}}_server
serverpod generate

# Create database migration after model changes
serverpod create-migration

# Run tests
dart test

# Run Flutter tests
cd ../{{project_name}}_flutter
flutter test
```