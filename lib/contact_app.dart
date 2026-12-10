// Contact App = the ListView example.
// ContactApp builds the MaterialApp, and ContactHomeView builds the screen.
// To run it: in main.dart use runApp(ContactApp());


import 'package:flutter/material.dart';
import 'package:news_app/contact_app_bar.dart';
import 'package:news_app/custom_list_view.dart';

class ContactApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // The first screen of this app is ContactHomeView.
    return MaterialApp(home: ContactHomeView());
  }
}

class ContactHomeView extends StatelessWidget {

  
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold = the basic page structure: appBar on top, body under it.
    return Scaffold(
      // The AppBar is built by a separate function in contact_app_bar.dart to keep this file short.
      appBar: viewContactAppBar(),

      // The list of contacts (ListView) lives in its own widget.
      body: CustomListView(),
    );
  }
}
