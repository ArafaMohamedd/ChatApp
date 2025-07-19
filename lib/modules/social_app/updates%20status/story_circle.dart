import 'package:flutter/material.dart';

class StoryCircle extends StatelessWidget {
  final String imageUrl;
  final double radius;

  const StoryCircle({Key? key, required this.imageUrl, required this.radius}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius,
      height: radius,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).cardColor,
      ),
      child: (imageUrl.isNotEmpty)
          ? CircleAvatar(
              radius: radius - 6,
              backgroundImage: NetworkImage(imageUrl),
            )
          : CircleAvatar(
              radius: radius - 6,
              child: Icon(Icons.person, size: radius - 10, color: Colors.grey),
            ),
    );
  }
} 