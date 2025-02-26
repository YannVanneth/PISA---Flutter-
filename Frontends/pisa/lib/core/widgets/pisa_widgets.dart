import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class PisaWidgets {
  PisaWidgets._();

  static Widget readMoreText({
    String description = "",
    Widget endTextWidget = const Text("End of Paragraph"),
    bool isExpanded = false,
    TextStyle? TextSpanStyle,
    GestureRecognizer? recognizer,
    Locale? locale,
    int? maxLines,
    TextOverflow? textOverflow,
    String seeMoreText = "See More",
    String seeLessText = "See Less",
    Function(void)? onTap,
  }) {
    return Text.rich(
      textAlign: TextAlign.start,
      overflow: textOverflow,
      maxLines: maxLines,
      softWrap: true,
      TextSpan(
        locale: locale,
        recognizer: recognizer,
        style: TextSpanStyle,
        text: description,
        spellOut: true,
        children: [
          WidgetSpan(
              child: SizedBox(
            width: 5,
          )),
          WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: description.length > 40
                  ? Bounceable(onTap: () => onTap, child: endTextWidget)
                  : Text(""))
        ],
      ),
    );
  }

  static Widget userComment({
    String imagesURL =
        "https://i.pinimg.com/736x/df/8d/44/df8d447e050cc7cd1835cc302637a6bb.jpg",
    double size = 50,
  }) {
    return Row(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedAvatarStack(
          width: size,
          height: size,
          avatars: [NetworkImage(imagesURL)],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Username",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text("comment"),
          ],
        ),
      ],
    );
  }
}
