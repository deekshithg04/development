// lib/models/student_profile.dart
class AddressDetails {
  final String presentAddress;
  final String permanentAddress;

  const AddressDetails({
    required this.presentAddress,
    required this.permanentAddress,
  });

  AddressDetails copyWith({
    String? presentAddress,
    String? permanentAddress,
  }) =>
      AddressDetails(
        presentAddress: presentAddress ?? this.presentAddress,
        permanentAddress: permanentAddress ?? this.permanentAddress,
      );

  Map<String, dynamic> toJson() => {
        'presentAddress': presentAddress,
        'permanentAddress': permanentAddress,
      };

  factory AddressDetails.fromJson(Map<String, dynamic> j) => AddressDetails(
        presentAddress: j['presentAddress'] ?? '',
        permanentAddress: j['permanentAddress'] ?? '',
      );
}

class ParentDetails {
  final String name;
  final String email;
  final String occupation;
  final String mobile;

  const ParentDetails({
    required this.name,
    required this.email,
    required this.occupation,
    required this.mobile,
  });

  ParentDetails copyWith({
    String? name,
    String? email,
    String? occupation,
    String? mobile,
  }) =>
      ParentDetails(
        name: name ?? this.name,
        email: email ?? this.email,
        occupation: occupation ?? this.occupation,
        mobile: mobile ?? this.mobile,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'occupation': occupation,
        'mobile': mobile,
      };

  factory ParentDetails.fromJson(Map<String, dynamic> j) => ParentDetails(
        name: j['name'] ?? '',
        email: j['email'] ?? '',
        occupation: j['occupation'] ?? '',
        mobile: j['mobile'] ?? '',
      );
}

class PersonalDetails {
  final String firstName;
  final String lastName;
  final String dob;
  final String mobile;
  final String gender;
  final String bloodGroup;
  final String aadhar;
  final String abcId;

  const PersonalDetails({
    required this.firstName,
    required this.lastName,
    required this.dob,
    required this.mobile,
    required this.gender,
    required this.bloodGroup,
    required this.aadhar,
    required this.abcId,
  });

  PersonalDetails copyWith({
    String? firstName,
    String? lastName,
    String? dob,
    String? mobile,
    String? gender,
    String? bloodGroup,
    String? aadhar,
    String? abcId,
  }) =>
      PersonalDetails(
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        dob: dob ?? this.dob,
        mobile: mobile ?? this.mobile,
        gender: gender ?? this.gender,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        aadhar: aadhar ?? this.aadhar,
        abcId: abcId ?? this.abcId,
      );

  Map<String, dynamic> toJson() => {
        'firstName': firstName,
        'lastName': lastName,
        'dob': dob,
        'mobile': mobile,
        'gender': gender,
        'bloodGroup': bloodGroup,
        'aadhar': aadhar,
        'abcId': abcId,
      };

  factory PersonalDetails.fromJson(Map<String, dynamic> j) => PersonalDetails(
        firstName: j['firstName'] ?? '',
        lastName: j['lastName'] ?? '',
        dob: j['dob'] ?? '',
        mobile: j['mobile'] ?? '',
        gender: j['gender'] ?? '',
        bloodGroup: j['bloodGroup'] ?? '',
        aadhar: j['aadhar'] ?? '',
        abcId: j['abcId'] ?? '',
      );
}

class StudentProfile {
  final PersonalDetails personal;
  final AddressDetails address;
  final ParentDetails father;
  final ParentDetails mother;
  // add education fields later

  const StudentProfile({
    required this.personal,
    required this.address,
    required this.father,
    required this.mother,
  });

  StudentProfile copyWith({
    PersonalDetails? personal,
    AddressDetails? address,
    ParentDetails? father,
    ParentDetails? mother,
  }) =>
      StudentProfile(
        personal: personal ?? this.personal,
        address: address ?? this.address,
        father: father ?? this.father,
        mother: mother ?? this.mother,
      );

  Map<String, dynamic> toJson() => {
        'personal': personal.toJson(),
        'address': address.toJson(),
        'father': father.toJson(),
        'mother': mother.toJson(),
      };

  factory StudentProfile.fromJson(Map<String, dynamic> j) => StudentProfile(
        personal: PersonalDetails.fromJson(Map<String, dynamic>.from(j['personal'] ?? {})),
        address: AddressDetails.fromJson(Map<String, dynamic>.from(j['address'] ?? {})),
        father: ParentDetails.fromJson(Map<String, dynamic>.from(j['father'] ?? {})),
        mother: ParentDetails.fromJson(Map<String, dynamic>.from(j['mother'] ?? {})),
      );
}