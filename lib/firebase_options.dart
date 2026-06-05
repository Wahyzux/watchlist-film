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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyAsoHgjxtwWKvPoV-flsEMqSrCY2-l88DU',
    appId: '1:500655905081:web:ff8a893fcc3a732a1870e8',
    messagingSenderId: '500655905081',
    projectId: 'tugassakhir-a499e',
    authDomain: 'tugassakhir-a499e.firebaseapp.com',
    storageBucket: 'tugassakhir-a499e.firebasestorage.app',
    measurementId: 'G-1YMK8VE0CT',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAytYJAXllGt9-xIw2yPy9J3oJJwKgmzgQ',
    appId: '1:500655905081:android:b9f357b1e89dc58a1870e8',
    messagingSenderId: '500655905081',
    projectId: 'tugassakhir-a499e',
    storageBucket: 'tugassakhir-a499e.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAsoHgjxtwWKvPoV-flsEMqSrCY2-l88DU',
    appId: '1:500655905081:web:3e3aed260517ae9d1870e8',
    messagingSenderId: '500655905081',
    projectId: 'tugassakhir-a499e',
    authDomain: 'tugassakhir-a499e.firebaseapp.com',
    storageBucket: 'tugassakhir-a499e.firebasestorage.app',
    measurementId: 'G-HME56H0FTY',
  );
}
