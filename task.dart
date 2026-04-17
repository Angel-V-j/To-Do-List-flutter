class Task {
  String name;
  String details;
  bool isCompleted;

  Task(this.name, this.details, {this.isCompleted = false});

  @override
  String toString() {
    return "Task{name: $name, details: $details, isCompleted: $isCompleted}";
  }
}