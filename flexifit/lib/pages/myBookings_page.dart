import 'package:flutter/material.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: SafeArea(
        minimum: const EdgeInsets.all(24),
        child: ListView(
          children: const [
            Text(
              'My bookings',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 8),
            Text(
              'Your gym bookings will appear here.',
              style: TextStyle(fontSize: 16, color: Color(0xFFB0B0B0)),
            ),
            SizedBox(height: 24),
            _BookingCard(
              gymName: 'FlexiFit Downtown',
              date: '31 Dec 2026',
              time: '7:00 AM - 9:00 AM',
              status: 'Confirmed',
            ),
            SizedBox(height: 12),
            _BookingCard(
              gymName: 'Powerhouse Gym',
              date: '4 Jan 2027',
              time: '6:00 PM - 8:00 PM',
              status: 'Confirmed',
            ),
            SizedBox(height: 12),
            _BookingCard(
              gymName: 'FitLife Center',
              date: '20 Dec 2026',
              time: '5:30 PM - 6:30 PM',
              status: 'Completed',
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final String gymName;
  final String date;
  final String time;
  final String status;

  const _BookingCard({
    required this.gymName,
    required this.date,
    required this.time,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF262626),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                gymName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                status,
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(date),
          const SizedBox(height: 4),
          Text(time, style: const TextStyle(color: Color(0xFFB0B0B0))),
        ],
      ),
    );
  }
}
