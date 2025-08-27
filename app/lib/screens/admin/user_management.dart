import 'package:flutter/material.dart';
import '../../widgets/custom_calendar.dart';
class UserManagementPage extends StatefulWidget {
  static const String routeName = '/user-management';
  const UserManagementPage({super.key});

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AddUserPage(),
    const ManageUserPage(),
    const DeleteUserPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? "Add User"
              : _selectedIndex == 1
                  ? "Manage Users"
                  : "Delete Users",
        ),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_add), label: "Add"),
          BottomNavigationBarItem(icon: Icon(Icons.manage_accounts), label: "Manage"),
          BottomNavigationBarItem(icon: Icon(Icons.delete), label: "Delete"),
        ],
      ),
    );
  }
}

// ----------------- ADD USER PAGE -----------------
class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _fatherController = TextEditingController();
  final TextEditingController _motherController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _selectedRole;
  String? _selectedCategory;
  String? _selectedGender;
  String? _selectedCaste;
  String? _selectedJoinType;

  bool _submitted = false;
  DateTime? _selectedDOB; // in _AddUserPageState
  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> castes = ["General", "OBC", "SC", "ST"];
  final List<String> roles = ["Student", "Teacher", "Admin"];
  final List<String> categories = ["1A", "1B", "2A", "2B", "3A", "3B"];
  final List<String> joinTypes = ["Management", "CET", "DCET", "COMEDK"];

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _dobController.dispose();
    _fatherController.dispose();
    _motherController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        autovalidateMode: _submitted
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: ListView(
          children: [
            // Full Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Full Name *"),
              validator: (value) => value!.isEmpty ? "Enter name" : null,
            ),
            const SizedBox(height: 16),

            // Username
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: "Username *"),
              validator: (value) => value!.isEmpty ? "Enter username" : null,
            ),
            const SizedBox(height: 16),

            // Mobile
            TextFormField(
              controller: _mobileController,
              decoration: const InputDecoration(labelText: "Mobile Number *"),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) return "Enter mobile number";
                if (value.length != 10) return "Enter valid 10-digit mobile number";
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Role
            DropdownButtonFormField<String>(
              value: _selectedRole,
              decoration: const InputDecoration(labelText: "Role *"),
              items: roles
                  .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedRole = value);
              },
              validator: (value) => value == null || value.isEmpty ? "Select Role" : null,
            ),
            const SizedBox(height: 16),

            // ----------------- STUDENT FIELDS -----------------
            if (_selectedRole == "Student") ...[
              // DOB
            TextFormField(
                controller: _dobController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Date of Birth *",
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: () async {
                  DateTime initialDate = _selectedDOB ?? DateTime.now();

                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: SizedBox(
                          width: 350,
                          height: 400,
                          child: CustomCalendarPicker(
                            initialDate: initialDate,
                            onDateSelected: (date) {
                              setState(() {
                                _selectedDOB = date; // remember selected date
                                _dobController.text =
                                    "${date.day.toString().padLeft(2,'0')}-${date.month.toString().padLeft(2,'0')}-${date.year}";
                              });
                              Navigator.of(context).pop(); // close dialog
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
                validator: (value) => value!.isEmpty ? "Enter DOB" : null,
              ),

              const SizedBox(height: 16),

              // Father
              TextFormField(
                controller: _fatherController,
                decoration: const InputDecoration(labelText: "Father's Name *"),
                validator: (value) => value!.isEmpty ? "Enter Father's Name" : null,
              ),
              const SizedBox(height: 16),

              // Mother
              TextFormField(
                controller: _motherController,
                decoration: const InputDecoration(labelText: "Mother's Name *"),
                validator: (value) => value!.isEmpty ? "Enter Mother's Name" : null,
              ),
              const SizedBox(height: 16),

              // Gender
              DropdownButtonFormField<String>(
                value: _selectedGender,
                decoration: const InputDecoration(labelText: "Gender *"),
                items: genders
                    .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedGender = value),
                validator: (value) => value == null ? "Select Gender" : null,
              ),
              const SizedBox(height: 16),

              // Caste
              DropdownButtonFormField<String>(
                value: _selectedCaste,
                decoration: const InputDecoration(labelText: "Caste *"),
                items: castes
                    .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedCaste = value),
                validator: (value) => value == null ? "Select Caste" : null,
              ),
              const SizedBox(height: 16),

              // Category
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                hint: const Text("Select Category"),
                items: categories
                    .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedCategory = value),
                validator: (value) => value == null ? "Select Category" : null,
              ),
              const SizedBox(height: 16),

              // Join Type
              DropdownButtonFormField<String>(
                value: _selectedJoinType,
                decoration: const InputDecoration(labelText: "Joining Type *"),
                items: joinTypes
                    .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedJoinType = value),
                validator: (value) => value == null ? "Select Joining Type" : null,
              ),
              const SizedBox(height: 16),
            ],

            // ----------------- TEACHER FIELDS -----------------
            if (_selectedRole == "Teacher") ...[
              TextFormField(
                controller: _fatherController,
                decoration: const InputDecoration(labelText: "Qualification *"),
                validator: (value) => value!.isEmpty ? "Enter Qualification" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _motherController,
                decoration: const InputDecoration(labelText: "Department *"),
                validator: (value) => value!.isEmpty ? "Enter Department" : null,
              ),
              const SizedBox(height: 16),
            ],

            // ----------------- ADMIN FIELDS -----------------
            if (_selectedRole == "Admin") ...[
              TextFormField(
                controller: _fatherController,
                decoration: const InputDecoration(labelText: "Admin Code *"),
                validator: (value) => value!.isEmpty ? "Enter Admin Code" : null,
              ),
              const SizedBox(height: 16),
            ],

            // Password
            TextFormField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: "Password *"),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) return "Enter password";
                if (value.length < 6) return "Password must be at least 6 characters";
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Confirm Password
            TextFormField(
              controller: _confirmPasswordController,
              decoration: const InputDecoration(labelText: "Confirm Password *"),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) return "Confirm your password";
                if (value != _passwordController.text) return "Passwords do not match";
                return null;
              },
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  _submitted = true;
                });

                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("User Added Successfully!")),
                  );
                  _submitted = false;
                  _formKey.currentState!.reset();
                }
              },
              child: const Text("Add User"),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------- MANAGE USER PAGE -----------------
class ManageUserPage extends StatelessWidget {
  const ManageUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Manage Users (Edit/Update)"),
    );
  }
}

// ----------------- DELETE USER PAGE -----------------
class DeleteUserPage extends StatelessWidget {
  const DeleteUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Delete Users"),
    );
  }
}