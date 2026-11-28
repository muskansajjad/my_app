import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(const EventHubApp());

class EventHubApp extends StatelessWidget {
  const EventHubApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Event Hub Admin',
      theme: ThemeData(fontFamily: 'Poppins'),
      home: const AdminDashboard(),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A2FE0),
        title: const Text('Admin Dashboard', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Stack(children: [
            IconButton(onPressed: (){}, icon: const Icon(Icons.notifications, color: Colors.white)),
            Positioned(right: 8, top: 8, child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle), child: const Text('3', style: TextStyle(fontSize: 10, color: Colors.white))))
          ]),
          const Padding(padding: EdgeInsets.only(right: 12), child: Row(children: [CircleAvatar(child: Icon(Icons.person)), SizedBox(width: 4), Text('Admin', style: TextStyle(color: Colors.white))]))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Welcome Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFEDE4FF), Color(0xFFF5EFFF)]), borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Welcome Admin!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D1B5A))),
                  Text("Here's an overview of your Event Hub"),
                ]),
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFF6A2FE0), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_month, size: 40, color: Colors.white))
              ]),
            ),
            const SizedBox(height: 16),
            // Stats Grid
            GridView.count(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.6,
              children: const [
                StatCard(icon: Icons.people, color: Color(0xFFEDE4FF), label: 'Total Users', value: '1,250', growth: '12%'),
                StatCard(icon: Icons.calendar_today, color: Color(0xFFFFE4EC), label: 'Total Bookings', value: '850', growth: '18%'),
                StatCard(icon: Icons.celebration, color: Color(0xFFD6FFE4), label: 'Total Events', value: '120', growth: '10%'),
                StatCard(icon: Icons.location_on, color: Color(0xFFFFEAD1), label: 'Total Venues', value: '75', growth: '8%'),
              ],
            ),
            const SizedBox(height: 16),
            // Bookings Chart
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Row(children: [Icon(Icons.bar_chart, color: Color(0xFF4B1FA7)), SizedBox(width: 6), Text('Bookings Overview', style: TextStyle(fontWeight: FontWeight.bold))]), Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(20)), child: const Text('This Month'))]),
                const SizedBox(height: 20),
                SizedBox(height: 180, child: BookingsChart()),
              ]),
            ),
            const SizedBox(height: 16),
            // Recent Activity
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Row(children: [Icon(Icons.access_time, color: Color(0xFF4B1FA7)), SizedBox(width: 6), Text('Recent Activity', style: TextStyle(fontWeight: FontWeight.bold))]), ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B1FA7), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))), child: const Text('View All →', style: TextStyle(color: Colors.white)))]),
                const ActivityTile(icon: Icons.person_add, title: 'New User Registered', subtitle: 'Ayesha Khan joined Event Hub', time: '2 min ago'),
                const ActivityTile(icon: Icons.book, title: 'New Booking', subtitle: 'Birthday Party at Dream Hall', time: '5 min ago'),
                const ActivityTile(icon: Icons.star, title: 'New Event Added', subtitle: 'Wedding Celebration', time: '10 min ago'),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF4B1FA7),
      child: ListView(padding: EdgeInsets.zero, children: [
        DrawerHeader(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_month, size: 40, color: Color(0xFF4B1FA7))), const SizedBox(height: 8), const Text('Event Hub', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), const Text('Manage • Organize • Celebrate', style: TextStyle(color: Colors.white70, fontSize: 11))])),
        _drawerItem(Icons.dashboard, 'Dashboard', true),
        _drawerItem(Icons.people, 'Manage Users', false),
        _drawerItem(Icons.calendar_today, 'Manage Bookings', false),
        _drawerItem(Icons.celebration, 'Manage Events', false),
        _drawerItem(Icons.location_on, 'Manage Venues', false),
        _drawerItem(Icons.feedback, 'Feedback', false),
        _drawerItem(Icons.settings, 'Settings', false),
        const Divider(color: Colors.white24),
        _drawerItem(Icons.logout, 'Logout', false),
      ]),
    );
  }

  Widget _drawerItem(IconData icon, String title, bool active) {
    return Container(margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: active ? const Color(0xFF7B3CFF) : Colors.transparent, borderRadius: BorderRadius.circular(12)), child: ListTile(leading: Icon(icon, color: Colors.white), title: Text(title, style: const TextStyle(color: Colors.white))));
  }
}

class StatCard extends StatelessWidget {
  final IconData icon; final Color color; final String label; final String value; final String growth;
  const StatCard({super.key, required this.icon, required this.color, required this.label, required this.value, required this.growth});
  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Row(children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: const Color(0xFF4B1FA7))), const SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)), Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)), child: Text('↑ $growth', style: const TextStyle(fontSize: 10)))] )]));
  }
}

class BookingsChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LineChart(LineChartData(
      gridData: const FlGridData(show: true),
      titlesData: FlTitlesData(bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, meta) { const days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun']; if(v.toInt()>=0 && v.toInt()<7) return Text(days[v.toInt()], style: const TextStyle(fontSize: 11)); return const Text(''); })), leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)), topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)), rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false))),
      borderData: FlBorderData(show: false),
      lineBarsData: [LineChartBarData(spots: const [FlSpot(0,120), FlSpot(1,280), FlSpot(2,390), FlSpot(3,320), FlSpot(4,500), FlSpot(5,560), FlSpot(6,520)], isCurved: true, color: const Color(0xFF6A2FE0), barWidth: 3, dotData: const FlDotData(show: true), belowBarData: BarAreaData(show: true, color: const Color(0xFF6A2FE0).withOpacity(0.2)))],
    ));
  }
}

class ActivityTile extends StatelessWidget {
  final IconData icon; final String title; final String subtitle; final String time;
  const ActivityTile({super.key, required this.icon, required this.title, required this.subtitle, required this.time});
  @override
  Widget build(BuildContext context) {
    return ListTile(leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFF0E6FF), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: const Color(0xFF4B1FA7))), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)), trailing: Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey)));
  }
}