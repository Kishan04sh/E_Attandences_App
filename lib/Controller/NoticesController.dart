import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Modal/TeacherBatchesModal.dart';

class NoticeController extends GetxController {
  var isLoading = true.obs;
  var noticeList = <Notice>[].obs;

  Future<void> fetchNotices(String batchId) async {
    try {
      isLoading(true);
      final url = Uri.parse(
        'https://49cc-103-111-231-180.ngrok-free.app/AttendanceWebApp/rest/noticeDetailApi/getNoticeDetail',
      );
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
        body: {'batchId': batchId},
      );

      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        List notices = data['noticeList'];
        noticeList.value = notices.map((e) => Notice.fromJson(e)).toList();
      } else {
        noticeList.clear();
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}
