import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color primaryColor = const Color(0xFFFAFAFA);
  Color secondaryColor = const Color(0xFF00702D);
  Color tertiaryColor = const Color(0xFF2E9959);
  Color textPrimaryColor = const Color(0xFFFFFFFF);
  Color textSecondaryColor = const Color(0xFF111827);
  Color texttieraryColor = const Color(0x34343434);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [],
        ),
      ),
    );
  }
}
