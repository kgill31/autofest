import 'package:flutter/material.dart';

import '../browse/browse_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    _checkLogin();
  }

  Future<void> _checkLogin() async {

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const BrowseScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(
      backgroundColor: Color(0xFF123047),
      body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.route_rounded, color: Color(0xFFEE6C37), size: 72),
        SizedBox(height: 14),
        Text('AUTONEST', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 2)),
        SizedBox(height: 8),
        Text('Your next ride starts here', style: TextStyle(color: Color(0xFFB9CAD3))),
      ])),
    );
  }
}
