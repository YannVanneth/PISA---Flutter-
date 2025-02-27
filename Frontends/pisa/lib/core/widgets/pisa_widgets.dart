import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';

class PisaWidgets {
  PisaWidgets._();

  static Widget readMoreText({
    String description = "",
    bool isExpanded = false,
    TextStyle? TextSpanStyle,
    GestureRecognizer? recognizer,
    Locale? locale,
    int? maxLines,
    TextOverflow? textOverflow,
    required void Function() onTap,
  }) {
    return Text.rich(
      textAlign: TextAlign.start,
      overflow: textOverflow,
      maxLines: null,
      softWrap: true,
      TextSpan(
        locale: locale,
        recognizer: recognizer,
        style: TextSpanStyle,
        spellOut: true,
        text: description,
        children: [
          WidgetSpan(
              child: SizedBox(
            width: 5,
          )),
          WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: description.length > 40
                  ? Bounceable(
                      onTap: onTap,
                      child: Text(
                        isExpanded ? "detail_seeless".tr : "detail_seemore".tr,
                      ))
                  : Text(""))
        ],
      ),
    );
  }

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
    return Row(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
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
