import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/StudentController.dart';

class StudentProfileScreen extends StatelessWidget {
  final StudentController controller = Get.put(StudentController());

  @override
  Widget build(BuildContext context) {
    const Color navyBlue = Color(0xFF001F54);
    const Color redAccent = Colors.redAccent;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Profile", style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: navyBlue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.studentDetailsList.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.warning_amber_rounded, size: 60, color: Colors.orange),
                  SizedBox(height: 16),
                  Text(
                    "No Student Details Found!",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        final student = controller.studentDetailsList.first;

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.deepPurple.shade100,
                    backgroundImage: AssetImage("assets/img/man.png"),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    student.studentName.toUpperCase() ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      color: redAccent,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Divider(height: 30, thickness: 1),
                  _buildDetailRow(Icons.email, "Email", student.studentEmail ?? 'N/A'),
                  _buildDetailRow(Icons.phone, "Mobile", student.studentNumber ?? 'N/A'),
                  _buildDetailRow(Icons.badge, "Student ID", student.studentId ?? 'N/A'),
                  _buildDetailRow(Icons.class_, "Class Name", student.batchName ?? 'N/A'),
                  _buildDetailRow(Icons.verified_user, "Status", student.status ?? 'N/A'),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 20),
          const SizedBox(width: 10),
          Text(
            "$title: ",
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                fontWeight: FontWeight.w300,
              ),
            ),
          )
        ],
      ),
    );
  }
}
