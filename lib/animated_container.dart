// AnimatedContainer example (kept as comments for reference).
// AnimatedContainer animates automatically between old and new values (size, color, radius)
// whenever setState() changes them. It needs a StatefulWidget because isExpanded changes.

//  MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Center(
//           child: GestureDetector(
//             onTap: () {
//               setState(() {
//                 isExpanded = !isExpanded;
//               });
//             },
//             child: AnimatedContainer(
//               duration: const Duration(seconds: 1),
//               curve: Curves.easeInOut,
//               height: isExpanded ? 300 : 200,
//               width: isExpanded ? 300 : 200,
//               decoration: BoxDecoration(
//                 color: isExpanded ? Colors.blue : Colors.red,
//                 borderRadius: BorderRadius.circular(isExpanded ? 100 : 20),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
