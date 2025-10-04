import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../Controller/NoticesController.dart';

class NoticeScreen extends StatelessWidget {
  final String batchId;
  NoticeScreen({super.key, required this.batchId});

  final controller = Get.put(NoticeController());
  final Color primaryColor = const Color(0xFF1A237E); // Dark Indigo
  final Color accentColor = const Color(0xFFFF7043); // Deep Orange Accent
  final Color textColor = const Color(0xFF212121); // Almost Black Text

  @override
  Widget build(BuildContext context) {
    controller.fetchNotices(batchId);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          "Notices",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
        elevation: 4,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.deepOrange));
        }

        if (controller.noticeList.isEmpty) {
          return const Center(
            child: Text(
              "No notices available",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          itemCount: controller.noticeList.length,
          itemBuilder: (context, index) {
            final notice = controller.noticeList[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 12,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: accentColor.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.notifications_active, color: accentColor, size: 28),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              notice.title,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: primaryColor,
                              ),
                            ),
                          ),
                          _statusTag(notice.status),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Dates Row with neat info boxes
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _infoTag(Icons.calendar_today, "Published", notice.publisedOn),
                          _infoTag(Icons.access_time, "Valid Till", notice.validTill),

                        ],
                      ),

                      const SizedBox(height: 18),

                      Divider(color: Colors.grey[300], thickness: 1),

                      const SizedBox(height: 16),

                      // Notice Detail with HTML
                      Html(
                        data: notice.noticeDetail,
                        style: {
                          "p": Style(
                            fontSize: FontSize(16),
                            color: textColor,
                            lineHeight: LineHeight.number(1.6),
                            margin: Margins.only(bottom: 14),
                          ),
                          "body": Style(margin: Margins.zero),
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  // Info tag for published and valid dates
  Widget _infoTag(IconData icon, String label, String date) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade700),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Text(
                date,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade800,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Status tag with dynamic color
  Widget _statusTag(String status) {
    final lower = status.toLowerCase();
    Color bgColor;
    if (lower.contains("publish")) {
      bgColor = Colors.green.shade600;
    } else if (lower.contains("draft")) {
      bgColor = Colors.orange.shade600;
    } else {
      bgColor = Colors.grey.shade500;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        status,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          fontSize: 13,
        ),
      ),
    );
  }
}
