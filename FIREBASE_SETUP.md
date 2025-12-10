# Firebase Configuration

**IMPORTANT**: You need to set up Firebase for this app to enable real-time collaboration.

## Steps to Configure Firebase

### 1. Create a Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Follow the wizard to create a new project
4. Enable **Realtime Database** in the Firebase Console

### 2. Configure for Android

1. In Firebase Console, click "Add app" → Select Android
2. Enter package name: `com.whiteboard.whiteboard_collab`
3. Download `google-services.json`
4. Place it in: `android/app/google-services.json`

### 3. Configure for iOS

1. In Firebase Console, click "Add app" → Select iOS
2. Enter bundle ID: `com.whiteboard.whiteboardCollab`  
3. Download `GoogleService-Info.plist`
4. Place it in: `ios/Runner/GoogleService-Info.plist`

### 4. Configure for Web (Optional)

1. In Firebase Console, click "Add app" → Select Web
2. Copy the Firebase configuration object
3. Create `web/firebase-config.js` with the configuration

### 5. Update Realtime Database Rules

In Firebase Console → Realtime Database → Rules, set:

```json
{
  "rules": {
    "sessions": {
      "$sessionId": {
        ".read": true,
        ".write": true
      }
    }
  }
}
```

⚠️ **Note**: These rules allow public read/write. For production, implement proper authentication.

### 6. Run the App

After configuring Firebase:
```bash
flutter pub get
flutter run
```

## Testing Without Firebase

The app will continue to work without Firebase, but real-time collaboration features will not function. You can still use the whiteboard locally to draw.
