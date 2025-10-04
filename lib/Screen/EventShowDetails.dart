import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_html/flutter_html.dart';
import '../Controller/BatchesController.dart';

class EventScreen extends StatelessWidget {
  final EventController controller = Get.put(EventController());

  EventScreen({super.key});

  final Color primaryColor = const Color(0xFF0A2A66);
  final Color cardBackground = Colors.white.withOpacity(0.85);
  final Color textColor = const Color(0xFF2C2C2C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(
        title: const Text('Upcoming Events', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 3,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.events.isEmpty) {
          return Center(child: Text("No events found.", style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryColor,
            fontSize: 15,
          ),));
        }

        return ListView.builder(
          itemCount: controller.events.length,
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
          itemBuilder: (context, index) {
            final event = controller.events[index];
            return AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: cardBackground,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Row
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: primaryColor,
                              radius: 24,
                              child: const Icon(Icons.event, color: Colors.white, size: 26),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                event.title,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Event Date
                        _buildInfoRow(Icons.calendar_month, event.eventDate),
                        const SizedBox(height: 8),

                        // Venue
                        _buildInfoRow(Icons.location_on, event.venue),
                        const SizedBox(height: 8),

                        // Participation
                        _buildInfoRow(Icons.assignment, event.participationRequirement),
                        const SizedBox(height: 16),

                        // Divider
                        const Divider(thickness: 1, color: Color(0xFFE2E2E2)),

                        // Detail (HTML)
                        Html(
                          data: event.detail,
                          style: {
                            "p": Style(
                              fontSize: FontSize(16),
                              color: textColor,
                              lineHeight: LineHeight.number(1.5),
                              margin: Margins.only(bottom: 8),
                            ),
                            "body": Style(margin: Margins.zero),
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  // Reusable info row with icon
  Widget _buildInfoRow(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[700]),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 15.5, color: Colors.grey[800]),
          ),
        ),
      ],
    );
  }
}
