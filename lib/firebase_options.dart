// File generated for the Firebase project "products-a8e76".
//
// The values below are the public Firebase client configuration (the same
// values previously hard-coded in web/index.html and android/app/google-services.json).
// They are not secrets: access is controlled by Firebase Security Rules.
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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for $defaultTargetPlatform. '
          'Run the FlutterFire CLI again to add support for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDjf0nD66kHrutneuO43IDTWKN35CWVd1Q',
    appId: '1:117568473322:web:70ab03f584d9e99f7a6f93',
    messagingSenderId: '117568473322',
    projectId: 'products-a8e76',
    authDomain: 'products-a8e76.firebaseapp.com',
    storageBucket: 'products-a8e76.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAXZ0WfP8yBvjqLInq2tGtzQm-shVA34tU',
    appId: '1:117568473322:android:ce6cf7e59cf236e67a6f93',
    messagingSenderId: '117568473322',
    projectId: 'products-a8e76',
    storageBucket: 'products-a8e76.appspot.com',
  );
}
