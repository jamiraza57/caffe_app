import 'package:flutter/material.dart';
import '../models/user.dart';
import '../api/user_data.dart';

class UserDetailScreen extends StatelessWidget {
  final int userId;
  const UserDetailScreen({required this.userId, super.key});

  @override
  Widget build(BuildContext context) {
    final UserData api = UserData();
    return Scaffold(
      appBar: AppBar(title: Text("User Detail #$userId")),
      body: FutureBuilder<User>(
        future: api.fetchUserById(userId),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final user = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(user.image),
                  ),
                ),
                const SizedBox(height: 16),
                Text("Name: ${user.firstName} ${user.lastName}",
                    style: const TextStyle(fontSize: 18)),
                Text("Email: ${user.email}", style: const TextStyle(fontSize: 16)),
                Text("Phone: ${user.phone}", style: const TextStyle(fontSize: 16)),
                Text("Gender: ${user.gender}", style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text("Address: ${user.address.address}, ${user.address.city}, ${user.address.state}, ${user.address.postalCode}"),
                const SizedBox(height: 8),
                Text("Hair: ${user.hair.color}, ${user.hair.type}"),
                // you can show more fields if needed
              ],
            ),
          );
        },
      ),
    );
  }
}