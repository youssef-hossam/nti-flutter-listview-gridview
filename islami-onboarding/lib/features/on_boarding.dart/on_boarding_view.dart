// OnBoardingView: the first screen the user sees (3 intro pages).
// We use the introduction_screen package instead of building a PageView by hand:
// - pages: the list of PageViewModel (one per page)
// - dotsDecorator: the dots under the pages (the active dot is wider and amber)
// - globalHeader: the logo shown on top of every page
// - showBackButton / back, done / onDone: the navigation buttons
// Colors: background Color(0xff212121), accent Colors.amber.

import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:nti_islami/features/on_boarding.dart/page_view_model_widget.dart';
import 'package:nti_islami/features/on_boarding.dart/page_view_model_wrapper.dart';

class OnBoardingView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff212121),
      body: IntroductionScreen(
        nextSemantic: 'Next',
        next: const Icon(Icons.arrow_forward, color: Colors.amber, size: 20),
        dotsDecorator: DotsDecorator(
          activeColor: Colors.amber,
          color: Colors.grey,
          size: Size(10, 7),
          activeSize: Size(22, 7),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        showBackButton: true,
        back: TextButton(
          onPressed: () {},
          child: Text('back', style: TextStyle(color: Colors.amber)),
        ),
        globalHeader: SafeArea(
          child: Image.asset(
            'assets/images/header.png',
            width: 250,
            height: 180,
          ),
        ),
        globalBackgroundColor: Color(0xff212121),
        pages: [
          build_page_view_model(
            PageViewModelWrapper(
              title: "Welcome to Nti Islami",
              body: "This is the first page of the onboarding screen.",
              imagePath: 'assets/images/itro_one (1).png',
            ),
          ),
          build_page_view_model(
            PageViewModelWrapper(
              title: "Discover Islamic Knowledge",
              body: "Explore a wide range of Islamic resources and teachings.",
              imagePath: 'assets/images/itro_two.png',
            ),
          ),
          build_page_view_model(
            PageViewModelWrapper(
              title: "Join the Community",
              body: "Connect with fellow learners and scholars.",
              imagePath: 'assets/images/itro_three.png',
            ),
          ),
        ],
        showNextButton: false,
        done: const Text("Done"),
        onDone: () {
          // On button pressed
        },
      ),
    );
  }
}
