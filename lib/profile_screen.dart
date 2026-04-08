import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'authentication_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService auth = AuthService();
    final user = auth.currentUser;

    final TextEditingController passwordController =
        TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Logged in as: ${user?.email ?? 'No user'}"),

            const SizedBox(height: 20),

            TextField(
              controller: passwordController,
              decoration:
                  const InputDecoration(labelText: "New Password"),
            ),

            ElevatedButton(
              onPressed: () async {
                await auth.changePassword(passwordController.text);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Password Updated")),
                );
              },
              child: const Text("Change Password"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await auth.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AuthenticationScreen()),
                );
              },
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}