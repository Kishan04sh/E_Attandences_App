import 'package:eattandences/Screen/LoadStudentByBatch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/BatchesController.dart';

class TeacherBatchScreen extends StatelessWidget {
  final TeacherBatchController controller = Get.put(TeacherBatchController());

  final Color primaryColor = const Color(0xFF0A1D37); // Navy Blue
  final Color accentColor = const Color(0xFFE63946);  // Red
  final Color lightBackground = const Color(0xFFF7F9FB);

  TeacherBatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackground,
      appBar: AppBar(
        title: const Text(
          "Assigned Batches",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryColor,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.batchList.isEmpty) {
          return Center(
            child: Text(
              "No batches found",
              style: TextStyle(
                fontSize: 16,
                color: primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          itemCount: controller.batchList.length,
          itemBuilder: (context, index) {
            final batch = controller.batchList[index];
            final isActive = batch.status.toLowerCase() == "active";

            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
              elevation: 3,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: primaryColor.withOpacity(0.1),
                  child: const Icon(Icons.class_, color: Color(0xFF0A1D37)),
                ),
                title: Text(
                  "CLASS NAME: ${batch.batchName.toUpperCase()}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                    fontSize: 15,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Teacher Name: ${batch.teacherName.toUpperCase()}",
                          style: TextStyle(color: Colors.grey[800],fontWeight: FontWeight.w500,fontSize: 14)),
                      Row(
                        children: [
                          Icon(
                            isActive ? Icons.check_circle : Icons.cancel,
                            color: isActive ? Colors.green : accentColor,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isActive ? "Active" : "Inactive",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: isActive ? Colors.green : accentColor,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey),
                onTap: () {
                  Get.to(()=> LoadStudentByBatch(batch:batch));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
