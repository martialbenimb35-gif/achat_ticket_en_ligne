import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/constants.dart';
import 'screens/auth/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://nbzqmkxlxpuzksxgnvau.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ienFta3hseHB1emtzeGdudmF1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY1MDkwNzgsImV4cCI6MjA4MjA4NTA3OH0.I25aap796WLry90DSwQJJytBfuhR6-6vmFaerRpdyaw',
  );

  runApp(const SafariApp());
}

class SafariApp extends StatelessWidget {
  const SafariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safari Bus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: SafariColors.primaryDark,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: const LoginScreen(),
    );
  }
}
