import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_todos/firebase_options.dart';
import 'package:shared_todos/views/choose_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shared Todos',
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      home: const ChooseLoginScreen(),
    );
  }
}
