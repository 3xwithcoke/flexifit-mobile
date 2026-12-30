import 'package:flutter/material.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a Gym')),
      body: SafeArea(
        minimum: const EdgeInsets.all(24),
        child: ListView(
          children: const [
            Text(
              'Choose a gym',
              style: TextStyle(
                fontFamily: 'OpenSans',
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Find and book a gym pass.',
              style: TextStyle(fontSize: 16, color: Color(0xFFB0B0B0)),
            ),
            SizedBox(height: 24),
            _GymBookingCard(
              name: 'FlexiFit Downtown',
              location: '1.2 km away',
              price: 'Rs 500 / day',
              icon: Icons.location_on_outlined,
            ),
            SizedBox(height: 12),
            _GymBookingCard(
              name: 'Powerhouse Gym',
              location: '2.8 km away',
              price: 'Rs 650 / day',
              icon: Icons.fitness_center_outlined,
            ),
            SizedBox(height: 12),
            _GymBookingCard(
              name: 'FitLife Center',
              location: '4.1 km away',
              price: 'Rs 450 / day',
              icon: Icons.sports_gymnastics_outlined,
            ),
          ],
        ),
      ),
    );
  }
}

class _GymBookingCard extends StatelessWidget {
  final String name;
  final String location;
  final String price;
  final IconData icon;

  const _GymBookingCard({
    required this.name,
    required this.location,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF262626),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  location,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFB0B0B0),
                  ),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              fontFamily: 'OpenSans',
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
