import '../models/job_model.dart';

class ApiService {
  static Future<List<Job>> fetchJobs() async {
    // Giả lập thời gian load
    await Future.delayed(const Duration(seconds: 1));

    // Dữ liệu giả để test
    return [
      Job(
        title: "Lập trình viên Flutter",
        company: "Công ty ABC",
        status: "Chờ",
        date: "20/10/2025",
      ),
      Job(
        title: "Backend Engineer (Node.js)",
        company: "StartUp XYZ",
        status: "PV",
        date: "15/10/2025",
      ),
      Job(
        title: "UI/UX Designer",
        company: "DesignPro Ltd",
        status: "Nhận",
        date: "01/10/2025",
      ),
      Job(
        title: "Backend Engineer",
        company: "StartUp XYZ",
        status: "PV",
        date: "30/10/2025",
        time: "14:30",
      ),
      Job(
        title: "UI/UX Designer",
        company: "DesignPro Ltd",
        status: "Nhận",
        date: "01/11/2025",
        time: "10:00",
      ),
    ];
  }
}
