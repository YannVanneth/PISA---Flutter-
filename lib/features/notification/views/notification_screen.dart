import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        surfaceTintColor: theme.scaffoldBackgroundColor,
        leading:
            Bounceable(onTap: () => Get.back(), child: Icon(Icons.arrow_back)),
        title: Text('Notification'),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            spacing: 5,
            children: [
              for (int i = 0; i < 30; i++) messageCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget messageCard(BuildContext context,
      {String title = "title",
      String description = "description",
      String date = "19-09-2022",
      String time = "10:49 PM"}) {
    final theme = Theme.of(context);

    return Card(
        color: theme.cardColor,
        child: Container(
          padding: EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_reaction_sharp,
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Text(
                            date,
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            " | ",
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            time,
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      Text(description),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.all(
                    Radius.circular(4),
                  ),
                ),
                child: Text(
                  "NEW",
                  style: TextStyle(color: Colors.white),
                ),
              )
            ],
          ),
        ));
  }
}
