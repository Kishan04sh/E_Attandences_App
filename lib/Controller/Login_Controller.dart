import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../Screen/HomeScreen.dart';
import '../Utility/App_Snackbar.dart';
import '../Utility/api.dart';

class LoginController extends GetxController {
  final selectedTab = 0.obs;
  final isPasswordHidden = true.obs;
  final isLoading = false.obs;
  final userIdController = TextEditingController();
  final passwordController = TextEditingController();
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void togglePasswordVisibility() {
    isPasswordHidden.toggle();
  }

  void login() async {
    final userId = userIdController.text.trim();
    final password = passwordController.text.trim();

    if (userId.isEmpty || password.isEmpty) {
      AppSnackbar.show(
        title: "Error",
        message: "Please enter User ID and Password",
        type: SnackbarType.error,
      );
      return;
    }

    isLoading.value = true;
    final userType = selectedTab.value == 0 ? "Student" : "Teacher";

    try {
      final response = await Api.login(
        inputData: userId,
        userType: userType,
        password: password,
      );

      final message = response['message'] ?? '';
      final status = response['status'] ?? 'fail';

      if (status == 'success') {
        final userIdFromApi = response['userId'] ?? '';
        final username = response['username'] ?? '';
        final teacherId = response['teacherId'] ?? '';
        final studentId = response['studentId'] ?? '';

        // Store login info
        box.write('isLoggedIn', true);
        box.write('userType', userType);
        box.write('userId', userIdFromApi);
        box.write('teacherId', teacherId);
        box.write('studentId', studentId);
        box.write('username', username);

        AppSnackbar.show(
          title: "Login Successful",
          message: "You have logged in as a $userType.",
          type: SnackbarType.success,
        );

        // Navigate to HomeScreen or your dashboard
        Get.offAll(() => Homescreen(userType:userType));
      } else {
        AppSnackbar.show(
          title: "Login Failed",
          message: message,
          type: SnackbarType.error,
        );
      }
    } catch (e) {
      AppSnackbar.show(
        title: "Error",
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }




}


