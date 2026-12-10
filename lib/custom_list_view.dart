// CustomListView = the list of contacts, built with ListView.builder.


import 'dart:developer';

import 'package:flutter/material.dart';

class CustomListView extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // ListView.builder builds the rows lazily: only the rows visible on screen are built.
    // No itemCount here -> the list is INFINITE (keep scrolling and it keeps building).
    // With real data add: itemCount: contacts.length,
    return ListView.builder(
      // Called for every row. `index` = the row number (0, 1, 2, ...).
      itemBuilder: (context, index) {
        // ListTile = a ready-made row design: leading, title, subtitle, trailing.
        return ListTile(
          // leading = start of the row (the avatar).
          leading: CircleAvatar(child: Icon(Icons.person)),
          // title = main text; we use the index to make every row different.
          title: Text('Contact $index'),
          // subtitle = smaller text under the title.
          subtitle: Text('Phone: 123-456-7890'),
          // trailing = end of the row (the call button).
          trailing: IconButton(
            icon: Icon(Icons.call),
            onPressed: () {
              log('Call button pressed for Contact $index');
            },
          ),
        );
      },
    );
  }
}
