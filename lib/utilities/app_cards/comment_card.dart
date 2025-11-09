// import 'package:flutter/material.dart';

// class CommentCard extends StatelessWidget {
//   final String comment;
//   final DateTime createdAt;

//   CommentCard({required this.comment, required this.createdAt});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // height: ,
//       constraints: const BoxConstraints(
//         // minHeight: 70,
//         maxHeight: 300
//       ),
//       width: double.infinity,
//       child: Card(
//         color: Colors.white,
//         elevation: 5,
//         margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//         child: Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 comment,
//                 style: TextStyle(fontSize: 16),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 'Created at: ${createdAt.toString()}',
//                 style: TextStyle(fontSize: 12, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Example usage:
// void main() {
//   runApp(MaterialApp(
//     home: Scaffold(
//       appBar: AppBar(
//         title: Text('Comment Card Example'),
//       ),
//       body: Center(
//         child: CommentCard(
//           comment: 'This is a sample comment!',
//           createdAt: DateTime.now(),
//         ),
//       ),
//     ),
//   ));
// }
import 'package:flutter/material.dart';

class CommentCard extends StatelessWidget {
  final String comment;
  final DateTime createdAt;

  const CommentCard({super.key, required this.comment, required this.createdAt});

  @override
  Widget build(BuildContext context) {
    // String coment = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque varius diam sed vehicula pharetra. Fusce imperdiet risus et blandit malesuada. Integer suscipit elit ut tempor tempus. Nunc at ex dictum, congue lorem venenatis, feugiat ex. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus id consequat lacus. Pellentesque ut scelerisque felis. Mauris leo lacus, ultricies eget viverra non, placerat ut nisl. Nam euismod ac magna et pulvinar. Integer a fringilla enim. Donec euismod bibendum volutpat. Nunc viverra, nisi a iaculis tincidunt, lorem sapien eleifend odio, nec tristique nibh diam ut eros. Nulla ullamcorper quis risus vitae pretium. In hac habitasse platea dictumst. Nunc auctor auctor lectus at placerat.";
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: Colors.white,
        elevation: 5,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Created at: ${createdAt.toString()}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
