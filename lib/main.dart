import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chat_app_v1/providers/navigation_provider.dart';
import 'screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("Firebase Initialized Successfully");
  await initFcm();

  FirebaseMessaging.onMessage.listen((message) {
    print(message.notification?.title);
    print(message.notification?.body);
  });

  //runApp(const MyApp());
   runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NavigationProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
Future<void> initFcm() async {
  final messaging = FirebaseMessaging.instance;

  NotificationSettings settings =
      await messaging.requestPermission();

 // print("Permission: ${settings.authorizationStatus}");
  String? token = await messaging.getToken();
  print("FCM TOKEN: $token");


  FirebaseMessaging.onMessage.listen((message) {
    print(
      'Foreground Message: ${message.notification?.title}'
    );

    print(
      'Body: ${message.notification?.body}'
    );
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),  
    );
  }
}



 
  

