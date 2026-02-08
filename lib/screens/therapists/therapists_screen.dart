
import 'package:flutter/material.dart';

class TherapistsScreen extends StatelessWidget {
  const TherapistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Therapists'),
      ),
      body: const Center(
        child: Text('Therapists Screen'),
      ),
    );
  }
}
