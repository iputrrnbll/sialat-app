import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import 'package:simaru/binding/dashboard.dart';

class DashboardController extends GetxController {
  final tempStorage = GetStorage();
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final tersedia = 0.obs;

  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    token.value = tempStorage.read('token') ?? '';
    username.value = tempStorage.read('username') ?? '';
    email.value = tempStorage.read('email') ?? '';
    dashboard();
  }

  Future<void> dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      final Map<String, dynamic> responseBody = json.decode(response.body);
      DashboardModel data = DashboardModel.fromJson(responseBody);

      if (response.statusCode == 200) {
        totalUser.value = data.totalUser;
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        tersedia.value = data.ruanganTersedia;
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
