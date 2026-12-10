// ContentBody = the GridView part of the News App.
// It receives the list of items from outside (from MyApp) through the constructor,
// so the widget only DISPLAYS data and does not own it.

import 'package:flutter/material.dart';
import 'package:news_app/custom_item.dart';
import 'package:news_app/detailes_screen.dart';
import 'package:news_app/item_model.dart';

class ContentBody extends StatelessWidget {
  const new({super.key, required this.itemsData});

  // The data this grid will display (passed in from the parent).
  final List<ItemModel> itemsData;

  @override
  Widget build(BuildContext context) {
    // Expanded takes all the remaining space inside a Column.
    // A GridView inside a Column needs it, otherwise it has no limited height and throws an error.
    return Expanded(
      // GridView.builder builds the cells lazily: only the cells visible on screen are built.
      // Best choice when the list is long or comes from an API.
      child: GridView.builder(
        padding: EdgeInsets.zero,
        // How many cells to build. Without it the grid would try to build forever.
        itemCount: itemsData.length,
        // Called once for every cell. `index` = position of the cell (starts from 0).
        itemBuilder: (context, index) {
          // InkWell makes any widget clickable and shows the ripple effect on tap.
          return InkWell(
            onTap: () {
              // Navigator.push opens a new screen on top of the current one (like a stack of pages).
              // The back button pops it and returns to the grid.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      // We pass data to the next screen through its constructor.
                      DetailsScreen(title: itemsData[index].title),
                ),
              );
            },

            // The design of one cell lives in its own widget (CustomItem) -> cleaner and reusable.
            child: CustomItem(item: itemsData[index]),
          );
        },
        // gridDelegate controls the LAYOUT of the grid:
        // FixedCrossAxisCount = a fixed number of columns.
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          // width / height
          childAspectRatio: 1.02,
          // 2 columns.
          crossAxisCount: 2,

          // Space between rows (main axis = vertical for a normal grid).
          mainAxisSpacing: 2,
          // Space between columns.
          crossAxisSpacing: 2,
        ),
      ),
    );
  }
}
