import 'package:flutter/material.dart';
import 'dart:async';
import 'login_view.dart'; // Pastikan import ini ada

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        // DI SINI KUNCINYA: Harus arahkan ke LoginView()
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginView()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D3D3D),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.mosque_rounded, size: 100, color: Color(0xFFC19A6B)),
            const SizedBox(height: 24),
            const Text("Muslim App", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            const Text("Adab Before Knowledge", style: TextStyle(color: Color(0xFFC19A6B), fontStyle: FontStyle.italic)),
            const SizedBox(height: 50),
            const CircularProgressIndicator(color: Color(0xFFC19A6B)),
          ],
        ),
      ),
    );
  }
}