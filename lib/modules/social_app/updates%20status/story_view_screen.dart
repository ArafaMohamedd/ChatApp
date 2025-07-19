import 'package:flutter/material.dart';

class StoryViewScreen extends StatefulWidget {
  // ... (existing code)
}

class _StoryViewScreenState extends State<StoryViewScreen> {
  // ... (existing code)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        // ... (existing code)
      ),
    );
  }
} 