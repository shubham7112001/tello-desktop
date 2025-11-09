import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final int id;
  final bool activeCard;
  final String name;
  final String email;
  final String username;
  final int currentTeamId;
  final String profilePhotoPath;
  final String profilePhotoUrl;

  const UserCard({super.key, 
    this.id = 0,
    this.activeCard = false,
    this.name = "Guest User",
    this.email = "guest@example.com",
    this.username = "guest123",
    this.currentTeamId = 0,
    this.profilePhotoPath = "default_path",
    this.profilePhotoUrl = "https://images.unsplash.com/photo-1631913290783-490324506193?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CircleAvatar(
            //   radius: 30,
            //   backgroundImage: NetworkImage(profilePhotoUrl),
            // ),
            Container(
              height: 250,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                image: DecorationImage(
                  image: NetworkImage(profilePhotoUrl),
                  fit: BoxFit.cover, // Specify how the image should be fitted inside the container
                ),
              ),
            ),

            const SizedBox(height: 10),
            const Text(
              "Shubham Tiwari",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "ssntpl@devlog.com",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            Text("ID: $id"),
          ],
        ),
      ),
    );
  }
}
