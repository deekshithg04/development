import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../models/user_model.dart';
import '../../services/auth_service.dart';
import '../student/dashboard.dart';
import '../faculty/dashboard.dart';
import '../admin/dashboard.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  UserRole _selectedRole = UserRole.student; // Default role

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }
Future<void> _signIn() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _loading = true);

  final user = await AuthService.signIn(
    emailOrUsername: _emailCtrl.text.trim(),
    password: _passCtrl.text,
  );

  if (user == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invalid email/username or password')),
    );
    setState(() => _loading = false);
    return;
  }

  // Set user in provider
  final userProvider = Provider.of<UserProvider>(context, listen: false);
  userProvider.setUser(user);

  setState(() => _loading = false);

  if (!mounted) return;

  // Navigate based on role from the backend (user.role)
  switch (user.role) {
    case UserRole.student:
      Navigator.pushReplacementNamed(context, StudentDashboard.routeName);
      break;
    case UserRole.faculty:
      Navigator.pushReplacementNamed(context, FacultyDashboard.routeName);
      break;
    case UserRole.admin:
      Navigator.pushReplacementNamed(context, AdminDashboard.routeName);
      break;
  }
}
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          // decorative gradient background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [scheme.primaryContainer, scheme.surface],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 36,
                            backgroundColor: scheme.primary,
                            child: Icon(Icons.school, color: scheme.onPrimary, size: 36),
                          ).animate().scale(duration: 350.ms, curve: Curves.easeOutBack),
                          const SizedBox(height: 12),
                          Text(
                            'VKIT',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              labelText: 'Email / Username',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Please enter your username' : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _passCtrl,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                onPressed: () => setState(() => _obscure = !_obscure),
                                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                              ),
                            ),
                            validator: (v) =>
                                (v == null || v.length < 4) ? 'Password is too short' : null,
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/forgot-password');
                              },
                            child: const Text(
                             'Forgot Password?',
                               style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          

                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _loading ? null : _signIn,
                              child: _loading
                                  ? const SizedBox(
                                      height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                                  : const Text('Sign in'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'By continuing you agree to college policies.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}