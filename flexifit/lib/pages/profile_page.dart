import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        minimum: const EdgeInsets.all(24),
        child: ListView(
          children: const [
            CircleAvatar(
              radius: 36,
              backgroundColor: Color(0xFF262626),
              child: Icon(Icons.person_outline, size: 40),
            ),
            SizedBox(height: 16),
            Text(
              'Suraj Maharjan',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 4),
            Text(
              'alex.morgan@example.com',
              style: TextStyle(color: Color(0xFFB0B0B0)),
            ),
            SizedBox(height: 24),
            _ProfileDetail(
              icon: Icons.fitness_center,
              label: '12 workouts completed',
            ),
            SizedBox(height: 12),
            _ProfileDetail(
              icon: Icons.calendar_month,
              label: '3 upcoming bookings',
            ),
            SizedBox(height: 12),
            _ProfileDetail(
              icon: Icons.card_membership,
              label: 'Monthly member',
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ProfileDetail({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF262626),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [Icon(icon), const SizedBox(width: 12), Text(label)],
      ),
    );
  }
}
