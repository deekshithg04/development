import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user_model.dart';
import '../../providers/user_provider.dart';

class EditProfileScreen extends StatefulWidget {
  final String section; // 'personal', 'contact', 'parent', 'education'
  const EditProfileScreen({super.key, required this.section});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final Map<String, TextEditingController> controllers = {};
  File? _profileImage;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<UserProvider>(context, listen: false).user;

    if (user != null) {
      switch (widget.section) {
        case 'personal':
          controllers['name'] = TextEditingController(text: user.name);
          controllers['dob'] = TextEditingController(text: user.dateOfBirth);
          controllers['mobile'] = TextEditingController(text: user.mobile);
          controllers['gender'] = TextEditingController(text: user.gender);
          controllers['bloodGroup'] = TextEditingController(text: user.bloodGroup);
          controllers['aadharNo'] = TextEditingController(text: user.aadharNo);
          controllers['abcId'] = TextEditingController(text: user.abcId);
          controllers['branch'] = TextEditingController(text: user.branch);
          break;
        case 'contact':
          controllers['presentAddress'] = TextEditingController(text: user.presentAddress);
          controllers['permanentAddress'] = TextEditingController(text: user.permanentAddress);
          break;
        case 'parent':
          controllers['fatherName'] = TextEditingController(text: user.fatherName);
          controllers['fatherEmail'] = TextEditingController(text: user.fatherEmail);
          controllers['fatherOccupation'] = TextEditingController(text: user.fatherOccupation);
          controllers['fatherMobile'] = TextEditingController(text: user.fatherMobile);
          controllers['motherName'] = TextEditingController(text: user.motherName);
          controllers['motherEmail'] = TextEditingController(text: user.motherEmail);
          controllers['motherOccupation'] = TextEditingController(text: user.motherOccupation);
          controllers['motherMobile'] = TextEditingController(text: user.motherMobile);
          break;
        case 'education':
          controllers['education10th'] = TextEditingController(text: user.education10th);
          controllers['educationPUC'] = TextEditingController(text: user.educationPUC);
          break;
      }
    }
  }

  @override
  void dispose() {
    for (var c in controllers.values) c.dispose();
    super.dispose();
  }

  Widget buildTextField(String label, String key) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controllers[key],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void saveChanges() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final oldUser = userProvider.user!;
    
    final updatedUser = UserModel(
      id: oldUser.id,
      name: controllers['name']?.text ?? oldUser.name,
      email: oldUser.email,
      role: oldUser.role,
      mobile: controllers['mobile']?.text ?? oldUser.mobile,
      firstName: oldUser.firstName,
      lastName: oldUser.lastName,
      dateOfBirth: controllers['dob']?.text ?? oldUser.dateOfBirth,
      gender: controllers['gender']?.text ?? oldUser.gender,
      bloodGroup: controllers['bloodGroup']?.text ?? oldUser.bloodGroup,
      aadharNo: controllers['aadharNo']?.text ?? oldUser.aadharNo,
      abcId: controllers['abcId']?.text ?? oldUser.abcId,
      presentAddress: controllers['presentAddress']?.text ?? oldUser.presentAddress,
      permanentAddress: controllers['permanentAddress']?.text ?? oldUser.permanentAddress,
      fatherName: controllers['fatherName']?.text ?? oldUser.fatherName,
      fatherEmail: controllers['fatherEmail']?.text ?? oldUser.fatherEmail,
      fatherOccupation: controllers['fatherOccupation']?.text ?? oldUser.fatherOccupation,
      fatherMobile: controllers['fatherMobile']?.text ?? oldUser.fatherMobile,
      motherName: controllers['motherName']?.text ?? oldUser.motherName,
      motherEmail: controllers['motherEmail']?.text ?? oldUser.motherEmail,
      motherOccupation: controllers['motherOccupation']?.text ?? oldUser.motherOccupation,
      motherMobile: controllers['motherMobile']?.text ?? oldUser.motherMobile,
      branch: controllers['branch']?.text ?? oldUser.branch,
      year: oldUser.year,
      section: oldUser.section,
      education10th: controllers['education10th']?.text ?? oldUser.education10th,
      educationPUC: controllers['educationPUC']?.text ?? oldUser.educationPUC,
    );

    userProvider.updateUser(updatedUser);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final section = widget.section;
    List<Widget> fields = [];

    if (section == 'personal') {
      fields.add(
        Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!)
                    : const AssetImage('assets/default_avatar.png') as ImageProvider,
              ),
            ),
            const SizedBox(height: 12),
            const Text("Tap to change photo"),
          ],
        ),
      );
    }

    switch (section) {
      case 'personal':
        fields.addAll([
          buildTextField("Name", 'name'),
          buildTextField("Date of Birth", 'dob'),
          buildTextField("Mobile", 'mobile'),
          buildTextField("Gender", 'gender'),
          buildTextField("Blood Group", 'bloodGroup'),
          buildTextField("Aadhar No", 'aadharNo'),
          buildTextField("ABC ID", 'abcId'),
          buildTextField("Branch", 'branch'),
        ]);
        break;
      case 'contact':
        fields = [
          buildTextField("Present Address", 'presentAddress'),
          buildTextField("Permanent Address", 'permanentAddress'),
        ];
        break;
      case 'parent':
        fields = [
          buildTextField("Father Name", 'fatherName'),
          buildTextField("Father Email", 'fatherEmail'),
          buildTextField("Father Occupation", 'fatherOccupation'),
          buildTextField("Father Mobile", 'fatherMobile'),
          buildTextField("Mother Name", 'motherName'),
          buildTextField("Mother Email", 'motherEmail'),
          buildTextField("Mother Occupation", 'motherOccupation'),
          buildTextField("Mother Mobile", 'motherMobile'),
        ];
        break;
      case 'education':
        fields = [
          buildTextField("10th School / Marks", 'education10th'),
          buildTextField("PUC / 12th School / Marks", 'educationPUC'),
        ];
        break;
    }

    return Scaffold(
      appBar: AppBar(title: Text("${section[0].toUpperCase()}${section.substring(1)} Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...fields,
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveChanges,
                child: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}