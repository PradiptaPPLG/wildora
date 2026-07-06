import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HunterProfilePage extends StatelessWidget {
  const HunterProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hunter Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            SizedBox(height: 16),
            Text(
              'Master Hunter',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('Level 10 Explorer'),
          ],
        ),
      ),
    );
  }
}
