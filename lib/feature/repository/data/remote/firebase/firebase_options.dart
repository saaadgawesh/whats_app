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
    apiKey: 'AIzaSyAqpLESfq7zSUqsopze5EoBMHH1zaOOi_U',
    appId: '1:637297876006:web:5b21c8a9e7e06a47125ae7',
    messagingSenderId: '637297876006',
    projectId: 'chatapp-13174',
    authDomain: 'chatapp-13174.firebaseapp.com',
    storageBucket: 'chatapp-13174.firebasestorage.app',
    measurementId: 'G-MCS0K9BPPM',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAAsyqQp7RyYlR3KBB2LsBGfg6TNPlcB9E',
    appId: '1:637297876006:android:0a2a74bfb020f1c9125ae7',
    messagingSenderId: '637297876006',
    projectId: 'chatapp-13174',
    storageBucket: 'chatapp-13174.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCL_8DeHCMmIQ94tmRjP2ibIR50bnEgPRE',
    appId: '1:637297876006:ios:a9e3c80faad7d9ad125ae7',
    messagingSenderId: '637297876006',
    projectId: 'chatapp-13174',
    storageBucket: 'chatapp-13174.firebasestorage.app',
    iosBundleId: 'com.example.whatsApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCL_8DeHCMmIQ94tmRjP2ibIR50bnEgPRE',
    appId: '1:637297876006:ios:a9e3c80faad7d9ad125ae7',
    messagingSenderId: '637297876006',
    projectId: 'chatapp-13174',
    storageBucket: 'chatapp-13174.firebasestorage.app',
    iosBundleId: 'com.example.whatsApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAqpLESfq7zSUqsopze5EoBMHH1zaOOi_U',
    appId: '1:637297876006:web:fbf1f39a10ad226d125ae7',
    messagingSenderId: '637297876006',
    projectId: 'chatapp-13174',
    authDomain: 'chatapp-13174.firebaseapp.com',
    storageBucket: 'chatapp-13174.firebasestorage.app',
    measurementId: 'G-XXJTX0N341',
  );
}
