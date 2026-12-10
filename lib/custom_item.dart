// CustomItem = the design of ONE cell in the news grid: an image with its title on top of it.

import 'package:flutter/material.dart';
import 'package:news_app/item_model.dart';

class CustomItem extends StatelessWidget {

// The data of this cell. Tip: make it `final` (StatelessWidget fields should not change).
ItemModel item;
// int index;

  CustomItem({required this.item});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    // Stack puts widgets ON TOP of each other: first child at the bottom, last child on top.
    // Here: the image first, then the title box over it.
    return Stack(
                    children: [
                      Container(
                        height: 200,

                        color: Colors.green,
                        child: Center(
                          // Image.asset loads an image from the project assets (declared in pubspec.yaml).
                          child: Image.asset(
                            item.imagePath,

                            width: 204,
                            height: 200,
                            // BoxFit.cover fills the whole box and crops the extra parts, without stretching the image.
                            fit: BoxFit.cover,
                            // fit: BoxFit.,
                          ),
                        ),
                      ),
                      // Positioned places a child at an exact spot inside a Stack (here: bottom-right corner).
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          // height: 200,
                          width: 100,
                          height: 30,
                          // Semi-transparent black, so the white title is readable over any image.
                          color: Colors.black.withOpacity(0.5),
                          child: Center(
                            child: Text(
                              item.title,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
  }
}
