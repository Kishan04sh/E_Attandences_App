import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Controller/Login_Controller.dart';

class LoginScreen extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());


  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode ? Colors.black : Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: Get.height * 0.10),
            CircleAvatar(
              radius: 75,
              backgroundColor: Colors.grey[50],
              //child: Image.asset("assets/img/logo.png", width: 120, height: 120),
              child: const Icon(Icons.person,size: 100,color: Colors.red,),
            ),
            SizedBox(height: Get.height * 0.05),
            _buildTabRow(),
            SizedBox(height: Get.height * 0.05),
            _buildLoginCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabRow() {
    return Row(
      children: [
        _buildTab("Student", 0),
        const SizedBox(width: 10),
        _buildTab("Teacher", 1),
      ],
    );
  }


  Widget _buildTab(String title, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Obx(() => Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: controller.selectedTab.value == index
                ? Colors.blue[900]
                : Colors.grey[300],
            borderRadius: BorderRadius.circular(5),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: controller.selectedTab.value == index
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        )),
      ),
    );
  }

  Widget _buildLoginCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.grey[900] : Colors.grey[50],
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Obx(() => Text(
            "${controller.selectedTab.value == 0 ? "Student" : "Teacher"} Login",
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red[800]),
          )),
          SizedBox(height: Get.height * 0.06),
          _buildTextField(controller.userIdController, "User ID", Icons.person),
          const SizedBox(height: 15),
          Obx(() => TextField(
            controller: controller.passwordController,
            obscureText: controller.isPasswordHidden.value,
            decoration: _inputDecoration("Password", Icons.lock).copyWith(
              suffixIcon: IconButton(
                icon: Icon(controller.isPasswordHidden.value
                    ? Icons.visibility_off
                    : Icons.visibility),
                onPressed: controller.togglePasswordVisibility,
              ),
            ),
          )),
          SizedBox(height: Get.height * 0.05),
          Obx(() => SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed:
              controller.isLoading.value ? null : controller.login,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                backgroundColor: Colors.blue[900],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: controller.isLoading.value
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              )
                  : const Text("Login",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600)),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      decoration: _inputDecoration(label, icon),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Get.isDarkMode ? Colors.grey[800] : Colors.grey[200],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }
}
