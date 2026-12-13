// Entry point of the app.
// This project has two small apps we built in the session:
//   1) Contact App  -> ListView  (see contact_app.dart, custom_list_view.dart)
//   2) News App     -> GridView  (see content_body.dart, custom_item.dart)
// Plus a Login screen with Form validation (login_screen.dart),
// and (session 3) an XO game with StatefulWidget + named routes (xo_game.dart).
// To switch between them, change what runApp() starts, or change `home:` in my_app.dart.

import 'package:flutter/material.dart';
import 'package:news_app/contact_app.dart';
import 'package:news_app/custom_app_bar.dart';
import 'package:news_app/custom_item.dart';
import 'package:news_app/item_model.dart';
import 'package:news_app/my_app.dart';

void main() {
  // runApp() takes the root widget and draws it on the screen.
  // Try: runApp(ContactApp()); to open the ListView app instead.
  runApp(MyApp());
}

// st