import 'package:flutter/material.dart';

class AnimalDexPage extends StatelessWidget {
  const AnimalDexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimalDex')),
      body: const Center(
        child: Text('Discover animals in your area'),
      ),
    );
  }
}
