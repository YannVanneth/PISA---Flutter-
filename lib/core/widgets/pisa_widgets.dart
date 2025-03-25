import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/main.dart';

import '../../widgets/main_button.dart';

class PisaWidgets {
  PisaWidgets._();

  static Widget userComment({
    String imagesURL =
        "https://i.pinimg.com/736x/df/8d/44/df8d447e050cc7cd1835cc302637a6bb.jpg",
    double size = 50,
    String createdAt = "1day",
    isVerify = false,
    isLiked = false,
    isUnliked = false,
    isLoved = false,
    isReply = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedAvatarStack(
                width: size,
                height: size,
                avatars: [NetworkImage(imagesURL)],
              ),
              if (!isVerify)
                Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                      child: Icon(
                        Icons.verified,
                        size: 18,
                        color: Colors.blue,
                      ),
                    ))
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 5,
                children: [
                  Text(
                    "Username",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    createdAt,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Text("comment"),
              Row(
                children: [
                  isLiked
                      ? Icon(Icons.favorite_border, color: Colors.red)
                      : Icon(Icons.favorite_border),
                  isReply ? Icon(Icons.reply) : Icon(Icons.reply_all),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  static pisaRating({bool isCollapsed = false}) {
    return Stack(
      children: [
        Icon(
          Icons.sentiment_very_dissatisfied,
          color: Colors.red,
        ),
        if (isCollapsed)
          AnimatedAlign(
            alignment:
                isCollapsed ? Alignment.centerLeft : Alignment.centerRight,
            duration: Duration(seconds: 1),
            curve: Curves.fastOutSlowIn,
            child: Icon(
              Icons.sentiment_dissatisfied,
              color: Colors.blue,
            ),
          ),
        // if (isCollapsed)
        //   Icon(
        //     Icons.sentiment_neutral,
        //     color: Colors.red,
        //   ),
        // if (isCollapsed)
        //   Icon(
        //     Icons.sentiment_satisfied,
        //     color: Colors.red,
        //   ),
        // if (isCollapsed)
        //   Icon(
        //     Icons.sentiment_very_satisfied,
        //     color: Colors.red,
        //   ),
      ],
    );
  }
}

class PageLostConnection extends StatelessWidget {
  const PageLostConnection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PISAappController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/gif/error404.gif'),
            Column(
              spacing: 10,
              children: [
                Text(
                  "Look like You're lost",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    textAlign: TextAlign.center,
                    "Internet Connection. Please check your internet connection and try again.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.4,
                  child: MainButton(
                    text: "Try Again",
                    onPressed: () => controller.onInit(),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
