import 'package:flutter/material.dart';

import 'onboarding_screen2_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        minimum: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            const Text(
              'Find a gym nearby',
              style: TextStyle(
                fontSize: 36,
                height: 1.05,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Discover gyms close to you and choose the one that fits.',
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
                    Icons.location_on_outlined,
                    size: 72,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OnboardingScreen2Page(),
                  ),
                );
              },
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
