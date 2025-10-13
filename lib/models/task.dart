import 'package:flutter/material.dart';

enum TaskStatus {
  pending,
  inProgress,
  completed,
}

class Task {
  final String title;
  final String description;
  final TaskStatus status;
  final IconData icon;

  Task(this.title, this.description, this.status, this.icon);
}
