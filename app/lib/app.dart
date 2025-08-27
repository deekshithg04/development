import 'package:app/screens/auth/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'screens/admin/user_management.dart';
import 'providers/theme_provider.dart'; // <-- add this

import 'screens/auth/forgot_password_screen.dart';
import 'screens/login/login_screen.dart';
import 'screens/admin/dashboard.dart' as admin_ui;
import 'screens/faculty/dashboard.dart' as faculty_ui;
import 'screens/student/dashboard.dart' as student_ui;
import 'screens/common/profile_screen.dart';
import 'screens/common/notification.dart';
import 'screens/settings/setting_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    // define a base scheme
    final baseScheme = ColorScheme.fromSeed(seedColor: Colors.indigo);

    // light theme
    final lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: baseScheme,
      textTheme: GoogleFonts.poppinsTextTheme(),
      scaffoldBackgroundColor: baseScheme.surface,

      cardTheme: CardThemeData(
        elevation: 0,
        surfaceTintColor: baseScheme.surfaceTint,
        color: baseScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.zero,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: baseScheme.surfaceVariant.withOpacity(0.5),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        prefixIconColor: baseScheme.primary,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          backgroundColor: baseScheme.primary,
          foregroundColor: baseScheme.onPrimary,
        ),
      ),
    );

    // dark theme
    final darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        brightness: Brightness.dark,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData(brightness: Brightness.dark).textTheme,
      ),
    );

    return MaterialApp(
      title: 'Deekshith',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode, // <-- dynamic
      theme: lightTheme,
      darkTheme: darkTheme,
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        admin_ui.AdminDashboard.routeName: (_) => admin_ui.AdminDashboard(),
        faculty_ui.FacultyDashboard.routeName: (_) =>
            faculty_ui.FacultyDashboard(),
        student_ui.StudentDashboard.routeName: (_) =>
            student_ui.StudentDashboard(),
        ProfileScreen.routeName: (_) => ProfileScreen(),
        NotificationsScreen.routeName: (_) => NotificationsScreen(),
        ForgotPasswordScreen.routeName: (_) => ForgotPasswordScreen(),
        SettingsScreen.routeName: (_) => const SettingsScreen(),
        ResetPasswordScreen.routeName: (_) => const ResetPasswordScreen(),
        UserManagementPage.routeName: (_) => const UserManagementPage()
      },
    );
  }
}