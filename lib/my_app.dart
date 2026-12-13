// MyApp = the root widget of the News App.
// It holds the app data (the list of news categories) and builds the MaterialApp.

import 'package:flutter/material.dart';
import 'package:news_app/content_body.dart';
import 'package:news_app/custom_app_bar.dart';
import 'package:news_app/item_model.dart';
import 'package:news_app/login_screen.dart';
import 'package:news_app/xo_game.dart';

class MyApp extends StatelessWidget {
  // The data shown in the GridView.
  // Each item is an ItemModel object (title + image path) instead of two separate lists,
  // so every title always stays together with its own image.
  // Images live in assets/images/ and are declared in pubspec.yaml under `assets:`.
  List<ItemModel> itemsData = [
    ItemModel(title: 'الاقتصاد', imagePath: 'assets/images/الاقتصاد.jpg'),
    ItemModel(title: 'الرياضة', imagePath: 'assets/images/الرياضة.jpg'),
    ItemModel(title: 'السياسة', imagePath: 'assets/images/السياسة.jpg'),
    ItemModel(title: 'التكنولوجيا', imagePath: 'assets/images/التكنولوجيا.jpg'),
    ItemModel(title: 'الصحة', imagePath: 'assets/images/الصحة.png'),
    ItemModel(title: 'الفن', imagePath: 'assets/images/الطهى.jpg'),
    ItemModel(title: 'السفر', imagePath: 'assets/images/المعرفة.jpg'),
    ItemModel(title: 'العلوم', imagePath: 'assets/images/السيارات.jpg'),
    ItemModel(title: 'الأعمال', imagePath: 'assets/images/حواء.jpg'),
  ];

  // related data to the widget
  // represents data as a model (class) => ItemModel{ title, imagePath }
  @override
  Widget build(BuildContext context) {
    // MaterialApp gives us Material Design, navigation (Navigator) and themes.
    return MaterialApp(
      // Named routes: a map of route name -> screen builder.
      // '/' is the first screen the app opens (it replaces `home:`).
      routes: {
        '/': (context) => LoginScreen(),

        // The XO game screen, opened with Navigator.pushNamed(context, '/xoGame').
        '/xoGame': (context) => XoGame(),
      },

      // Hides the red "DEBUG" banner in the corner.
      debugShowCheckedModeBanner: false,
      // `home` is the first screen the user sees.
      // The app starts with the Login screen. To see the GridView directly, you can build a
      // Scaffold here with Column(children: [CustomAppBar(), ContentBody(itemsData: itemsData)]).
      // home: LoginScreen(),
    );
  }
}
