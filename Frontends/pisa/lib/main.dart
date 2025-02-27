import 'package:flutter/material.dart';
import 'package:pisa/screens/login_screen.dart';

void main() {
  runApp(const PISAapp());
}

class PISAapp extends StatelessWidget {
  const PISAapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
