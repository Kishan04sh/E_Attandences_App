import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../Modal/StudentModal.dart';
import '../Modal/TeacherBatchesModal.dart';
import '../Modal/TopicModal.dart';

class Api {
  static const String _baseUrl = 'https://49cc-103-111-231-180.ngrok-free.app/AttendanceWebApp/rest';
  static final GetStorage box = GetStorage();

  static Future<Map<String, dynamic>> login({
    required String inputData,
    required String userType,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/login_api/user_login');

    try {
      final response = await http.post(
        url,
        body: {
          'inputData': inputData,
          'userType': userType,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

/// ************************************************************ load beaches


  static Future<List<Map<String, dynamic>>> loadBatches() async {
    final url = Uri.parse('$_baseUrl/batch_api/load_batches');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        if (jsonData['status'] == 'success') {
          return List<Map<String, dynamic>>.from(jsonData['batches']);
        } else {
          throw Exception("API returned failure status");
        }
      } else {
        throw Exception("Failed to load batches: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error loading batches: $e");
    }
  }


/// *********************************************** fetch teacher wise batches

  static Future<List<TeacherBatch>> fetchBatchesByTeacher() async {
    final teacherId = box.read("teacherId");
    final url = Uri.parse('$_baseUrl/batch_api/load_batch_by_teacher');

    final response = await http.post(url, body: {
      'teacherId': teacherId,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'success') {
        final List list = data['teachers'];
        return list.map((e) => TeacherBatch.fromJson(e)).toList();
      } else {
        throw Exception("API returned failure");
      }
    } else {
      throw Exception("Error: ${response.statusCode}");
    }
  }


/// *********************************************


  static Future<List<TopicModel>> fetchTopicsByBatch(String batchId) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/topic_api/load_topics_by_batch'),
      body: {'batchId': batchId},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        return (data['topics'] as List)
            .map((json) => TopicModel.fromJson(json))
            .toList();
      } else {
        throw Exception('No topics found');
      }
    } else {
      throw Exception('Failed to load topics');
    }
  }


  /// ***********************************************************

  Future<List<StudentModel>> fetchStudentsByBatch(String batchId) async {
    final url = Uri.parse('$_baseUrl/student_api/load_students_by_batch');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'batchId': batchId},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      if (jsonData['status'] == 'success') {
        List studentsJson = jsonData['students'];
        return studentsJson.map((json) => StudentModel.fromJson(json)).toList();
      } else {
        throw Exception('API Error: ${jsonData['status']}');
      }
    } else {
      throw Exception('Failed to load students');
    }
  }

  /// **********************************************************8

  static Future<List<StudentModel>> fetchStudentsDetails() async {
    final url = Uri.parse('$_baseUrl/student_api/load_students');
    final studentId = box.read("studentId");
    print("studentId : $studentId");

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'studentId': studentId},
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      if (jsonData['status'] == 'success') {
        List studentsJson = jsonData['students'];
        return studentsJson.map((json) => StudentModel.fromJson(json)).toList();
      } else {
        throw Exception('API Error: ${jsonData['status']}');
      }
    } else {
      throw Exception("Failed to load students");
    }
  }


  /// **************************************************************


  Future<List<Event>> fetchEvents() async {
    final response = await http.get(Uri.parse("$_baseUrl/event_detailApi/get_event_detail"));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List eventList = jsonData['EventDataList'];
      return eventList.map((e) => Event.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load events');
    }
  }

}
