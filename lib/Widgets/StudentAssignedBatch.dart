import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/StudentController.dart';
import 'BatchAllListShow.dart';

class StudentAssignedBatch extends StatefulWidget {
  const StudentAssignedBatch({super.key});

  @override
  State<StudentAssignedBatch> createState() => _StudentAssignedBatchState();
}

class _StudentAssignedBatchState extends State<StudentAssignedBatch> {
  final StudentController controller = Get.put(StudentController());
  static const Color navyBlue = Color(0xFF001F54);
  // static const Color redAccent = Colors.redAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Student Assigned Batches",
              style: TextStyle(fontWeight: FontWeight.w600)),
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
                      "No Student Batch Found!",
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

            // return BatchCard(
            //   batchName: student.batchName,
            //   totalFees: "12000",
            //   batchId: student.batchId,
            // );
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
            child: ListView.separated(
              itemCount: controller.studentDetailsList.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final batch = controller.studentDetailsList[index];
                return BatchCard(
                  batchName: student.batchName,
                  totalFees: "12000",
                  batchId: student.batchId,
                );
              },
            ),
          );
          },
        ));
  }
}
