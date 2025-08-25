# {{project-name}}

A modern full-stack Flutter application built with **Serverpod** - the backend framework designed specifically for Flutter developers. This project demonstrates a complete setup with authentication, database integration, and real-time communication, all written in Dart.

## 🚀 Features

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

## 📁 Project Structure

```
{{project-name}}/
├── {{project_name}}_server/          # Serverpod backend server
│   ├── bin/main.dart                  # Server entry point
│   ├── lib/src/
│   │   ├── endpoints/                 # API endpoints
│   │   ├── models/                    # YAML model definitions (.spy.yaml)
│   │   └── generated/                 # Auto-generated code
│   ├── config/                        # Server configuration files
│   ├── migrations/                    # Database migration files
│   ├── docker-compose.yaml           # Development database setup
│   └── Dockerfile                     # Production deployment
├── {{project_name}}_client/          # Generated client library
│   └── lib/src/protocol/              # Auto-generated client code
├── {{project_name}}_flutter/         # Flutter application
│   ├── lib/
│   │   ├── pages/                     # UI screens
│   │   ├── services/                  # Business logic services
│   │   └── widgets/                   # Reusable UI components
│   └── assets/                        # Images, fonts, etc.
└── .vscode/                           # VS Code configuration
```

## 🛠️ Prerequisites

Before you begin, ensure you have the following installed:

- **Dart SDK**: 3.0.0 or higher
- **Flutter SDK**: 3.0.0 or higher
- **Docker**: For running PostgreSQL database
- **Git**: For version control

### Install Serverpod CLI

```bash
dart pub global activate serverpod_cli
```

## 🚀 Quick Start

### 1. Start the Database

```bash
cd {{project_name}}_server
docker compose up -d
```

This starts a PostgreSQL database container with the following details:
- **Host**: localhost:8090
- **Database**: {{project_name}}_dev
- **User**: postgres
- **Password**: {{project_name}}_password

### 2. Set Up the Server

```bash
cd {{project_name}}_server
dart pub get
serverpod generate
serverpod create-migration
dart bin/main.dart
```

The server will start on:
- **API**: http://localhost:8080
- **Insights**: http://localhost:8081
- **Web**: http://localhost:8082

### 3. Set Up the Client

```bash
cd {{project_name}}_client
dart pub get
```

### 4. Run the Flutter App

```bash
cd {{project_name}}_flutter
flutter pub get
flutter run
```

## 🔧 Development Workflow

### Making Changes to Models

1. Edit `.spy.yaml` files in `{{project_name}}_server/lib/src/models/`
2. Generate code: `serverpod generate`
3. Create migration: `serverpod create-migration`
4. Restart the server

### Adding New Endpoints

1. Create endpoint class in `{{project_name}}_server/lib/src/endpoints/`
2. Generate code: `serverpod generate`
3. Restart the server
4. Use the new endpoint from Flutter app

### Database Management

```bash
# Create a new migration
serverpod create-migration

# Apply migrations to database
serverpod create-migration --apply

# Reset database (development only)
docker compose down -v
docker compose up -d
```

## 📊 VS Code Integration

This template includes comprehensive VS Code configuration:

- **Launch Configurations**: Debug server, Flutter app, or both together
- **Tasks**: Common development tasks (build, test, migrate, etc.)
- **Extensions**: Recommended extensions for optimal development experience
- **Settings**: Optimized settings for Dart, Flutter, and Serverpod development

### Recommended VS Code Commands

- `Ctrl+Shift+P` → "Serverpod: Generate" - Generate code
- `Ctrl+Shift+P` → "Flutter: Hot Restart" - Restart Flutter app
- `F5` - Start debugging with full-stack configuration

## 🌐 API Documentation

Once the server is running, you can access:

- **Serverpod Insights**: http://localhost:8081 - Server monitoring and logs
- **Health Check**: http://localhost:8080/health - Server health status

### Example API Endpoints

The template includes several example endpoints:

#### Example Endpoint (`/example`)
- `hello(String name)` - Returns a greeting message
- `serverInfo()` - Returns server information
- `echo(Map data)` - Echoes back provided data
- `calculate(double a, double b, String operation)` - Performs calculations

