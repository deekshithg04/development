import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/dashboard_card.dart';
import '../../widgets/custom_drawer.dart';
import '../../providers/user_provider.dart';
import 'editprofile.dart';

class StudentDashboard extends StatefulWidget {
  static const routeName = '/student';
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _tab = 0;

  void _onCardTap(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature clicked')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      // Home Page
      Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            DashboardCard(
              icon: Icons.fact_check_outlined,
              title: 'Attendance',
              subtitle: 'View your daily & course-wise',
              onTap: () => _onCardTap('Attendance'),
            ),
            DashboardCard(
              icon: Icons.grade_outlined,
              title: 'Results',
              subtitle: 'Internals & finals',
              onTap: () => _onCardTap('Results'),
            ),
            DashboardCard(
              icon: Icons.schedule_outlined,
              title: 'Timetable',
              subtitle: 'Weekly schedule & changes',
              onTap: () => _onCardTap('Timetable'),
            ),
            DashboardCard(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Fees',
              subtitle: 'Pay dues & receipts',
              onTap: () => _onCardTap('Fees'),
            ),
            DashboardCard(
              icon: Icons.menu_book_outlined,
              title: 'Library',
              subtitle: 'Search & borrow',
              onTap: () => _onCardTap('Library'),
            ),
            DashboardCard(
              icon: Icons.assignment_turned_in_outlined,
              title: 'Requests',
              subtitle: 'Leaves & permissions',
              onTap: () => _onCardTap('Requests'),
            ),
          ],
        ),
      ),

      // Profile Page
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            profileOption(context, "Personal Details", "personal"),
            profileOption(context, "Contact Details", "contact"),
            profileOption(context, "Parent Details", "parent"),
            profileOption(context, "Education Details", "education"),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      drawer: const CustomDrawer(),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget profileOption(BuildContext context, String title, String section) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditProfileScreen(section: section),
            ),
          );
        },
      ),
    );
  }
}