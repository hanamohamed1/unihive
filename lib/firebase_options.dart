import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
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
    apiKey: 'AIzaSyDtSSzMZT99VxJ1I68JzpKwQLjHjYcbDp4',
    appId: '1:158657077305:android:47ae59adb571eadcc22de8',
    messagingSenderId: '158657077305',
    projectId: 'unihive-2c391',
    authDomain: 'unihive-2c391.firebaseapp.com',
    storageBucket: 'unihive-2c391.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDtSSzMZT99VxJ1I68JzpKwQLjHjYcbDp4',
    appId: '1:158657077305:android:47ae59adb571eadcc22de8',
    messagingSenderId: '158657077305',
    projectId: 'unihive-2c391',
    storageBucket: 'unihive-2c391.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDtSSzMZT99VxJ1I68JzpKwQLjHjYcbDp4',
    appId: '1:158657077305:android:47ae59adb571eadcc22de8',
    messagingSenderId: '158657077305',
    projectId: 'unihive-2c391',
    storageBucket: 'unihive-2c391.firebasestorage.app',
    iosBundleId: 'com.example.unihive',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDtSSzMZT99VxJ1I68JzpKwQLjHjYcbDp4',
    appId: '1:158657077305:android:47ae59adb571eadcc22de8',
    messagingSenderId: '158657077305',
    projectId: 'unihive-2c391',
    storageBucket: 'unihive-2c391.firebasestorage.app',
    iosBundleId: 'com.example.unihive',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDtSSzMZT99VxJ1I68JzpKwQLjHjYcbDp4',
    appId: '1:158657077305:android:47ae59adb571eadcc22de8',
    messagingSenderId: '158657077305',
    projectId: 'unihive-2c391',
    storageBucket: 'unihive-2c391.firebasestorage.app',
  );
}
