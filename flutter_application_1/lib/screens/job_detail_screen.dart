import 'package:flutter/material.dart';
import '../models/job_model.dart';

class JobDetailScreen extends StatelessWidget {
  final Job job;

  const JobDetailScreen({required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(job.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job.company,
                style: const TextStyle(fontSize: 18, color: Colors.white70)),
            const SizedBox(height: 12),
            Text("Trạng thái: ${job.status}",
                style: const TextStyle(fontSize: 16, color: Colors.white)),
            const SizedBox(height: 8),
            Text("Ngày: ${job.date} ${job.time}",
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 20),
            const Text(
              "Mô tả công việc:",
              style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Chi tiết công việc sẽ được hiển thị ở đây...",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
