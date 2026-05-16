// File generated based on your Firebase project configuration.
// Do not expose your API keys publicly.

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
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCYRtiQypZ1YJV0mRSKee3vVK78xxamw4E',
    appId: '1:510839317739:web:cee0993c348e7fc89e4aae',
    messagingSenderId: '510839317739',
    projectId: 'mazenfirebase-7c858',
    authDomain: 'mazenfirebase-7c858.firebaseapp.com',
    databaseURL: 'https://mazenfirebase-7c858-default-rtdb.firebaseio.com',
    storageBucket: 'mazenfirebase-7c858.firebasestorage.app',
    measurementId: 'G-2E7V625M4T',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDqjj3mZC1m-WGrAmM-IMRwr9rtWLPnp2o',
    appId: '1:510839317739:android:ecb4863a094925129e4aae',
    messagingSenderId: '510839317739',
    projectId: 'mazenfirebase-7c858',
    databaseURL: 'https://mazenfirebase-7c858-default-rtdb.firebaseio.com',
    storageBucket: 'mazenfirebase-7c858.firebasestorage.app',
  );

  // Fill these in if you add Android/iOS apps to Firebase later

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBb-Kg0eCj9iZL7GTVLnJPCEUU9qMPxiFg',
    appId: '1:510839317739:ios:abf9fa05b8a6dea79e4aae',
    messagingSenderId: '510839317739',
    projectId: 'mazenfirebase-7c858',
    databaseURL: 'https://mazenfirebase-7c858-default-rtdb.firebaseio.com',
    storageBucket: 'mazenfirebase-7c858.firebasestorage.app',
    iosClientId: '510839317739-n15i0odplrejtd43mbto57qe1thd0aqo.apps.googleusercontent.com',
    iosBundleId: 'com.example.flutterApplication1',
  );

}