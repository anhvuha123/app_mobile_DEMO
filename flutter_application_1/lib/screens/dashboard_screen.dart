import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/job_model.dart';
import '../widgets/job_card.dart';
import '../widgets/section_header.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<List<Job>> jobs;

  @override
  void initState() {
    super.initState();
    jobs = ApiService.fetchJobs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recruitment Pro'),
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 12),
          Icon(Icons.search),
          SizedBox(width: 16),
        ],
      ),
      body: FutureBuilder<List<Job>>(
        future: jobs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Lỗi tải dữ liệu'));
          }

          final data = snapshot.data!;
          final recentJobs = data.take(3).toList();
          final upcomingInterviews = data.skip(3).take(2).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: "Đơn gần đây"),
                const SizedBox(height: 8),
                ...recentJobs.map((job) => JobCard(job: job)).toList(),
                const SizedBox(height: 24),
                const SectionHeader(title: "Phỏng vấn sắp tới"),
                const SizedBox(height: 8),
                ...upcomingInterviews.map((job) => JobCard(job: job)).toList(),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1B263B),
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: 'xét tuyển',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Tôi',
          ),
        ],
      ),
    );
  }
}
