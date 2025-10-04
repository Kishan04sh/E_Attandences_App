
import 'package:eattandences/Screen/TopicScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/BatchesController.dart';

class BatchScreen extends StatelessWidget {
  final BatchController controller = Get.put(BatchController());

  BatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Show All Batches",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 19),
        ),
        elevation: 3,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.batchList.isEmpty) {
          return Center(
            child: Text(
              "No batches available",
              style: TextStyle(color: Colors.grey[800], fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
          child: ListView.separated(
            itemCount: controller.batchList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              final batch = controller.batchList[index];
              return BatchCard(
                batchName: batch['batchName'],
                totalFees: batch['totalFees'],
                batchId: batch['batchId'],
              );
            },
          ),
        );
      }),
    );
  }
}

// ✅ Custom BatchCard Widget for cleaner structure
class BatchCard extends StatelessWidget {
  final String batchName;
  final String totalFees;
  final String batchId;

  const BatchCard({
    super.key,
    required this.batchName,
    required this.totalFees,
    required this.batchId,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          //Get.to(()=> NoticeScreen(batchId:batchId));
          Get.to(()=> TopicScreen(batchId:batchId));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.blue.shade100,
                child: Icon(Icons.class_, color: Colors.blue.shade900, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Class Name: $batchName",
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.currency_rupee, color: Colors.redAccent, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          "Class Fee: $totalFees",
                          style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
