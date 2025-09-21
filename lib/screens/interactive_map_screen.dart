import 'package:flutter/material.dart';

class InteractiveMapScreen extends StatelessWidget {
  const InteractiveMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Map'),
      ),
      body: const Center(
        child: Text('Interactive Map Screen'),
      ),
    );
  }
}
