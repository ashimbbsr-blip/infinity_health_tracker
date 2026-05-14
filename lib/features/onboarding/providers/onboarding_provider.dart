import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/user_profile.dart';
import '../../../storage/hive_storage.dart';
import 'package:uuid/uuid.dart';

class OnboardingState {
  final int currentStep;
  final int age;
  final String gender;
  final double heightCm;
  final double weightKg;
  final String activityLevel;
  final String fitnessGoal;
  final bool isComplete;

  const OnboardingState({
    this.currentStep = 0,
    this.age = 25,
    this.gender = 'male',
    this.heightCm = 170,
    this.weightKg = 70,
    this.activityLevel = 'moderately_active',
    this.fitnessGoal = 'healthy_fat_loss',
    this.isComplete = false,
  });

  OnboardingState copyWith({
    int? currentStep,
    int? age,
    String? gender,
    double? heightCm,
    double? weightKg,
    String? activityLevel,
    String? fitnessGoal,
    bool? isComplete,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      activityLevel: activityLevel ?? this.activityLevel,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      isComplete: isComplete ?? this.isComplete,
    );
  }
}

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(const OnboardingState());

  void nextStep() => state = state.copyWith(currentStep: state.currentStep + 1);
  void previousStep() => state = state.copyWith(currentStep: state.currentStep - 1);
  void setAge(int age) => state = state.copyWith(age: age);
  void setGender(String gender) => state = state.copyWith(gender: gender);
  void setHeight(double height) => state = state.copyWith(heightCm: height);
  void setWeight(double weight) => state = state.copyWith(weightKg: weight);
  void setActivityLevel(String level) => state = state.copyWith(activityLevel: level);
  void setFitnessGoal(String goal) => state = state.copyWith(fitnessGoal: goal);

  Future<void> complete() async {
    final profile = UserProfile(
      id: const Uuid().v4(),
      age: state.age,
      gender: state.gender,
      heightCm: state.heightCm,
      weightKg: state.weightKg,
      activityLevel: state.activityLevel,
      fitnessGoal: state.fitnessGoal,
      createdAt: DateTime.now(),
    );
    await HiveStorage.saveUserProfile(profile);
    await HiveStorage.setOnboardingDone();
    state = state.copyWith(isComplete: true);
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>(
  (ref) => OnboardingNotifier(),
);
