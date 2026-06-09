import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'view/main_screen.dart'; 
import 'view/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Supabase dengan URL dan Key yang sudah benar
  await Supabase.initialize(
    url: 'https://uetctmficyqlayadukjw.supabase.co', 
    anonKey: 'sb_publishable_sZPtDQyaBORw4knwk73hmQ_U4NuVx0u',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Muslim App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D3D3D),
          primary: const Color(0xFF0D3D3D),
        ),
      ),
      home: const SplashView(), 
    );
  }
}