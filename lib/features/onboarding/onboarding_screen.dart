import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../localization/strings_provider.dart';
import '../../theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../widgets/common/app_logo.dart';
import 'providers/onboarding_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);
    _ageController.text = state.age.toString();
    _heightController.text = state.heightCm.toString();
    _weightController.text = state.weightKg.toString();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_formKey.currentState?.validate() ?? true) {
      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    }
  }

  void _prevPage() {
    _pageController.previousPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
  }

  Future<void> _complete() async {
    await ref.read(onboardingProvider.notifier).complete();
    if (mounted) context.go('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: List.generate(5, (i) => Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: i <= state.currentStep ? AppColors.primary : AppColors.primary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  )),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (i) => ref.read(onboardingProvider.notifier).nextStep(),
                  children: [
                    _WelcomePage(onNext: () {
                      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
                    }),
                    _BasicInfoPage(
                      ageController: _ageController,
                      onNext: () {
                        final age = int.tryParse(_ageController.text);
                        if (age != null) ref.read(onboardingProvider.notifier).setAge(age);
                        _nextPage();
                      },
                      onBack: _prevPage,
                    ),
                    _BodyPage(
                      heightController: _heightController,
                      weightController: _weightController,
                      onNext: () {
                        final h = double.tryParse(_heightController.text);
                        final w = double.tryParse(_weightController.text);
                        if (h != null) ref.read(onboardingProvider.notifier).setHeight(h);
                        if (w != null) ref.read(onboardingProvider.notifier).setWeight(w);
                        _nextPage();
                      },
                      onBack: _prevPage,
                    ),
                    _ActivityPage(
                      selected: state.activityLevel,
                      onSelected: (v) => ref.read(onboardingProvider.notifier).setActivityLevel(v),
                      onNext: _nextPage,
                      onBack: _prevPage,
                    ),
                    _GoalPage(
                      selected: state.fitnessGoal,
                      onSelected: (v) => ref.read(onboardingProvider.notifier).setFitnessGoal(v),
                      onComplete: _complete,
                      onBack: _prevPage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomePage extends StatelessWidget {
  final VoidCallback onNext;
  const _WelcomePage({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, _) {
      final l10n = ref.watch(appStringsProvider);
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppLogo(size: 100),
            const SizedBox(height: 48),
            Text(
              l10n.welcomeTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.welcomeSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: onNext,
              child: Text(l10n.getStarted),
            ),
          ],
        ),
      );
    });
  }
}

class _BasicInfoPage extends StatelessWidget {
  final TextEditingController ageController;
  final VoidCallback onNext, onBack;
  const _BasicInfoPage({required this.ageController, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, _) {
      final l10n = ref.watch(appStringsProvider);
      final state = ref.watch(onboardingProvider);
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.age, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${l10n.step} 2 ${l10n.ofWord} 5', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 32),
            TextFormField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: '${l10n.age} (${l10n.years})'),
              validator: Validators.validateAge,
            ),
            const SizedBox(height: 24),
            Text(l10n.gender, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: [
                _GenderChip(label: l10n.male, value: 'male', selected: state.gender == 'male',
                    onTap: () => ref.read(onboardingProvider.notifier).setGender('male')),
                const SizedBox(width: 12),
                _GenderChip(label: l10n.female, value: 'female', selected: state.gender == 'female',
                    onTap: () => ref.read(onboardingProvider.notifier).setGender('female')),
              ],
            ),
            const Spacer(),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: onBack, child: Text(l10n.back))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: onNext, child: Text(l10n.next))),
            ]),
          ],
        ),
      );
    });
  }
}

class _GenderChip extends StatelessWidget {
  final String label, value;
  final bool selected;
  final VoidCallback onTap;
  const _GenderChip({required this.label, required this.value, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            border: Border.all(color: selected ? AppColors.primary : AppColors.primary.withOpacity(0.3), width: 2),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BodyPage extends StatelessWidget {
  final TextEditingController heightController, weightController;
  final VoidCallback onNext, onBack;
  const _BodyPage({required this.heightController, required this.weightController, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, _) {
      final l10n = ref.watch(appStringsProvider);
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.profile, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${l10n.step} 3 ${l10n.ofWord} 5', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 32),
            TextFormField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: '${l10n.height} (${l10n.cm})'),
              validator: Validators.validateHeight,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: '${l10n.weight} (${l10n.kg})'),
              validator: Validators.validateWeight,
            ),
            const Spacer(),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: onBack, child: Text(l10n.back))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: onNext, child: Text(l10n.next))),
            ]),
          ],
        ),
      );
    });
  }
}

class _ActivityPage extends StatelessWidget {
  final String selected;
  final void Function(String) onSelected;
  final VoidCallback onNext, onBack;

  const _ActivityPage({required this.selected, required this.onSelected, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, _) {
      final l10n = ref.watch(appStringsProvider);
      final options = [
        ('sedentary', l10n.sedentary, 'Little or no exercise', Icons.chair),
        ('lightly_active', l10n.lightlyActive, '1-3 days/week', Icons.directions_walk),
        ('moderately_active', l10n.moderatelyActive, '3-5 days/week', Icons.directions_run),
        ('very_active', l10n.veryActive, '6-7 days/week', Icons.fitness_center),
        ('extra_active', l10n.extraActive, 'Physical job + exercise', Icons.sports),
      ];

      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.activityLevel, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${l10n.step} 4 ${l10n.ofWord} 5', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: options.map((o) => _OptionTile(
                  value: o.$1, label: o.$2, subtitle: o.$3, icon: o.$4,
                  isSelected: selected == o.$1,
                  onTap: () => onSelected(o.$1),
                )).toList(),
              ),
            ),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: onBack, child: Text(l10n.back))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: onNext, child: Text(l10n.next))),
            ]),
          ],
        ),
      );
    });
  }
}

class _GoalPage extends StatelessWidget {
  final String selected;
  final void Function(String) onSelected;
  final VoidCallback onComplete, onBack;

  const _GoalPage({required this.selected, required this.onSelected, required this.onComplete, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, _) {
      final l10n = ref.watch(appStringsProvider);
      final options = [
        ('lose_weight', l10n.loseWeight, 'Calorie deficit approach', Icons.trending_down),
        ('healthy_fat_loss', l10n.healthyFatLoss, 'Preserve muscle, lose fat', Icons.local_fire_department),
        ('maintain', l10n.maintain, 'Balance intake & output', Icons.balance),
        ('gain_muscle', l10n.gainMuscle, 'Build lean mass', Icons.fitness_center),
      ];

      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.fitnessGoal, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('${l10n.step} 5 ${l10n.ofWord} 5', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: options.map((o) => _OptionTile(
                  value: o.$1, label: o.$2, subtitle: o.$3, icon: o.$4,
                  isSelected: selected == o.$1,
                  onTap: () => onSelected(o.$1),
                )).toList(),
              ),
            ),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: onBack, child: Text(l10n.back))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(onPressed: onComplete, child: Text(l10n.done))),
            ]),
          ],
        ),
      );
    });
  }
}

class _OptionTile extends StatelessWidget {
  final String value, label, subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.value, required this.label, required this.subtitle,
    required this.icon, required this.isSelected, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Theme.of(context).cardTheme.color,
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: isSelected ? Colors.white : AppColors.primary, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

