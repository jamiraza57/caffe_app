import 'package:ecommerceapp/screens/user_detail_screen.dart';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../api/user_data.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});
  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final UserData _userData = UserData();
  late Future<List<User>> futureUsers;

  @override
  void initState() {
    super.initState();
    futureUsers = _userData.fetchUserData(limit: 20,skip: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      body: FutureBuilder<List<User>>(
        future: futureUsers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No users found"));
          } else {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (ctx, index) {
                final u = users[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(u.image),
                  ),
                  title: Text("${u.firstName} ${u.lastName}"),
                  subtitle: Text(u.email),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => UserDetailScreen(userId: u.id),
                    ));
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
