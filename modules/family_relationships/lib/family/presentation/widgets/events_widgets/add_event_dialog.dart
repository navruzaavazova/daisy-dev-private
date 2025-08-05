// import 'package:family_relationships/family_relationships.dart';
// import 'package:flutter/material.dart';

// Future<RecentInteractionModel?> showAddEventDialog(BuildContext context) async {
//   String name = '';
//   String title = '';
//   String date = '';
//   return showDialog<RecentInteractionModel?>(
//     context: context,
//     builder: (ctx) {
//       return AlertDialog(
//         backgroundColor: Colors.green.shade100,
//         title: Text("Add New Event"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//                 decoration: InputDecoration(labelText: "Names"),
//                 onChanged: (v) => name = v),
//             TextField(
//                 decoration: InputDecoration(labelText: "Event Title"),
//                 onChanged: (v) => title = v),
//             TextField(
//                 decoration: InputDecoration(labelText: "Date"),
//                 onChanged: (v) => date = v),
//           ],
//         ),
//         actions: [
//           TextButton(
//             child: Text("Cancel"),
//             onPressed: () => Navigator.pop(ctx),
//           ),
//           ElevatedButton(
//             child: Text("Add"),
//             onPressed: () => Navigator.pop(ctx, {
//               "names": name,
//               "title": title,
//               "date": date,
//               "avatars": [
//                 "https://randomuser.me/api/portraits/women/81.jpg"
//               ],
//             }),
//           ),
//         ],
//       );
//     },
//   );
// }