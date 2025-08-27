import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';  // <-- import your ThemeProvider

class SettingsScreen extends StatelessWidget {
  static const String routeName = '/settings';

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context); // access provider

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Reset Password option
          ListTile(
            title: const Text("Reset Password"),
            onTap: () {
              Navigator.pushNamed(context, '/reset-password');
            },
          ),
          const Divider(),

          // Theme toggle
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: themeProvider.isDarkMode, // bind to provider
            onChanged: (value) {
              themeProvider.toggleTheme(value); // toggle theme
            },
          ),
        ],
      ),
    );
  }
}