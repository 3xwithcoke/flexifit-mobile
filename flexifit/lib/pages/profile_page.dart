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
              'suraj.maharjan@example.com',
              style: TextStyle(color: Color(0xFFB0B0B0)),
            ),
            SizedBox(height: 28),
            Text(
              'Booking History',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 12),
            _BookingHistoryItem(
              gymName: 'FlexiFit Downtown',
              date: '31 Dec 2026',
              status: 'Upcoming',
              icon: Icons.location_on_outlined,
            ),
            SizedBox(height: 12),
            _BookingHistoryItem(
              gymName: 'Powerhouse Gym',
              date: '20 Dec 2026',
              status: 'Completed',
              icon: Icons.fitness_center_outlined,
            ),
            SizedBox(height: 12),
            _BookingHistoryItem(
              gymName: 'FitLife Center',
              date: '8 Dec 2026',
              status: 'Completed',
              icon: Icons.sports_gymnastics_outlined,
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingHistoryItem extends StatelessWidget {
  final String gymName;
  final String date;
  final String status;
  final IconData icon;

  const _BookingHistoryItem({
    required this.gymName,
    required this.date,
    required this.status,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF262626),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gymName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFFB0B0B0),
                  ),
                ),
              ],
            ),
          ),
          Text(
            status,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
