import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'welcome_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase configuration
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyCKDULNqQ3ZfS72g2bOtgKf-wYvAB0ofEs',
      appId: '1:13139841958:android:5a0d61ea2d1c86fe64b567',
      messagingSenderId: '13139841958',
      projectId: 'plant-ba115',
      storageBucket: 'plant-ba115.firebasestorage.app',
    ),
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}
