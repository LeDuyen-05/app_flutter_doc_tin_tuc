import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/api_providers.dart';
import '../../../core/services/news_repository.dart';
import '../../../core/models/article_model.dart';

class SearchState {
  final String query;
  final List<ArticleModel> results;
  final bool isSearching;
  final String? error;

  SearchState({
    this.query = '',
    this.results = const [],
    this.isSearching = false,
    this.error,
  });

  SearchState copyWith({
    String? query,
    List<ArticleModel>? results,
    bool? isSearching,
    String? error,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      isSearching: isSearching ?? this.isSearching,
      error: error,
    );
  }
}

class SearchController extends StateNotifier<SearchState> {
  final NewsRepository _repository;

  static const _validCategories = {
    'business',
    'entertainment',
    'environment',
    'food',
    'health',
    'politics',
    'science',
    'sports',
    'technology',
    'tourism',
    'world'
  };

  SearchController(this._repository) : super(SearchState());

  void search(String query) async {
    if (query.isEmpty) {
      state = state.copyWith(query: '', results: [], isSearching: false);
      return;
    }

    state = state.copyWith(query: query, isSearching: true, error: null);

    try {
      final normalizedQuery = query.trim().toLowerCase();
      List<ArticleModel> results;

      if (_validCategories.contains(normalizedQuery)) {
        // Nếu từ khóa trùng khớp với danh mục được API hỗ trợ, lấy tin chuẩn của chuyên mục đó
        final response = await _repository.getTopArticles(category: normalizedQuery);
        results = response.articles;
      } else {
        // Ngược lại, thực hiện tìm kiếm từ khóa tự do
        results = await _repository.searchArticles(query);
      }

      state = state.copyWith(results: results, isSearching: false);
    } catch (e) {
      state = state.copyWith(isSearching: false, error: e.toString());
    }
  }

  void clearSearch() {
    state = SearchState();
  }
}

final searchControllerProvider = StateNotifierProvider<SearchController, SearchState>((ref) {
  final repository = ref.watch(newsRepositoryProvider);
  return SearchController(repository);
});
