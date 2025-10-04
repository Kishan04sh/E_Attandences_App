import 'package:eattandences/Screen/EventShowDetails.dart';
import 'package:eattandences/Screen/NoticesScreen.dart';
import 'package:eattandences/Widgets/AppDrawer.dart';
import 'package:eattandences/Widgets/BatchAllListShow.dart';
import 'package:eattandences/Widgets/StudentAssignedBatch.dart';
import 'package:eattandences/Widgets/StudentProfile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Widgets/FileManagementShow.dart';
import 'TeacherByAssigned.dart';

class Homescreen extends StatefulWidget {
  final String userType;
  const Homescreen({super.key, required this.userType});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        elevation: 4,
        title: Text("${widget.userType} Screen",
          style: const TextStyle(color: Colors.white,
              fontWeight: FontWeight.w600,fontSize: 19),),
        iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          if (widget.userType == "Teacher")
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: IconButton(onPressed: (){
                Get.to(()=> FileManagementShow());
              }, icon:const Icon(Icons.school_outlined,size: 28,color: Colors.white,)),
            )
        ],
      ),

      drawer: const AppDrawer(),

      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue[200]!, Colors.red[200]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )

        ),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          children: [

            _buildCard(context, 'Syllabus', 'Course materials',
                Icons.book, Colors.blue, () {
              if (widget.userType == "Teacher"){
                Get.to(()=> BatchScreen());
              }else{
                Get.to(()=> StudentAssignedBatch());
              }

            }),


            if (widget.userType == "Teacher")
            _buildCard(
              context,
              'Reports',
              'Mark Attendances by Batch',
              Icons.mark_email_read,
              Colors.orange,
              () => Get.to(()=> TeacherBatchScreen()),
            ),


            _buildCard(context, 'Events', 'Upcoming activities',
                Icons.event, Colors.purple, () {
              Get.to(()=> EventScreen());
            }),


            _buildCard(context, 'Notice Board', 'Latest updates',
                Icons.notifications, Colors.red,
                    () {
              Get.to(()=> NoticeScreen(batchId: "BATCH_6FD61FFF25C8"));
                    }),


            if (widget.userType == "Student")
            _buildCard(context, 'Student Details',
                'Show Student Details', Icons.person, Colors.green, () {
              Get.to(()=> StudentProfileScreen());
            }),


            if (widget.userType == "Teacher")
              _buildCard(
                context,
                'View Attendances',
                'Show Attendances by batch name',
                Icons.attach_email,
                Colors.indigo,
                    () {
                  Get.to(() => FileManagementShow());
                },
              ),

          ],
        ),
      ),

    );
  }


/// ******************************************************

  Widget _buildCard(BuildContext context, String title, String subtitle,
      IconData icon, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(7.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 20,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            margin: const EdgeInsets.all(2.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 45.0,
                  child: Icon(icon, size: 55, color: iconColor),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.red[900],
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(1.0),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
