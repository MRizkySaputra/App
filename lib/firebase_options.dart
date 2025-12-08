
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD6VEhFjlIQUkhuRo80QQDipppLPS-eYpg',
    appId: '1:756360932763:web:4b95783ae6f42520b5853e',
    messagingSenderId: '756360932763',
    projectId: 'app-ayam-bakar-surabaya',
    authDomain: 'app-ayam-bakar-surabaya.firebaseapp.com',
    storageBucket: 'app-ayam-bakar-surabaya.firebasestorage.app',
    measurementId: 'G-09Y7NYNRDD',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB7x1ZYOo629SBuq9CaT5OhfHvyXqYz6wQ',
    appId: '1:756360932763:android:c7a35a0a752ecb2bb5853e',
    messagingSenderId: '756360932763',
    projectId: 'app-ayam-bakar-surabaya',
    storageBucket: 'app-ayam-bakar-surabaya.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC_bRnaIYcdgmfAGjBVH0eScgphEFh3FgA',
    appId: '1:756360932763:ios:49eaed9d95acc25db5853e',
    messagingSenderId: '756360932763',
    projectId: 'app-ayam-bakar-surabaya',
    storageBucket: 'app-ayam-bakar-surabaya.firebasestorage.app',
    iosClientId: '756360932763-0cldv26tt6fm5fmpbsma61cs26fl1tmc.apps.googleusercontent.com',
    iosBundleId: 'com.example.appAbs',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyC_bRnaIYcdgmfAGjBVH0eScgphEFh3FgA',
    appId: '1:756360932763:ios:49eaed9d95acc25db5853e',
    messagingSenderId: '756360932763',
    projectId: 'app-ayam-bakar-surabaya',
    storageBucket: 'app-ayam-bakar-surabaya.firebasestorage.app',
    iosClientId: '756360932763-0cldv26tt6fm5fmpbsma61cs26fl1tmc.apps.googleusercontent.com',
    iosBundleId: 'com.example.appAbs',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyD6VEhFjlIQUkhuRo80QQDipppLPS-eYpg',
    appId: '1:756360932763:web:cadc11fe390e58a6b5853e',
    messagingSenderId: '756360932763',
    projectId: 'app-ayam-bakar-surabaya',
    authDomain: 'app-ayam-bakar-surabaya.firebaseapp.com',
    storageBucket: 'app-ayam-bakar-surabaya.firebasestorage.app',
    measurementId: 'G-0KB9CNKPNB',
  );
}
