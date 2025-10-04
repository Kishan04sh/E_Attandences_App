// import 'package:get/get.dart';
//
// class StudentModel {
//   final String? studentId;
//   final String? loginCredentialId;
//   final String? studentEmail;
//   final String? studentNumber;
//   final String? studentName;
//   final String? status;
//   RxBool isPresent = false.obs;
//
//   StudentModel({
//     required this.studentId,
//     required this.loginCredentialId,
//     required this.studentEmail,
//     required this.studentNumber,
//     required this.studentName,
//     required this.status,
//   });
//
//   factory StudentModel.fromJson(Map<String, dynamic> json) {
//     return StudentModel(
//       studentId: json['studentId'] ?? '',
//       loginCredentialId: json['loginCredentialId'] ?? '',
//       studentEmail: json['studentEmail'] ?? '',
//       studentNumber: json['studentNumber'] ?? '',
//       studentName: json['studentName'] ?? '',
//       status: json['status'] ?? '',
//     );
//   }
// }
//


import 'package:get/get.dart';

class StudentModel {
  final String studentId;
  final String loginCredentialId;
  final String studentEmail;
  final String studentNumber;
  final String studentName;
  final String batchId;
  final String batchName;
  final String status;
  RxBool isPresent = false.obs;

  StudentModel({
    required this.studentId,
    required this.loginCredentialId,
    required this.studentEmail,
    required this.studentNumber,
    required this.studentName,
    required this.batchId,
    required this.batchName,
    required this.status,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      studentId: json['studentId'] ?? '',
      loginCredentialId: json['loginCredentialId'] ?? '',
      studentEmail: json['studentEmail'] ?? '',
      studentNumber: json['studentNumber'] ?? '',
      studentName: json['studentName'] ?? '',
      batchId: json['batchId'] ?? '',
      batchName: json['batchName'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
