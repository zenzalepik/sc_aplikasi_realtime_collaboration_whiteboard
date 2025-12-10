import 'package:flutter/material.dart';
import 'package:flutter_painter_v2/flutter_painter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'dart:math';
import '../services/firebase_service.dart';
import '../models/drawing_data.dart';
import '../widgets/drawing_toolbar.dart';
import '../widgets/active_users_widget.dart';

/// Main whiteboard screen with real-time collaboration
class WhiteboardScreen extends StatefulWidget {
  const WhiteboardScreen({super.key});

  @override
  State<WhiteboardScreen> createState() => _WhiteboardScreenState();
}

class _WhiteboardScreenState extends State<WhiteboardScreen> {
  late PainterController _painterController;
  late FirebaseService _firebaseService;
  late String _userId;
  late String _userName;

  Map<String, UserPresence> _activeUsers = {};
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeWhiteboard();
  }

  Future<void> _initializeWhiteboard() async {
    // Get user ID and name
    _userId = const Uuid().v4();
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString('user_name') ?? 'Anonymous';

    // Initialize painter controller
    _painterController = PainterController(
      settings: PainterSettings(
        freeStyle: FreeStyleSettings(color: Colors.black, strokeWidth: 3),
      ),
    );

    // Initialize Firebase service
    _firebaseService = FirebaseService();
    const sessionId = 'default_session'; // For MVP, using single session
    _firebaseService.initialize(sessionId, _userId);

    // Set user online
    final userColor = _generateRandomColor();
    await _firebaseService.setUserOnline(
      UserPresence(
        userId: _userId,
        userName: _userName,
        cursorColor: userColor,
        lastActive: DateTime.now(),
      ),
    );

    // Listen to active users
    _firebaseService.watchActiveUsers().listen((users) {
      if (mounted) {
        setState(() => _activeUsers = users);
      }
    });

    // Listen to drawing actions from other users
    _firebaseService.watchDrawingActions().listen((action) {
      // Handle incoming drawing actions from other users
      // Note: Full implementation would require converting action data to PainterController operations
      debugPrint('Received drawing action from ${action.userId}');
    });

    setState(() => _isInitialized = true);
  }

  Color _generateRandomColor() {
    final random = Random();
    return Color.fromARGB(
      255,
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
    );
  }

  void _onColorChanged(Color color) {
    setState(() {
      _painterController.freeStyleColor = color;
    });
  }

  void _onStrokeWidthChanged(double width) {
    setState(() {
      _painterController.freeStyleStrokeWidth = width;
    });
  }

  void _onUndo() {
    _painterController.undo();
  }

  void _onRedo() {
    _painterController.redo();
  }

  void _onClear() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Semua?'),
        content: const Text('Apakah Anda yakin ingin menghapus semua gambar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              _painterController.clearDrawables();
              _firebaseService.clearAllDrawings();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _onEraserToggle(bool isEraser) {
    setState(() {
      if (isEraser) {
        _painterController.freeStyleMode = FreeStyleMode.erase;
      } else {
        _painterController.freeStyleMode = FreeStyleMode.draw;
      }
    });
  }

  Future<void> _onChangeName() async {
    final controller = TextEditingController(text: _userName);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ganti Nama'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Nama Baru',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (result != null && result.trim().isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', result.trim());
      setState(() => _userName = result.trim());

      // Update user presence
      await _firebaseService.setUserOnline(
        UserPresence(
          userId: _userId,
          userName: _userName,
          cursorColor: _activeUsers[_userId]?.cursorColor ?? Colors.blue,
          lastActive: DateTime.now(),
        ),
      );
    }
  }

  Future<void> _onCleanAllData() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Semua Data Firebase?'),
        content: const Text(
          'Ini akan menghapus:\n'
          '• Semua gambar\n'
          '• Semua user presence\n'
          '• Semua data di session ini\n\n'
          'Struktur tabel tetap ada. Tindakan ini tidak bisa dibatalkan!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Clear local canvas
              _painterController.clearDrawables();

              // Clear all Firebase data
              await _firebaseService.clearAllSessionData();

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Semua data berhasil dihapus'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus Semua'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _painterController.dispose();
    _firebaseService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.brush, size: 24),
            const SizedBox(width: 8),
            const Text('Collaborative Whiteboard'),
          ],
        ),
        backgroundColor: Colors.purple.shade600,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          // Clean all data button
          IconButton(
            onPressed: _onCleanAllData,
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Clean All Firebase Data',
            style: IconButton.styleFrom(
              backgroundColor: Colors.red.withOpacity(0.2),
            ),
          ),
          const SizedBox(width: 8),

          // Active users indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      '${_activeUsers.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // User name button
          TextButton.icon(
            onPressed: _onChangeName,
            icon: const Icon(Icons.person, color: Colors.white),
            label: Text(_userName, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Column(
        children: [
          // Toolbar
          DrawingToolbar(
            currentColor: _painterController.freeStyleColor,
            currentStrokeWidth: _painterController.freeStyleStrokeWidth,
            isEraser: _painterController.freeStyleMode == FreeStyleMode.erase,
            onColorChanged: _onColorChanged,
            onStrokeWidthChanged: _onStrokeWidthChanged,
            onUndo: _onUndo,
            onRedo: _onRedo,
            onClear: _onClear,
            onEraserToggle: _onEraserToggle,
          ),

          // Main canvas
          Expanded(
            child: Row(
              children: [
                // Whiteboard canvas
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: FlutterPainter(controller: _painterController),
                    ),
                  ),
                ),

                // Active users sidebar
                ActiveUsersWidget(
                  activeUsers: _activeUsers,
                  currentUserId: _userId,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
