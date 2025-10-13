import 'package:flutter/material.dart';
import '../models/task.dart';
import 'profile_page.dart';
import '../widgets/task_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Task> _tasks = [
    Task('Complete Flutter Project', 'Build a task manager app', TaskStatus.inProgress, Icons.code),
    Task('Team Meeting', 'Discuss project roadmap', TaskStatus.pending, Icons.people),
    Task('Code Review', 'Review pull requests', TaskStatus.completed, Icons.rate_review),
  ];

  TaskStatus? _selectedFilter;

  List<Task> get _filteredTasks =>
      _selectedFilter == null ? _tasks : _tasks.where((t) => t.status == _selectedFilter).toList();

  int _getTaskCount(TaskStatus status) => _tasks.where((t) => t.status == status).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatsHeader(),
                const SizedBox(height: 20),
                _buildFilterChips(),
                const SizedBox(height: 20),
                _filteredTasks.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 100),
                          child: Text(
                            'No tasks found',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      )
                    : ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _filteredTasks.length,
                        itemBuilder: (context, i) => TaskCard(task: _filteredTasks[i]),
                      ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Add Task feature coming soon!')),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
        backgroundColor: const Color.fromARGB(255, 180, 173, 192),
      ),
    );
  }

  Widget _buildStatsHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.deepPurple, Colors.deepPurple.shade300]),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          _buildStatCard('Total', _tasks.length, Icons.assignment_outlined, Colors.blue),
          const SizedBox(width: 12),
          _buildStatCard('Completed', _getTaskCount(TaskStatus.completed), Icons.check_circle, Colors.green),
          const SizedBox(width: 12),
          _buildStatCard('Pending', _getTaskCount(TaskStatus.pending), Icons.pending, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, int count, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            Text(count.toString(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('All', null),
            const SizedBox(width: 8),
            _buildFilterChip('Pending', TaskStatus.pending),
            const SizedBox(width: 8),
            _buildFilterChip('In Progress', TaskStatus.inProgress),
            const SizedBox(width: 8),
            _buildFilterChip('Completed', TaskStatus.completed),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, TaskStatus? status) {
    final isSelected = _selectedFilter == status;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (v) => setState(() => _selectedFilter = v ? status : null),
      selectedColor: Colors.deepPurple.shade100,
      checkmarkColor: Colors.deepPurple,
    );
  }
}
