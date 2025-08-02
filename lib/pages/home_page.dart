import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import '../utils/constants.dart';
import 'gallery_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Task> tasks = [
    Task(id: '1', title: 'Meeting Tim', time: '07.00 AM'),
    Task(id: '2', title: 'Belanja Bulanan', time: '07.30 AM'),
    Task(id: '3', title: 'Olahraga', time: '17.00 PM'),
    Task(id: '4', title: 'Baca Buku', time: '20.00 PM'),
    Task(id: '5', title: 'Pelajari Flutter', time: '21.00 PM'),
  ];

  void _toggleTaskCompletion(String taskId) {
    setState(() {
      tasks = tasks.map((task) {
        if (task.id == taskId) {
          return Task(
            id: task.id,
            title: task.title,
            time: task.time,
            isCompleted: !task.isCompleted,
          );
        }
        return task;
      }).toList();
    });
  }

  void _navigateToGallery() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GalleryPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppConstants.appName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.collections,
                color: Colors.blue),
            onPressed: _navigateToGallery,
          ),
        ],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        // Today's Tasks Section
        Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
        BoxShadow(
        color: Colors.grey.withOpacity(0.1),
        spreadRadius: 2,
        blurRadius: 4,
        offset: const Offset(0, 2),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Task Hari Ini',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue),
          ),
          const SizedBox(height: 12),
          Column(
            children: tasks.map((task) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TaskCard(
                  task: task,
                  onChanged: (value) => _toggleTaskCompletion(task.id),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    ),
    const SizedBox(height: 24),

    // Productivity Summary Section
    Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
    BoxShadow(
    color: Colors.grey.withOpacity(0.1),
    spreadRadius: 2,
    blurRadius: 4,
    offset: const Offset(0, 2),
    )],
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Text(
    'Ringkasan Produktivitas',
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.blue),
    ),
    const SizedBox(height: 8),
    Text(
    'Pantau semua aktivitas harian Anda di satu tempat. '
    'Tandai yang sudah selesai dan lihat perkembangan Anda!',
    style: TextStyle(
    fontSize: 14,
    color: Colors.grey.shade600),
    ),
    const SizedBox(height: 16),
    _buildSummaryItem(Icons.timeline, 'Rata-rata Penyelesaian', '75%'),
    _buildSummaryItem(Icons.pending_actions, 'Tugas Tertunda', '2 Task'),
    _buildSummaryItem(Icons.lightbulb_outline, 'Rekomendasi Tugas', 'Prioritaskan'),
    _buildSummaryItem(Icons.work_outline, 'Prioritas Bisnis', '3 Task'),
    _buildSummaryItem(Icons.emoji_events_outlined, 'Kesiapan Harian', '88%'),
    ],
    ),
    ),
    ],
    ),
    ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.blue),
          ),
        ],
      ),
    );
  }
}