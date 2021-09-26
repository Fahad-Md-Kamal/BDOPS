import 'package:bdopsApp/models/task.dart';
import 'package:bdopsApp/models/user.dart';

class Assignment {
  int? id;
  int? issueCase;
  int? assignTo;
  User? assignedTo;
  User? createdBy;
  String? postedOn;
  String? timestamp;
  String? updatedOn;
  String? updated;
  int? totalTasks;
  List<Task>? assignmentTasks;

  Assignment(
      {this.id,
      this.issueCase,
      this.assignedTo,
      this.createdBy,
      this.postedOn,
      this.timestamp,
      this.updatedOn,
      this.updated,
      this.totalTasks,
      this.assignmentTasks});

  Assignment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    issueCase = json['issue_case'];
    assignTo = json['assign_to'];
    assignedTo = json['assigned_to'] != null
        ? new User.fromJson(json['assigned_to'])
        : null;
    createdBy = json['created_by'] != null
        ? new User.fromJson(json['created_by'])
        : null;
    postedOn = json['posted_on'];
    timestamp = json['timestamp'];
    updatedOn = json['updated_on'];
    updated = json['updated'];
    totalTasks = json['total_tasks'];
    if (json['assignment_tasks'] != null) {
      assignmentTasks = [];
      json['assignment_tasks'].forEach((v) {
        assignmentTasks!.add(new Task.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['issue_case'] = this.issueCase;
    data['assign_to'] = this.assignTo;
    if (this.assignedTo != null) {
      data['assigned_to'] = this.assignedTo!.toJson();
    }
    if (this.createdBy != null) {
      data['created_by'] = this.createdBy!.toJson();
    }
    data['posted_on'] = this.postedOn;
    data['timestamp'] = this.timestamp;
    data['updated_on'] = this.updatedOn;
    data['updated'] = this.updated;
    data['total_tasks'] = this.totalTasks;
    if (this.assignmentTasks != null) {
      data['assignment_tasks'] =
          this.assignmentTasks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
