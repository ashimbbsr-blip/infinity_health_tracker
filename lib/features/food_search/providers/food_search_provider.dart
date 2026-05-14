import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/food_item.dart';
import '../../../services/usda_api_service.dart';
import '../../../storage/hive_storage.dart';

enum FoodSearchStatus { idle, loading, success, error, offline }

class FoodSearchState {
  final List<FoodItem> results;
  final List<FoodItem> recentFoods;
  final FoodSearchStatus status;
  final String? errorMessage;
  final String query;

  const FoodSearchState({
    this.results = const [],
    this.recentFoods = const [],
    this.status = FoodSearchStatus.idle,
    this.errorMessage,
    this.query = '',
  });

  FoodSearchState copyWith({
    List<FoodItem>? results,
    List<FoodItem>? recentFoods,
    FoodSearchStatus? status,
    String? errorMessage,
    String? query,
  }) {
    return FoodSearchState(
      results: results ?? this.results,
      recentFoods: recentFoods ?? this.recentFoods,
      status: status ?? this.status,
      errorMessage: errorMessage,
      query: query ?? this.query,
    );
  }
}

class FoodSearchNotifier extends StateNotifier<FoodSearchState> {
  final UsdaApiService _apiService;

  FoodSearchNotifier(this._apiService) : super(const FoodSearchState()) {
    _loadRecent();
  }

  void _loadRecent() {
    state = state.copyWith(recentFoods: HiveStorage.getCachedFoods().take(10).toList());
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      state = state.copyWith(status: FoodSearchStatus.idle, results: [], query: '');
      return;
    }
    state = state.copyWith(status: FoodSearchStatus.loading, query: query);
    try {
      final results = await _apiService.searchFoods(query);
      for (final food in results.take(5)) {
        await HiveStorage.cacheFoodItem(food);
      }
      state = state.copyWith(status: FoodSearchStatus.success, results: results);
    } catch (e) {
      final errorMsg = e.toString();
      final isOffline = errorMsg.contains('connection') || errorMsg.contains('network') || errorMsg.contains('timeout');
      state = state.copyWith(
        status: isOffline ? FoodSearchStatus.offline : FoodSearchStatus.error,
        errorMessage: e.toString().replaceAll('Exception: ', ''),
        results: [],
      );
    }
  }

  void clearSearch() {
    state = state.copyWith(status: FoodSearchStatus.idle, results: [], query: '');
    _loadRecent();
  }
}

final foodSearchProvider = StateNotifierProvider<FoodSearchNotifier, FoodSearchState>(
  (ref) => FoodSearchNotifier(UsdaApiService()),
);
