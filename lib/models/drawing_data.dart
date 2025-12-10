import 'package:flutter/material.dart';

/// Model to represent a user in the whiteboard session
class UserPresence {
  final String userId;
  final String userName;
  final Color cursorColor;
  final DateTime lastActive;

  UserPresence({
    required this.userId,
    required this.userName,
    required this.cursorColor,
    required this.lastActive,
  });

  factory UserPresence.fromJson(Map<String, dynamic> json) {
    return UserPresence(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      cursorColor: Color(json['cursorColor'] as int),
      lastActive: DateTime.parse(json['lastActive'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'cursorColor': cursorColor.value,
      'lastActive': lastActive.toIso8601String(),
    };
  }

  UserPresence copyWith({
    String? userId,
    String? userName,
    Color? cursorColor,
    DateTime? lastActive,
  }) {
    return UserPresence(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      cursorColor: cursorColor ?? this.cursorColor,
      lastActive: lastActive ?? this.lastActive,
    );
  }
}

/// Model to represent a drawing action for Firebase sync
class DrawingAction {
  final String actionId;
  final String userId;
  final String actionType; // 'draw', 'erase', 'clear'
  final Map<String, dynamic> data;
  final DateTime timestamp;

  DrawingAction({
    required this.actionId,
    required this.userId,
    required this.actionType,
    required this.data,
    required this.timestamp,
  });

  factory DrawingAction.fromJson(Map<String, dynamic> json) {
    return DrawingAction(
      actionId: json['actionId'] as String,
      userId: json['userId'] as String,
      actionType: json['actionType'] as String,
      data: Map<String, dynamic>.from(json['data'] as Map),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'actionId': actionId,
      'userId': userId,
      'actionType': actionType,
      'data': data,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
