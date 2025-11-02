class Job {
  final String title;
  final String company;
  final String status;
  final String date;
  final String time;

  Job({
    required this.title,
    required this.company,
    required this.status,
    required this.date,
    this.time = '',
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      title: json['title'],
      company: json['company'],
      status: json['status'],
      date: json['date'],
      time: json['time'] ?? '',
    );
  }
}
