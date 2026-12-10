// A function that returns the AppBar of the Contact App.
// (A function works here, but a custom widget is usually preferred for reusable UI.)


import 'dart:developer';

import 'package:flutter/material.dart';


 AppBar viewContactAppBar() {
    return AppBar(
      // The title in the middle of the AppBar (centerTitle: true).
      title: Text('Contact App'),
      centerTitle: true,
      // `leading` = the widget on the start side of the AppBar (usually a menu or back button).
      leading: IconButton(
        icon: Icon(Icons.menu),
        onPressed: () {
          // Handle menu button press
        },
      ),
      // `actions` = the buttons on the end side of the AppBar.
      actions: [
        IconButton(
          icon: Icon(Icons.search),
          onPressed: () {
            // Handle search button press
          },
        ),
        TextButton(
          child: Text('Add'),
          onPressed: () {
            // log() from dart:developer prints to the debug console (better than print for debugging).
            log('Add button pressed');
          },
        ),
      ],
    );
  }

 
