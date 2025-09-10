import 'package:flutter/material.dart';
import 'package:ludating/pages/HomePage.dart';
import 'package:ludating/pages/Login_Page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ludating/pages/signup_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://kdfrrnuxnrypeqlonnhd.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtkZnJybnV4bnJ5cGVxbG9ubmhkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc0MzA2NjYsImV4cCI6MjA3MzAwNjY2Nn0._HLprgeEq0SEjSS9pRqgZ5zLhOnntWagjDDRExahKIo',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.cyan),
      initialRoute: '/signup',
      routes: {
        '/signup': (context) => const SignupPage(),
        '/signin': (context) => const SigninPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
