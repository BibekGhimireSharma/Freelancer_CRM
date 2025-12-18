enum ProjectStatus {
  newProject,
  inProgress,
  completed,
  onHold,
}

class ProjectModel {
  final String id;
  final String clientId;
  final String title;
  final String description;
  final ProjectStatus status;
  final DateTime startDate;
  final DateTime? endDate;
  final double totalAmount;
  final DateTime createdAt;

  ProjectModel({
    required this.id,
    required this.clientId,
    required this.title,
    required this.description,
    required this.status,
    required this.startDate,
    this.endDate,
    required this.totalAmount,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'clientId': clientId,
      'title': title,
      'description': description,
      'status': status.name,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'totalAmount': totalAmount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ProjectModel.fromMap(Map<String, dynamic> map) {
    return ProjectModel(
      id: map['id'],
      clientId: map['clientId'],
      title: map['title'],
      description: map['description'] ?? '',
      status: ProjectStatus.values.firstWhere(
            (e) => e.name == map['status'],
      ),
      startDate: DateTime.parse(map['startDate']),
      endDate: map['endDate'] != null
          ? DateTime.parse(map['endDate'])
          : null,
      totalAmount: (map['totalAmount'] as num).toDouble(),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
