import 'package:designapp/screens/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://pptfyvojvpzoohvihslu.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBwdGZ5dm9qdnB6b29odmloc2x1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY2MDM5ODgsImV4cCI6MjA5MjE3OTk4OH0.YsxY2--1s2PelKPeDvN-rzAirsuBJmxf35CXvEJ-6ZM",
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Design App",
      home: Splashscreen(),
    );
  }
}
