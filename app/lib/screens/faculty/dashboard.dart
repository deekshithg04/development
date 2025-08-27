import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/dashboard_card.dart';
import '../../widgets/custom_drawer.dart';

class FacultyDashboard extends StatelessWidget {
  static const routeName = '/faculty';
  const FacultyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final scheme = Theme.of(context).colorScheme;
    final isWide = MediaQuery.of(context).size.width > 900;

    final items = [
      DashboardCard(
        icon: Icons.checklist,
        title: 'Attendance',
        subtitle: 'Update student attendance',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.grade,
        title: 'Marks',
        subtitle: 'Upload/update marks',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.schedule,
        title: 'Timetable',
        subtitle: 'View your schedule',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.campaign,
        title: 'Notifications',
        subtitle: 'Send circulars/updates',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.lock,
        title: 'Access',
        subtitle: 'View students in your dept',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.feedback,
        title: 'Feedback',
        subtitle: 'View student feedback',
        onTap: () {},
      ),
      DashboardCard(
        icon: Icons.assignment_turned_in,
        title: 'Permission',
        subtitle: 'Request leaves',
        onTap: () {},
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Faculty Dashboard'),
      ),
      drawer: const CustomDrawer(), // Admin-style menu drawer
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: isWide ? 4 : 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: items,
        ),
      ),
    );
  }
}