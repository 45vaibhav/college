// File: lib/firebase_options.dart
// Generated automatically by FlutterFire CLI
// DO NOT edit manually unless you re-run `flutterfire configure`

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macOS. '
          'Run the FlutterFire CLI again to configure this platform.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Windows. '
          'Run the FlutterFire CLI again to configure this platform.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Linux. '
          'Run the FlutterFire CLI again to configure this platform.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // 🌐 Web configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBc-rXixpTEwhpggZsGBvk3T2KKVycy5oM',
    appId: '1:1058731291017:web:ac7a2204955727c11ab158',
    messagingSenderId: '1058731291017',
    projectId: 'college-f7365',
    authDomain: 'college-f7365.firebaseapp.com',
    storageBucket: 'college-f7365.firebasestorage.app',
    measurementId: 'G-0PSE7H2925',
  );

  // 🤖 Android configuration
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCs1dotQjRWC3Wn7SHdOoU7OKi53r4o9kM',
    appId: '1:1058731291017:android:d514433516e63e101ab158',
    messagingSenderId: '1058731291017',
    projectId: 'college-f7365',
    storageBucket: 'college-f7365.firebasestorage.app',
  );

  // 🍎 iOS configuration
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCckmNgvt6gBTZWqV_g8paze2Y8mq1b-wo',
    appId: '1:1058731291017:ios:8fb17cf0db4cae071ab158',
    messagingSenderId: '1058731291017',
    projectId: 'college-f7365',
    storageBucket: 'college-f7365.firebasestorage.app',
    iosBundleId: 'com.example.college',
  );
}
