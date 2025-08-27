enum UserRole { student, faculty, admin }

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String mobile;

  // Personal Details
  final String? firstName;
  final String? lastName;
  final String? dateOfBirth;
  final String? gender;
  final String? bloodGroup;
  final String? aadharNo;
  final String? abcId;

  // Contact
  final String? presentAddress;
  final String? permanentAddress;

  // Parent Details
  final String? fatherName;
  final String? fatherEmail;
  final String? fatherOccupation;
  final String? fatherMobile;
  final String? motherName;
  final String? motherEmail;
  final String? motherOccupation;
  final String? motherMobile;

  // Education Details
  final String? branch;
  final String? year;
  final String? section;
  final String? education10th; // 10th marks/School
  final String? educationPUC;  // 2nd PUC/College

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.mobile,

    // Optional fields
    this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.gender,
    this.bloodGroup,
    this.aadharNo,
    this.abcId,
    this.presentAddress,
    this.permanentAddress,
    this.fatherName,
    this.fatherEmail,
    this.fatherOccupation,
    this.fatherMobile,
    this.motherName,
    this.motherEmail,
    this.motherOccupation,
    this.motherMobile,
    this.branch,
    this.year,
    this.section,
    this.education10th,
    this.educationPUC,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    UserRole role;
    switch (json['role'].toString().toLowerCase()) {
      case 'student':
        role = UserRole.student;
        break;
      case 'faculty':
        role = UserRole.faculty;
        break;
      case 'admin':
        role = UserRole.admin;
        break;
      default:
        role = UserRole.student;
    }

    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: role,
      mobile: json['mobile'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      bloodGroup: json['bloodGroup'],
      aadharNo: json['aadharNo'],
      abcId: json['abcId'],
      presentAddress: json['presentAddress'],
      permanentAddress: json['permanentAddress'],
      fatherName: json['fatherName'],
      fatherEmail: json['fatherEmail'],
      fatherOccupation: json['fatherOccupation'],
      fatherMobile: json['fatherMobile'],
      motherName: json['motherName'],
      motherEmail: json['motherEmail'],
      motherOccupation: json['motherOccupation'],
      motherMobile: json['motherMobile'],
      branch: json['branch'],
      year: json['year'],
      section: json['section'],
      education10th: json['education10th'],
      educationPUC: json['educationPUC'],
    );
  }
}