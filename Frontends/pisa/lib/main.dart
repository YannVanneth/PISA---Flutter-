import 'package:flutter/material.dart';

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
          child: Text('Hello PISA!'),
        ),
      ),
    );
  }
}
