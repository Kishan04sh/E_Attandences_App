import 'package:eattandences/Modal/TeacherBatchesModal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/StudentController.dart';

class LoadStudentByBatch extends StatefulWidget {
  final TeacherBatch batch;

  const LoadStudentByBatch({super.key, required this.batch});

  @override
  State<LoadStudentByBatch> createState() => _LoadStudentByBatchState();
}

class _LoadStudentByBatchState extends State<LoadStudentByBatch> {
  final StudentController controller = Get.put(StudentController());
  final Color primaryColor = const Color(0xFF0A1D37); // Navy Blue

  @override
  void initState() {
    super.initState();
    controller.loadStudents(widget.batch.batchId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
        "Class Name ${widget.batch.batchName}",
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      backgroundColor: primaryColor,
      elevation: 2,
      iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(onPressed: (){
              controller.submitAttendance();
            },

              icon: Image.asset(
                'assets/img/whatapp.png',
                width: 28,
                height: 28,
              ),

            ),
          )
        ],
      ),


      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.studentList.isEmpty) {
          return Center(child: Text('No students found.',style: TextStyle(
            fontSize: 16,
            color: primaryColor,
            fontWeight: FontWeight.w500,
          ),));
        }

        return Container(
          decoration: BoxDecoration(
            color: Colors.white, // Background color
            borderRadius: BorderRadius.circular(5), // Rounded corners
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Soft shadow color
                blurRadius: 10, // Smooth blur
                spreadRadius: 2, // Subtle spread
                offset: const Offset(0, 2), // Shadow position
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                color: Colors.white,
                child: Obx(() {
                  int presentCount = controller.studentList.where((s) => s.isPresent.value).length;
                  int absentCount = controller.studentList.length - presentCount;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Present: $presentCount',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.green),
                      ),
                      Text(
                        'Total Absent: $absentCount',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.red),
                      ),
                    ],
                  );
                }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                child: TextField(
                  onChanged: controller.filterStudents,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    hintText: 'Search student...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  ),
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (controller.filteredStudents.isEmpty) {
                    return Center(child: Text('No students found.',style: TextStyle(
                      fontSize: 16,
                      color: primaryColor,
                      fontWeight: FontWeight.w500,
                    ),));
                  }

                  return ListView.builder(
                    itemCount: controller.filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = controller.filteredStudents[index];
                      return Obx(() {
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: student.isPresent.value ? Colors.green : Colors.red,
                            child: Text('${index + 1}'),
                          ),
                          title: Text(student.studentName,style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[900],
                            fontWeight: FontWeight.w600,
                          ),),
                          subtitle: Text(student.studentEmail,style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),),
                          trailing: Switch(
                            value: student.isPresent.value,
                            onChanged: (val) => student.isPresent.value = val,
                          ),
                        );
                      });
                    },
                  );
                }),
              ),
            ],
          ),
        );
      }),



      floatingActionButton: FloatingActionButton(
        onPressed: ()=> controller.saveAttendance(widget.batch.batchName),
        child: const Icon(Icons.send),
      ),


    );
  }
}
