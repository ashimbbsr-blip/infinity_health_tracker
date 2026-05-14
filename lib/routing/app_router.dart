import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../storage/hive_storage.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/food_search/food_search_screen.dart';
import '../features/food_search/food_detail_screen.dart';
import '../features/meal_tracking/meal_log_screen.dart';
import '../features/meal_tracking/add_food_screen.dart';
import '../features/camera_scan/camera_scan_screen.dart';
import '../features/micronutrients/micronutrient_screen.dart';
import '../features/settings/settings_screen.dart';
import '../models/food_item.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/food-search',
            builder: (context, state) => const FoodSearchScreen(),
            routes: [
              GoRoute(
                path: 'detail',
                builder: (context, state) {
                  final food = state.extra as FoodItem;
                  return FoodDetailScreen(foodItem: food);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/meals',
            builder: (context, state) => const MealLogScreen(),
            routes: [
              GoRoute(
                path: 'add',
                builder: (context, state) {
                  final mealType = state.extra as String? ?? 'snack';
                  return AddFoodScreen(mealType: mealType);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/micronutrients',
            builder: (context, state) => const MicronutrientScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/camera',
        builder: (context, state) {
          final mealType = state.extra as String? ?? 'snack';
          return CameraScanScreen(mealType: mealType);
        },
      ),
    ],
    redirect: (context, state) {
      final isSplash = state.matchedLocation == '/splash';
      if (isSplash) return null;
      if (!HiveStorage.isOnboardingDone) return '/onboarding';
      return null;
    },
  );
});

class MainShell extends StatefulWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _routes = ['/dashboard', '/food-search', '/meals', '/micronutrients', '/settings'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
          context.go(_routes[index]);
        },
        destinations: _buildDestinations(context),
        height: 65,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      ),
    );
  }

  List<NavigationDestination> _buildDestinations(BuildContext context) {
    return const [
      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
      NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Search'),
      NavigationDestination(icon: Icon(Icons.restaurant_outlined), selectedIcon: Icon(Icons.restaurant), label: 'Meals'),
      NavigationDestination(icon: Icon(Icons.science_outlined), selectedIcon: Icon(Icons.science), label: 'Nutrients'),
      NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
    ];
  }
}
