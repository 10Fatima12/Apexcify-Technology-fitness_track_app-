class ActivityModel {
  final int? id;
  final String type;
  final int steps;
  final int duration; // in minutes
  final int caloriesBurned;
  final DateTime date;
  final String? notes;

  ActivityModel({
    this.id,
    required this.type,
    required this.steps,
    required this.duration,
    required this.caloriesBurned,
    required this.date,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'steps': steps,
      'duration': duration,
      'calories_burned': caloriesBurned,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory ActivityModel.fromMap(Map<String, dynamic> map) {
    return ActivityModel(
      id: map['id'] as int?,
      type: map['type'] as String,
      steps: map['steps'] as int,
      duration: map['duration'] as int,
      caloriesBurned: map['calories_burned'] as int,
      date: DateTime.parse(map['date'] as String),
      notes: map['notes'] as String?,
    );
  }

  ActivityModel copyWith({
    int? id,
    String? type,
    int? steps,
    int? duration,
    int? caloriesBurned,
    DateTime? date,
    String? notes,
  }) {
    return ActivityModel(
      id: id ?? this.id,
      type: type ?? this.type,
      steps: steps ?? this.steps,
      duration: duration ?? this.duration,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }
}