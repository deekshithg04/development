import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import 'editprofile.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({super.key});

  Widget detailBox(String label, String? value) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value ?? "-", style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(section: 'personal'),
                ),
              ),
              child: const Text("Personal Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            detailBox("Name", user?.name),
            detailBox("USN / ID", user?.id),
            detailBox("Branch", user?.branch),
            detailBox("Mobile", user?.mobile),
            detailBox("Date of Birth", user?.dateOfBirth),
            detailBox("Gender", user?.gender),
            detailBox("Blood Group", user?.bloodGroup),
            detailBox("Aadhar No", user?.aadharNo),
            detailBox("ABC ID", user?.abcId),

            const SizedBox(height: 16),

            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(section: 'contact'),
                ),
              ),
              child: const Text("Contact Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            detailBox("Present Address", user?.presentAddress),
            detailBox("Permanent Address", user?.permanentAddress),

            const SizedBox(height: 16),

            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(section: 'parent'),
                ),
              ),
              child: const Text("Parent Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            const Text("Father", style: TextStyle(fontWeight: FontWeight.bold)),
            detailBox("Name", user?.fatherName),
            detailBox("Email", user?.fatherEmail),
            detailBox("Occupation", user?.fatherOccupation),
            detailBox("Mobile", user?.fatherMobile),
            const SizedBox(height: 8),
            const Text("Mother", style: TextStyle(fontWeight: FontWeight.bold)),
            detailBox("Name", user?.motherName),
            detailBox("Email", user?.motherEmail),
            detailBox("Occupation", user?.motherOccupation),
            detailBox("Mobile", user?.motherMobile),

            const SizedBox(height: 16),

            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(section: 'education'),
                ),
              ),
              child: const Text("Education Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            detailBox("10th School / Marks", user?.education10th),
            detailBox("PUC / 12th School / Marks", user?.educationPUC),
          ],
        ),
      ),
    );
  }
}