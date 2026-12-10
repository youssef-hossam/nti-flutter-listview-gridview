// CustomAppBar = a simple header with two colored category boxes.


import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      // Row places its children horizontally.
      child: Row(
        // Equal space between and around the children.
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Expanded makes each box take an equal share of the row width.
          Expanded(
            child: Container(
              height: 100,
              width: 100,
              color: Colors.red,
              child: Center(
                child: Text(
                  'الاقتصاد',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 100,
              width: 100,
              color: Colors.blue,
              child: Center(
                child: Text(
                  'الرياضة',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
