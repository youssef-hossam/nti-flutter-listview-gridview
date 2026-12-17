// Entry point of the Islami app.
// runApp() starts the app, and MaterialApp opens the onboarding screen first (home: OnBoardingView()).

import 'package:flutter/material.dart';
import 'package:nti_islami/features/on_boarding.dart/on_boarding_view.dart';

void main() {
  runApp(NtiIslami());
}

class NtiIslami extends StatelessWidget {
  const NtiIslami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: OnBoardingView());
  }
}
