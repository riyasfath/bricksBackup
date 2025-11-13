import 'package:flutter/material.dart';

void showComingSoonMessage(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("This feature is coming in the next update."),
      duration: Duration(seconds: 2),
    ),
  );
}
