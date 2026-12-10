// DetailsScreen = the screen that opens when you tap a cell in the grid.
// It receives the title of the selected item through its constructor.

import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final String title;
  const DetailsScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Because this screen was opened with Navigator.push, the AppBar shows a back arrow automatically.
      appBar: AppBar(title: Text('Details Screen')),
      body: Center(
        child: Text('Selected Item: $title', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