#### User Endpoint (`/user`)
- `getUserProfile()` - Get current user profile (requires auth)
- `updatePreferences(Map preferences)` - Update user preferences (requires auth)
- `getPublicStats()` - Get public application statistics
- `signOut()` - Sign out current user

#### Task Endpoint (`/task`)
- `createTask(Map taskData)` - Create a new task (requires auth)
- `getUserTasks()` - Get user's tasks (requires auth)
- `updateTask(int id, Map updates)` - Update a task (requires auth)
- `deleteTask(int id)` - Delete a task (requires auth)
- `getTaskStats()` - Get user's task statistics (requires auth)

## 🔐 Authentication

The template includes Serverpod's authentication module with support for:

- **Email Authentication**: Sign up and sign in with email/password
- **Social Authentication**: Google, Apple, and Firebase (configurable)
- **Session Management**: Automatic session handling and persistence
- **User Profiles**: Extended user information storage

### Authentication Configuration

Edit `{{project_name}}_server/config/development.yaml` to configure authentication providers:

```yaml
auth:
  enableSignInWithEmail: true
  google:
    enabled: true
    clientId: 'YOUR_GOOGLE_CLIENT_ID'
    clientSecret: 'YOUR_GOOGLE_CLIENT_SECRET'
```

## 🗄️ Database Models

The template includes example models demonstrating Serverpod's YAML-based model system:

### UserProfile (`user_profile.spy.yaml`)
```yaml
class: UserProfile
table: user_profile
fields:
  id: int?
  userId: int
  displayName: String
  bio: String?
  avatarUrl: String?
  preferences: UserPreferences
  createdAt: DateTime
  updatedAt: DateTime?
```

### Task (`task.spy.yaml`)
```yaml
class: Task
table: tasks
fields:
  id: int?
  title: String
  description: String?
  completed: bool
  priority: TaskPriority
  dueDate: DateTime?
  userId: int
  createdAt: DateTime
  updatedAt: DateTime?
```

## 🚢 Deployment

### Development Deployment

The template includes a complete Docker setup for development:

```bash
# Start all services
docker compose up -d

# View logs
docker compose logs -f

# Stop services
docker compose down
```

### Production Deployment

1. **Build the server image**:
   ```bash
   cd {{project_name}}_server
   docker build -t {{project-name-kebab}}-server .
   ```

2. **Configure production environment**:
   - Update `config/production.yaml`
   - Set environment variables for secrets
   - Configure your PostgreSQL database

3. **Deploy Flutter app**:
   ```bash
   cd {{project_name}}_flutter
   flutter build web
   # Deploy build/web/ to your hosting service
   ```

## 🧪 Testing

Run tests for all components:

```bash
# Server tests
cd {{project_name}}_server
dart test

# Flutter tests
cd {{project_name}}_flutter
flutter test

# Integration tests
cd {{project_name}}_flutter
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_test.dart
```

## 📚 Learn More

- **Serverpod Documentation**: https://docs.serverpod.dev/
- **Flutter Documentation**: https://docs.flutter.dev/
- **Dart Documentation**: https://dart.dev/guides

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Troubleshooting

### Common Issues

**Server won't start**
- Ensure Docker is running and database is accessible
- Check that port 8080 is not in use
- Verify all dependencies are installed: `dart pub get`

**Code generation fails**
- Ensure all `.spy.yaml` files have correct syntax
- Run `serverpod generate` from the server directory
- Check for any syntax errors in your endpoint classes

**Flutter app can't connect to server**
- Verify server is running on http://localhost:8080
- Check network connectivity
- Ensure authentication is properly configured

**Database connection issues**
- Verify Docker container is running: `docker ps`
- Check database credentials in `config/development.yaml`
- Restart the database container: `docker compose restart postgres`

### Getting Help

- **GitHub Issues**: Report bugs and request features
- **Serverpod Community**: https://docs.serverpod.dev/community
- **Flutter Community**: https://flutter.dev/community

---

**Happy coding with {{project-name}}! 🚀**