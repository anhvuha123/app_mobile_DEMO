# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
_________________________________________________________________________________
chạy bằng lệnh 
flutter run 

Nếu có API thật thay api_service.dart thành 

import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/job_model.dart';

class ApiService {
  static const baseUrl = "http://10.0.2.2:5000/api";

  static Future<List<Job>> fetchJobs() async {
    final response = await http.get(Uri.parse('$baseUrl/jobs'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Job.fromJson(e)).toList();
    } else {
      throw Exception("Không thể tải dữ liệu từ API");
    }
  }
}
__________________________________________________________________________________