// LoginScreen = a login form with validation.
// Form + GlobalKey<FormState> lets us validate all the text fields with one call.

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/xo_game.dart';

class LoginScreen extends StatelessWidget {
  // A TextEditingController reads (and can change) the text inside a TextField.
  // Today we changed it into a "players" screen: one controller per player name.
  TextEditingController player1Controller = TextEditingController();
  TextEditingController player2Controller = TextEditingController();
  // The key that gives us access to the Form state (to call validate()).
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Screen')),
      body: Column(
        children: [
          // Spacer takes empty space. flex: 2 = twice the space of a Spacer with flex: 1.
          Spacer(flex: 2),
          Form(
            // Connect the Form to its key.
            key: formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  // TextFormField = a TextField that supports a validator inside a Form.
                  child: TextFormField(
                    // validator returns an error message (String) if the input is wrong, or null if it is OK.
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter payer 1 name';
                      }
                      return null;
                    },
                    controller: player1Controller,
                    decoration: InputDecoration(
                      labelText: 'player 1 name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter player 2 name';
                      }
                      return null;
                    },
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return 'Please enter your password';
                    //   } else if (value.length < 8) {
                    //     return 'Password must be at least 8 characters long';
                    //   } // has uppercase, lowercase, digit, special character'
                    //   else if (!RegExp(
                    //     // RegExp: at least one uppercase, one lowercase, one digit and one special character, 8+ chars.
                    //     r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
                    //   ).hasMatch(value)) {
                    //     return 'Password must contain at least one uppercase letter, one lowercase letter, one digit, and one special character';
                    //   }
                    //   // else if (!RegExp(r'[A-Z]').hasMatch(value)) {
                    //   //   return 'Password must contain at least one uppercase letter';
                    //   // }
                    //   // else if (!RegExp(r'[a-z]').hasMatch(value)) {
                    //   //   return 'Password must contain at least one lowercase letter';
                    //   // }
                    //   // else if (!RegExp(r'[0-9]').hasMatch(value)) {
                    //   //   return 'Password must contain at least one digit';
                    //   // }
                    //   // else if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
                    //   //   return 'Password must contain at least one special character';
                    //   // }
                    //   return null;
                    // },
                    controller: player2Controller,
                    decoration: InputDecoration(
                      labelText: 'player2 name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Spacer(flex: 1),
          ElevatedButton(
            onPressed: () {
              // Handle login logic here
              // log(
              //   ' Username: ${usernameController.text}, Password: ${passwordController.text}',
              // );

              // validate() runs the validator of every field and shows the errors.
              // It returns true only if all fields are valid.
              if (formKey.currentState!.validate()) {
                // pushNamed opens a screen by its route NAME (defined in MyApp `routes`).
                // `arguments` carries data to the next screen (here: the two player names).
                Navigator.pushNamed(
                  context,
                  '/xoGame',
                  arguments: {
                    'player1': player1Controller.text,
                    'player2': player2Controller.text,
                  },
                );
                // The old way (kept for comparison): push a MaterialPageRoute and pass data in the constructor.
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => XoGame(
                //       player1: player1Controller.text,
                //       player2: player2Controller.text,
                //     ),
                //   ),
                // );
                // log(
                //   'Username: ${usernameController.text}, Password: ${passwordController.text}',
                // );
              }
            },
            child: Text('Login'),
          ),
          Spacer(flex: 2),
        ],
      ),
    );
  }
}
