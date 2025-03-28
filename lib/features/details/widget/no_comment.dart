import 'package:flutter/material.dart';

class NoComment extends StatelessWidget {
  const NoComment({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('No comment yet'),
        Text('Please be the first to comment.'),
      ],
    );
  }
}
