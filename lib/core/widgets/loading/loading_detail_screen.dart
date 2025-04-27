import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image shimmer
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(height: 16),
              // Title shimmer
              Container(
                width: 150,
                height: 20,
                color: Colors.white,
              ),
              SizedBox(height: 8),
              // Rating shimmer
              Row(
                children: [
                  Icon(Icons.star, color: Colors.grey),
                  SizedBox(width: 8),
                  Container(width: 40, height: 15, color: Colors.white),
                ],
              ),
              SizedBox(height: 16),
              // Description shimmer
              Container(
                  width: double.infinity, height: 14, color: Colors.white),
              SizedBox(height: 8),
              Container(
                  width: double.infinity, height: 14, color: Colors.white),
              SizedBox(height: 8),
              Container(width: 200, height: 14, color: Colors.white),
              SizedBox(height: 16),
              // Rating emojis shimmer
              Row(
                children: List.generate(
                    5,
                    (index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: CircleAvatar(
                              radius: 16, backgroundColor: Colors.white),
                        )),
              ),
              Spacer(),
              // Comment Box shimmer
              Row(
                children: [
                  CircleAvatar(radius: 18, backgroundColor: Colors.white),
                  SizedBox(width: 10),
                  Expanded(
                    child: Container(height: 40, color: Colors.white),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(radius: 20, backgroundColor: Colors.white),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
