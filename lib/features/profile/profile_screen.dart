import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TechStore'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue[100],
              child: const Icon(Icons.person, size: 60, color: Colors.blue),
            ),
            const SizedBox(height: 12),
            Text(
              user?.displayName ?? 'Eyob Ketemaw',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              user?.email ?? 'user@email.com',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Info Cards
            _buildInfoRow(
              'Email Address',
              user?.email ?? 'Email Address.com',
              'Edit',
            ),
            _buildInfoRow('Phone Number', 'Phone Number', 'Edit'),
            ListTile(
              title: const Text('Change Password'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {},
            ),
            const Divider(),

            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Order History',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const ListTile(
              title: Text('Recent Order 1'),
              subtitle: Text('Dec 25, 2024'),
              trailing: Text('Shipped', style: TextStyle(color: Colors.green)),
            ),
            const ListTile(
              title: Text('Recent Order 2'),
              subtitle: Text('Dec 28, 2024'),
              trailing: Text(
                'Delivered',
                style: TextStyle(color: Colors.green),
              ),
            ),
            const Divider(),

            ListTile(
              title: const Text('Payment Methods'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Shipping Addresses'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {},
            ),

            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _logout(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Sign Out'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value, String action) {
    return ListTile(
      title: Text(title),
      subtitle: Text(value),
      trailing: Text(action, style: const TextStyle(color: Colors.blue)),
      onTap: () {},
    );
  }
}
