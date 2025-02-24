import 'package:flutter/material.dart';
import 'package:pisa/features/screen/filter_screen.dart';

void main() {
  runApp(const PISAapp());
}

class PISAapp extends StatelessWidget {
  const PISAapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: const Center(
          child: MaterialApp(
            home: SilterScreen(),
          ),
        ),
      ),
    );
  }
}
