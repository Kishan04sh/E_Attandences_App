import 'dart:io';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Modal/StudentModal.dart';
import '../Utility/App_Snackbar.dart';
import '../Utility/api.dart';



class StudentController extends GetxController {
  var studentList = <StudentModel>[].obs;
  var studentDetailsList = <StudentModel>[].obs; // student details
  var filteredStudents = <StudentModel>[].obs;
  var isLoading = false.obs;
  var searchQuery = ''.obs;
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    fetchStudentData();
  }

  void loadStudents(String batchId) async {
    try {
      isLoading.value = true;
      var students = await Api().fetchStudentsByBatch(batchId);
      studentList.assignAll(students);
      filteredStudents.assignAll(students);
    } catch (e) {
      print('Error fetching students: $e');
      studentList.clear();
      filteredStudents.clear();
    } finally {
      isLoading.value = false;
    }
  }

  /// *************************************************

  void fetchStudentData() async {
    try {
      isLoading.value = true;
      var students = await Api.fetchStudentsDetails();
      studentDetailsList.assignAll(students);
    }catch (e) {
      print('Error fetching students Details: $e');
      studentDetailsList.clear();
    } finally {
      isLoading.value = false;
    }
  }

  /// ************************************************

  void filterStudents(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredStudents.assignAll(studentList);
    } else {
      filteredStudents.assignAll(
        studentList.where((student) =>
            student.studentName.toLowerCase().contains(query.toLowerCase())) ,
      );
    }
  }

  void submitAttendance() {
    String date = DateFormat('EEEE, MMM d, yyyy').format(DateTime.now());
    List<String> presentList = [];
    List<String> absentList = [];

    for (int i = 0; i < studentList.length; i++) {
      String status = studentList[i].isPresent.value ? "✅ Present" : "❌ Absent";
      String entry = "${i + 1}. ${studentList[i].studentName} - $status";

      if (studentList[i].isPresent.value) {
        presentList.add(entry);
      } else {
        absentList.add(entry);
      }
    }

    String message = "***Today's Attendance ($date):***\n\n"
        "***Present Students:***\n${presentList.join('\n')}\n\n"
        "***Absent Students:***\n${absentList.join('\n')}\n\n"
        "📊 ***Total Present:*** ${presentList.length}\n"
        "📉 ***Total Absent:*** ${absentList.length}";

    sendMessageOnWhatsApp(message); // uncomment if needed
  }

  /// ************************************************************

  Future<void> requestStoragePermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted ||
          await Permission.storage.isGranted) {
        return; // already granted
      }
      var status = await Permission.manageExternalStorage.request();
      if (!status.isGranted) {
        Get.snackbar(
          'Permission Denied',
          'Storage permission is required',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        Get.back(); // back if granted
      }
    }
  }

  /// ***************************************************************

  void saveAttendance(String batchName) async {
    final date = DateFormat('dd-MM-yyyy').format(DateTime.now());

    // Prevent multiple saves on same day
    final lastSavedDate = box.read('last_saved_attendance_date');
    if (lastSavedDate == date) {
      Get.snackbar('Already Submitted', 'batchName Attendance already saved for today!',
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    await requestStoragePermission();

    if (!await Permission.manageExternalStorage.isGranted &&
        !await Permission.storage.isGranted) {
      return;
    }

    final directory = await getExternalStorageDirectory();
    if (directory == null) {
      AppSnackbar.show(
        title: "Error",
        message: 'Could not get storage directory',
        type: SnackbarType.error,
      );
      return;
    }

    final filePath = '${directory.path}/${batchName}attendance.xlsx';
    File file = File(filePath);

    Excel excel;
    Sheet sheet;

    if (file.existsSync()) {
      final bytes = file.readAsBytesSync();
      excel = Excel.decodeBytes(bytes);
      sheet = excel['Sheet1'];
    } else {
      excel = Excel.createExcel();
      sheet = excel['Sheet1'];

      sheet.merge(CellIndex.indexByString("A1"), CellIndex.indexByString("E1"));
      final titleCell = sheet.cell(CellIndex.indexByString("A1"));
      titleCell.value = 'Attendance - Batch Name: $batchName';
      titleCell.cellStyle = CellStyle(
        bold: true,
        fontSize: 16,
        horizontalAlign: HorizontalAlign.Center,
      );

      sheet.appendRow(['SR.NO', 'NAME', 'TOTAL P', 'TOTAL A']);
      for (int i = 0; i < 4; i++) {
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 1))
            .cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
      }
    }

    int dateColIndex = -1;
    for (int i = 4; i < sheet.maxCols; i++) {
      final val = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 1)).value?.toString();
      if (val == date) {
        dateColIndex = i;
        break;
      }
    }

    if (dateColIndex == -1) {
      dateColIndex = sheet.maxCols;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: dateColIndex, rowIndex: 1)).value = date;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: dateColIndex, rowIndex: 1)).cellStyle =
          CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    int presentCount = 0;
    int absentCount = 0;

    for (int i = 0; i < studentList.length; i++) {
      final student = studentList[i];
      final rowIndex = i + 2;

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
        ..value = i + 1
        ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Center);

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
        ..value = student.studentName
        ..cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Left);

      final totalPCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex));
      final totalACell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex));

      int totalP = int.tryParse(totalPCell.value?.toString() ?? '0') ?? 0;
      int totalA = int.tryParse(totalACell.value?.toString() ?? '0') ?? 0;

      final statusCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: dateColIndex, rowIndex: rowIndex));
      final previousStatus = statusCell.value?.toString();

      final isPresent = student.isPresent.value;
      final newStatus = isPresent ? 'P' : 'A';

      if (previousStatus == null) {
        if (isPresent) totalP++;
        else totalA++;
      } else if (previousStatus != newStatus) {
        if (previousStatus == 'P') {
          totalP--;
          totalA++;
        } else if (previousStatus == 'A') {
          totalA--;
          totalP++;
        }
      }

      statusCell
        ..value = newStatus
        ..cellStyle = CellStyle(
          bold: true,
          fontColorHex: isPresent ? '#008000' : '#FF0000',
          horizontalAlign: HorizontalAlign.Center,
        );

      totalPCell
        ..value = totalP
        ..cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);

      totalACell
        ..value = totalA
        ..cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);

      // Count for footer
      if (newStatus == 'P') presentCount++;
      if (newStatus == 'A') absentCount++;
    }

    // Add total P/A at bottom of the column
    int totalRowIndex = studentList.length + 2;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: dateColIndex, rowIndex: totalRowIndex))
      ..value = 'Total: $presentCount P || $absentCount A'
      ..cellStyle = CellStyle(
        bold: true,
        fontColorHex: '#0000FF',
        horizontalAlign: HorizontalAlign.Center,
      );

    final encoded = excel.encode();
    if (encoded != null) {
      await file.writeAsBytes(encoded);
      // Save today's date
      box.write('last_saved_attendance_date', date);
      AppSnackbar.show(
        title: "Success",
        message: '$batchName Attendance saved for $date',
        type: SnackbarType.success,
      );
    }
  }

  void sendMessageOnWhatsApp(String message) async {
    Uri uri = Uri.parse("https://wa.me/?text=${Uri.encodeComponent(message)}");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('Error', 'Could not open WhatsApp', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  List<StudentModel> get presentStudents =>
      studentList.where((s) => s.isPresent.value).toList();

  /// ********************************************************
}
