import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),
      body: Column(
        children: [
          Text("Name :Rishan"),
          Text("Email :rishan123@gmail.com"),
          ListTile(title: Text("My Orders")),
          ListTile(title: Text("Wishlist")),
          ListTile(title: Text("Notifications")),
          ListTile(title: Text("Logout")),
        ],
      ),
    );
  }
}
