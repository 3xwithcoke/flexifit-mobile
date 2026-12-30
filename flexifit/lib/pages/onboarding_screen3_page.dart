import 'package:flutter/material.dart';

import 'login_page.dart';

class OnboardingScreen3Page extends StatelessWidget {
  const OnboardingScreen3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Start training')),
      body: SafeArea(
        minimum: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            const Text(
              'Hit the gym',
              style: TextStyle(
                fontSize: 36,
                height: 1.05,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Show up, work out, and keep moving at your own pace.',
              style: TextStyle(fontSize: 16, color: Color(0xFFB0B0B0)),
            ),
            const SizedBox(height: 40),
            const Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Color(0xFF262626),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: EdgeInsets.all(28),
                  child: Icon(
                    Icons.fitness_center_rounded,
                    size: 72,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}
