import 'package:serverpod/serverpod.dart';

/// Task management endpoint demonstrating CRUD operations.
/// Shows how to work with database models and user authentication.
class TaskEndpoint extends Endpoint {
  /// Creates a new task for the authenticated user.
  Future<Map<String, dynamic>> createTask(
    Session session,
    Map<String, dynamic> taskData,
  ) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User must be authenticated to create tasks');
    }

    // Validate required fields
    if (taskData['title'] == null || taskData['title'].toString().isEmpty) {
      throw Exception('Task title is required');
    }

    // Create task (in real implementation, use generated Task model)
    final task = {
      'id': DateTime.now().millisecondsSinceEpoch, // Mock ID
      'title': taskData['title'],
      'description': taskData['description'],
      'completed': false,
      'priority': taskData['priority'] ?? 'medium',
      'dueDate': taskData['dueDate'],
      'userId': userId,
      'createdAt': DateTime.now().toIso8601String(),
      'updatedAt': null,
    };

    // In real implementation:
    // final task = Task(
    //   title: taskData['title'],
    //   description: taskData['description'],
    //   completed: false,
    //   priority: TaskPriority.values.byName(taskData['priority'] ?? 'medium'),
    //   dueDate: taskData['dueDate'] != null ? DateTime.parse(taskData['dueDate']) : null,
    //   userId: userId,
    //   createdAt: DateTime.now(),
    // );
    // await Task.db.insertRow(session, task);

    session.log('Created task for user $userId: ${task['title']}');
    return task;
  }

  /// Gets all tasks for the authenticated user.
  Future<List<Map<String, dynamic>>> getUserTasks(Session session) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User must be authenticated to view tasks');
    }

    // Mock tasks data (in real implementation, fetch from database)
    final tasks = [
      {
        'id': 1,
        'title': 'Welcome to {{project-name}}!',
        'description': 'This is your first task. Try completing it!',
        'completed': false,
        'priority': 'medium',
        'dueDate': DateTime.now().add(const Duration(days: 7)).toIso8601String(),
        'userId': userId,
        'createdAt': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
        'updatedAt': null,
      },
      {
        'id': 2,
        'title': 'Explore the app features',
        'description': 'Take a look around and see what you can do',
        'completed': false,
        'priority': 'low',
        'dueDate': null,
        'userId': userId,
        'createdAt': DateTime.now().subtract(const Duration(minutes: 30)).toIso8601String(),
        'updatedAt': null,
      },
    ];

    // In real implementation:
    // return await Task.db.find(
    //   session,
    //   where: (t) => t.userId.equals(userId),
    //   orderBy: (t) => t.createdAt,
    //   orderDescending: true,
    // );

    return tasks;
  }

  /// Updates an existing task.
  Future<Map<String, dynamic>> updateTask(
    Session session,
    int taskId,
    Map<String, dynamic> updates,
  ) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User must be authenticated to update tasks');
    }

    // In real implementation, verify task ownership and update
    final updatedTask = {
      'id': taskId,
      'title': updates['title'] ?? 'Updated task',
      'description': updates['description'],
      'completed': updates['completed'] ?? false,
      'priority': updates['priority'] ?? 'medium',
      'dueDate': updates['dueDate'],
      'userId': userId,
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
      'updatedAt': DateTime.now().toIso8601String(),
    };

    session.log('Updated task $taskId for user $userId');
    return updatedTask;
  }

  /// Deletes a task.
  Future<bool> deleteTask(Session session, int taskId) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User must be authenticated to delete tasks');
    }

    // In real implementation:
    // final task = await Task.db.findById(session, taskId);
    // if (task?.userId != userId) {
    //   throw Exception('Task not found or access denied');
    // }
    // await Task.db.deleteRow(session, task);

    session.log('Deleted task $taskId for user $userId');
    return true;
  }

  /// Gets task statistics for the user.
  Future<Map<String, dynamic>> getTaskStats(Session session) async {
    final userId = await session.auth.authenticatedUserId;
    if (userId == null) {
      throw Exception('User must be authenticated to view statistics');
    }

    // Mock statistics
    return {
      'totalTasks': 15,
      'completedTasks': 8,
      'pendingTasks': 7,
      'overdueTasks': 2,
      'completionRate': 0.53,
      'lastActivity': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
    };
  }
}