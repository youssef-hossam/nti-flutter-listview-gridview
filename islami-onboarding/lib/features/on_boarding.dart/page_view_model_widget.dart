// build_page_view_model(): turns our simple data object (PageViewModelWrapper)
// into the PageViewModel that introduction_screen needs.
// One function = one design for all pages: change it here and every page changes.
// PageDecoration: imageFlex / bodyFlex split the space between the image and the text.


import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:nti_islami/features/on_boarding.dart/page_view_model_wrapper.dart';

PageViewModel build_page_view_model(PageViewModelWrapper pageViewModelWrapper) {
  return PageViewModel(
    decoration: PageDecoration(imageFlex: 10, bodyFlex: 2, fullScreen: true),

    bodyWidget: Text(
      pageViewModelWrapper.body,
      style: TextStyle(color: Colors.amber, fontSize: 25),
    ),
    titleWidget: Text(
      pageViewModelWrapper.title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    // body: "This is the first page of the onboarding screen.",

    image: Padding(
      padding: const EdgeInsets.only(top: 266),
      child: Image.asset(
        pageViewModelWrapper.imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    ),
    useRowInLandscape: true,
  );
}
