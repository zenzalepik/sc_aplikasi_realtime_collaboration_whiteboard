import '../models/drawing_data.dart';

/// Service to handle data operations for the whiteboard
/// Firebase removed for Windows/desktop compatibility
/// This is a stub service that does nothing (local-only mode)
class FirebaseService {
  String? _sessionId;
  String? _userId;

  /// Initialize the service with a session ID
  void initialize(String sessionId, String userId) {
    _sessionId = sessionId;
    _userId = userId;
  }

  /// Set user online status (no-op in local mode)
  Future<void> setUserOnline(UserPresence user) async {
    // No-op: Firebase not available
  }

  /// Set user offline status (no-op in local mode)
  Future<void> setUserOffline(String userId) async {
    // No-op: Firebase not available
  }

  /// Listen to active users (returns empty stream in local mode)
  Stream<Map<String, UserPresence>> watchActiveUsers() {
    return Stream.value({});
  }

  /// Broadcast a drawing action (no-op in local mode)
  Future<void> broadcastDrawingAction(DrawingAction action) async {
    // No-op: Firebase not available
  }

  /// Listen to drawing actions from other users (returns empty stream)
  Stream<DrawingAction> watchDrawingActions() {
    return const Stream.empty();
  }

  /// Clear all drawings (no-op in local mode)
  Future<void> clearAllDrawings() async {
    // No-op: Firebase not available
  }

  /// Update user's last active timestamp (no-op in local mode)
  Future<void> updateUserActivity(String userId) async {
    // No-op: Firebase not available
  }

  /// Clear all data (no-op in local mode)
  Future<void> clearAllSessionData() async {
    // No-op: Firebase not available
  }

  /// Check if Firebase is available (always false in this version)
  bool get isAvailable => false;

  /// Dispose of resources
  void dispose() {
    // No-op: Nothing to clean up
  }
}
