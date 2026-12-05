import 'package:flutter/material.dart';

class VendorDashboard extends StatelessWidget {
  const VendorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Dashboard'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome, Vendor!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Event Hub - Kamoke'),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildCard('Total Bookings', '8', Icons.book_online)),
                const SizedBox(width: 10),
                Expanded(child: _buildCard('Earning', 'Rs 30,000', Icons.money)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildCard('Pending', '2', Icons.pending)),
                const SizedBox(width: 10),
                Expanded(child: _buildCard('Completed', '6', Icons.check_circle)),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Recent Bookings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildTile('Birthday Party', 'Kamoke - Restaurant', '30 Nov'),
            _buildTile('Small Event', 'Kamoke - Home', '2 Dec'),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: Colors.deepPurple, size: 30),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(title),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(String title, String sub, String date) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.event, color: Colors.deepPurple),
        title: Text(title),
        subtitle: Text(sub),
        trailing: Text(date),
      ),
    );
  }
}