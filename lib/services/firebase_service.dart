import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/task_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Register with email and password
  Future<UserCredential?> registerWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Update display name
      await userCredential.user?.updateDisplayName(name);
      
      return userCredential;
    } catch (e) {
      print('Error registering: $e');
      rethrow;
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      print('Error signing in: $e');
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // CRUD Operations for Tasks

  // Create task
  Future<void> createTask(Task task) async {
    try {
      final taskRef = _database.child('tasks').push();
      await taskRef.set(task.toMap());
    } catch (e) {
      print('Error creating task: $e');
      rethrow;
    }
  }

  // Read tasks (stream)
  Stream<List<Task>> getTasks(String userId) {
    return _database
        .child('tasks')
        .orderByChild('userId')
        .equalTo(userId)
        .onValue
        .map((event) {
      final tasks = <Task>[];
      if (event.snapshot.value != null) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        data.forEach((key, value) {
          final taskData = Map<String, dynamic>.from(value);
          taskData['id'] = key;
          tasks.add(Task.fromMap(taskData));
        });
        // Sort by dateTime descending
        tasks.sort((a, b) => b.dateTime.compareTo(a.dateTime));
      }
      return tasks;
    });
  }

  // Update task
  Future<void> updateTask(Task task) async {
    try {
      await _database.child('tasks').child(task.id).update(task.toMap());
    } catch (e) {
      print('Error updating task: $e');
      rethrow;
    }
  }

  // Delete task
  Future<void> deleteTask(String taskId) async {
    try {
      await _database.child('tasks').child(taskId).remove();
    } catch (e) {
      print('Error deleting task: $e');
      rethrow;
    }
  }

  // Toggle task completion
  Future<void> toggleTaskCompletion(Task task) async {
    try {
      await _database.child('tasks').child(task.id).update({
        'isCompleted': !task.isCompleted,
      });
    } catch (e) {
      print('Error toggling task: $e');
      rethrow;
    }
  }

  // Get completed tasks count
  Future<int> getCompletedTasksCount(String userId) async {
    try {
      final snapshot = await _database
          .child('tasks')
          .orderByChild('userId')
          .equalTo(userId)
          .once();
      
      if (snapshot.snapshot.value == null) return 0;
      
      final data = Map<String, dynamic>.from(snapshot.snapshot.value as Map);
      int count = 0;
      data.forEach((key, value) {
        final taskData = Map<String, dynamic>.from(value);
        if (taskData['isCompleted'] == true) count++;
      });
      return count;
    } catch (e) {
      print('Error getting completed tasks count: $e');
      return 0;
    }
  }
}