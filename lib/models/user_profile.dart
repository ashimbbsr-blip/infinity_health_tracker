import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  int age;

  @HiveField(2)
  String gender; // 'male', 'female'

  @HiveField(3)
  double heightCm;

  @HiveField(4)
  double weightKg;

  @HiveField(5)
  String activityLevel; // 'sedentary', 'lightly_active', 'moderately_active', 'very_active', 'extra_active'

  @HiveField(6)
  String fitnessGoal; // 'lose_weight', 'maintain', 'gain_muscle', 'healthy_fat_loss'

  @HiveField(7)
  DateTime createdAt;

  UserProfile({
    required this.id,
    required this.age,
    required this.gender,
    required this.heightCm,
    required this.weightKg,
    required this.activityLevel,
    required this.fitnessGoal,
    required this.createdAt,
  });

  double get bmi => weightKg / ((heightCm / 100) * (heightCm / 100));

  String get bmiCategory {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  UserProfile copyWith({
    int? age,
    String? gender,
    double? heightCm,
    double? weightKg,
    String? activityLevel,
    String? fitnessGoal,
  }) {
    return UserProfile(
      id: id,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      activityLevel: activityLevel ?? this.activityLevel,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      createdAt: createdAt,
    );
  }
}
