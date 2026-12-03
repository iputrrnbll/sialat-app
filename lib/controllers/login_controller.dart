import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  final tempStorage = GetStorage();

  void login() async {
    isLoading.value = true;

    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Email dan Password tidak boleh kosong!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (!isLoading.value) return;

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        tempStorage.write('username', responseBody['user']['name']);
        tempStorage.write('email', responseBody['user']['email']);
        tempStorage.write('token', responseBody['access_token']);
        Get.snackbar(
          "Succes", //title
          "Selamat Datang!" + responseBody['user']['name'], //message
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed('/dashboard');
      } else {
        final responseBody = jsonDecode(response.body);
        Get.snackbar(
          "Error", //title
          "Login Gagal!" + responseBody['message'], //message
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e);
      isLoading.value = false;
    }
  }
}
