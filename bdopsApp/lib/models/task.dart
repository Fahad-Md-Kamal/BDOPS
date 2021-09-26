class Task {
  int? id;
  int? assignment;
  String? taskName;
  bool? isDone;

  Task({
    this.id,
    this.assignment,
    this.taskName,
    this.isDone,
  });

  Task.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    assignment = json['assignment'];
    taskName = json['task_name'];
    isDone = json['is_done'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['assignment'] = this.assignment;
    data['task_name'] = this.taskName;
    data['is_done'] = this.isDone;
    return data;
  }

  toggleIsDone() {
    this.isDone = !this.isDone!;
  }
}
