import 'package:flutter/material.dart';
import '../../widgets/dashboard_card.dart';
import '../../widgets/custom_drawer.dart';

class AdminDashboard extends StatelessWidget {
  static const routeName = '/admin';
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.people_alt_outlined, 'User Management'),
      (Icons.payments_outlined, 'Fee Management'),
      (Icons.event_note_outlined, 'Timetable'),
      (Icons.assignment_outlined, 'Exams & Results'),
      (Icons.local_library_outlined, 'Library'),
      (Icons.directions_bus_outlined, 'Transport'),
      (Icons.campaign_outlined, 'Notifications'),
      (Icons.analytics_outlined, 'Reports & Analytics'),
      (Icons.settings_outlined, 'Settings'),
    ];

    final isWide = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
      ),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: isWide ? 4 : 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            for (final (icon, title) in items)
              DashboardCard(
                icon: icon,
                title: title,
                subtitle: 'Manage $title',
               onTap: () {
                if (title == 'User Management') {
                    Navigator.pushNamed(context, '/user-management'); // <-- route for user management
                  } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$title tapped')),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}