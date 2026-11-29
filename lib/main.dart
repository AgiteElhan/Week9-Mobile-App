import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pertemuan_9/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:pertemuan_9/notification_service.dart';     
import 'package:pertemuan_9/screens/home_page.dart';  
import 'package:pertemuan_9/screens/login_page.dart';  

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(
     firebaseMessagingBackgroundHandler,
  );

  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Week9 agit',
      navigatorKey: navigatorKey,
      initialRoute: '/',
      routes: {
        '/' : (context)=> LoginPage(),
        '/home' :(context) => HomePage(),
      },
    );
  }
}
