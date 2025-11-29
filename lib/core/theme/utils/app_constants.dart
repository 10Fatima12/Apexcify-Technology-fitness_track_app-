class AppConstants {
  // Database
  static const String databaseName = 'fitness_tracker.db';
  static const int databaseVersion = 1;

  // Table Names
  static const String activitiesTable = 'activities';

  // Activity Types
  static const List<String> activityTypes = [
    'Running',
    'Walking',
    'Cycling',
    'Swimming',
    'Gym',
    'Yoga',
    'Other',
  ];

  // Goals
  static const int dailyStepsGoal = 10000;
  static const int dailyCaloriesGoal = 500;
  static const int weeklyWorkoutGoal = 5;

  // Responsive Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
}