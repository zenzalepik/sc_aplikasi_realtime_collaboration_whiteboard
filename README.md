# Collaborative Whiteboard App

A real-time collaborative whiteboard application built with Flutter and Firebase.

## Features

✨ **Real-time Collaboration** - Multiple users can draw together in real-time
🎨 **Drawing Tools** - Pen, eraser, multiple colors, adjustable stroke width
👥 **User Presence** - See who's online and active
🚀 **Simple Access** - No login required, just enter your name
📱 **Cross-platform** - Works on Android, iOS, and Web

## Quick Start

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Firebase account (for real-time collaboration)

### Installation

1. Clone the repository:
```bash
cd sc_aplikasi_realtime_collaboration_whiteboard
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up Firebase (Required for real-time collaboration):
   - Follow instructions in [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

4. Run the app:
```bash
flutter run
```

## How to Use

1. **First Time**: Enter your name when prompted
2. **Drawing**: Use the toolbar to select colors, adjust stroke width, switch between pen/eraser
3. **Collaboration**: Share the session with others - they'll see your drawings in real-time!
4. **Controls**:
   - Pen/Eraser toggle
   - Color picker (10 colors)
   - Stroke width slider (1-20)
   - Undo/Redo buttons
   - Clear canvas

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── drawing_data.dart              # Data models
├── screens/
│   ├── name_entry_screen.dart         # Name input screen
│   └── whiteboard_screen.dart         # Main whiteboard
├── services/
│   └── firebase_service.dart          # Firebase integration
└── widgets/
    ├── drawing_toolbar.dart           # Drawing controls
    └── active_users_widget.dart       # Online users display
```

## Technologies Used

- **Flutter** - UI framework
- **Firebase Realtime Database** - Real-time data sync
- **Flutter Painter V2** - Drawing library
- **Provider** - State management
- **Shared Preferences** - Local storage

## Firebase Configuration

See [FIREBASE_SETUP.md](FIREBASE_SETUP.md) for detailed Firebase setup instructions.

## Notes

- Currently uses a single default session for all users
- Firebase rules should be configured for production use
- The app works offline but collaboration requires internet connection

## License

MIT License - feel free to use for your projects!
