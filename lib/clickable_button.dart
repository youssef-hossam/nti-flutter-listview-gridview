// ClickableButton = ONE cell of the XO board.
// We built it as a separate reusable widget, so the 9 cells are 9 short lines
// instead of repeating the whole button design 9 times.



import 'package:flutter/material.dart';

class ClickableButton extends StatelessWidget {
  // The text shown inside the cell: "X", "O" or empty.
  final String symbol;
  // A callback: the parent (XoGame) decides what happens on press.
  // The button itself does not know the game rules -> it only reports the click.
  final void Function()? onPressed;
  const ClickableButton({
    required this.symbol,

    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Expanded makes the 3 cells of a row share the width equally.
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Expanded(
          // SizedBox.expand makes the button fill all the space it gets.
          child: SizedBox.expand(
            child: ElevatedButton(
              child: Text(
                symbol,
                style: TextStyle(color: Colors.white, fontSize: 32),
              ),
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                // padding: EdgeInsets.all(16.0),

                backgroundColor: Colors.blue,
                // minimumSize: Size(100, 250),
                // fixedSize: Size( 100,  double.)

                // Rounded corners for the cell.
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
