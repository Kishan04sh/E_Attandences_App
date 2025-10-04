

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Controller/TopicController.dart';

class TopicScreen extends StatelessWidget {
  final String batchId;
  final TopicController controller = Get.put(TopicController());

  TopicScreen({super.key, required this.batchId}) {
    controller.fetchTopics(batchId);
  }

  String formatDate(String dateTime) {
    try {
      DateTime dt = DateTime.parse(dateTime);
      return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    } catch (_) {
      return dateTime;
    }
  }

  bool isImage(String url) {
    final ext = url.toLowerCase();
    return ext.endsWith(".jpg") ||
        ext.endsWith(".jpeg") ||
        ext.endsWith(".png") ||
        ext.endsWith(".gif");
  }

  bool isPDF(String url) => url.toLowerCase().endsWith(".pdf");

  void downloadFile(String url) async {
    final fullUrl =
        "https://49cc-103-111-231-180.ngrok-free.app/$url";
    if (await canLaunchUrl(Uri.parse(fullUrl))) {
      await launchUrl(Uri.parse(fullUrl),
          mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar("Error", "Cannot open the file.");
    }
  }

  void shareFile(String url) {
    final fullUrl =
        "https://49cc-103-111-231-180.ngrok-free.app/$url";
    Share.share('Check this file: $fullUrl');
  }

  @override
  Widget build(BuildContext context) {
    const Color navyBlue = Color(0xFF001F54);
    const Color redAccent = Colors.redAccent;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Subject",
            style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: navyBlue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: redAccent));
        }
        if (controller.topicList.isEmpty) {
          return const Center(
              child: Text("No topics found",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.topicList.length,
          itemBuilder: (context, index) {
            final topic = controller.topicList[index];
            final resource = topic.uploadedResources;
            final fileUrl = "https://49cc-103-111-231-180.ngrok-free.app/$resource";

            return ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: Icon(Icons.book, color: Colors.red[900]!),
              title: Text(
                topic.subjectName.toUpperCase(),
                style: const TextStyle(
                  color: navyBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 13),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8E24AA), Color(0xFF512DA8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      children: [
                        if (resource.isNotEmpty)
                          isImage(resource)
                              ? Image.network(
                            fileUrl,
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const SizedBox(
                                height: 180,
                                child: Center(
                                    child: Icon(Icons.broken_image,color: Colors.white,
                                        size: 40))),
                          )
                              : Container(
                            height: 180,
                            color: Colors.white,
                            child: Center(
                              child: Icon(
                                isPDF(resource)
                                    ? Icons.picture_as_pdf
                                    : Icons.insert_drive_file,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                          ),
                        Container(
                          width: double.infinity,
                          color: Colors.white,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Topic Name: ${topic.topicName}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: navyBlue,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text("Subtopic: ${topic.subtopicName}",
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87)),
                              const SizedBox(height: 4),
                              Text(
                                  "Created On: ${formatDate(topic.createdOn)}",
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey)),

                              if (resource.isNotEmpty) ...[
                                const Divider(height: 24, color: Colors.grey),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: navyBlue,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                      ),
                                      icon: const Icon(Icons.download,
                                          color: Colors.white),
                                      label: const Text("Download",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600)),
                                      onPressed: () =>
                                          downloadFile(resource),
                                    ),
                                    OutlinedButton.icon(
                                      icon: const Icon(Icons.share,
                                          color: redAccent),
                                      label: const Text("Share",
                                          style: TextStyle(
                                              color: redAccent,
                                              fontWeight: FontWeight.w600)),
                                      style: OutlinedButton.styleFrom(
                                        side:
                                        const BorderSide(color: redAccent),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                      ),
                                      onPressed: () => shareFile(resource),
                                    ),
                                  ],
                                )
                              ]
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      }),
    );
  }
}
