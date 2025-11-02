import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hồ sơ của tôi')),
      body: const Center(
        child: Text(
          'Thông tin người dùng sẽ hiển thị ở đây',
          style: TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
