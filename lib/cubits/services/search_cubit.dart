import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/product_model.dart';

class SearchState extends Equatable {
  const SearchState({
    this.status = CubitStatus.initial,
    this.query = '',
    this.results = const <ProductModel>[],
    this.recentQueries = const <String>[],
    this.message = '',
  });

  final CubitStatus status;
  final String query;
  final List<ProductModel> results;
  final List<String> recentQueries;
  final String message;

  SearchState copyWith({
    CubitStatus? status,
    String? query,
    List<ProductModel>? results,
    List<String>? recentQueries,
    String? message,
  }) {
    return SearchState(
      status: status ?? this.status,
      query: query ?? this.query,
      results: results ?? this.results,
      recentQueries: recentQueries ?? this.recentQueries,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        query,
        results,
        recentQueries,
        message,
      ];
}

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(const SearchState());

  void updateQuery(String query) {
    emit(state.copyWith(query: query));
  }

  Future<void> searchProducts({
    required String query,
    List<ProductModel> products = const <ProductModel>[],
  }) async {
    emit(
      state.copyWith(
        status: CubitStatus.loading,
        query: query,
        message: '',
      ),
    );

    final List<String> updatedQueries = _buildRecentQueries(query);

    emit(
      state.copyWith(
        status: CubitStatus.success,
        query: query,
        results: products,
        recentQueries: updatedQueries,
        message: products.isEmpty ? 'No search results found.' : '',
      ),
    );
  }

  void removeRecentQuery(String query) {
    emit(
      state.copyWith(
        recentQueries: state.recentQueries
            .where((String item) => item != query)
            .toList(growable: false),
      ),
    );
  }

  void clearSearch() {
    emit(
      state.copyWith(
        status: CubitStatus.initial,
        query: '',
        results: const <ProductModel>[],
        message: '',
      ),
    );
  }

  List<String> _buildRecentQueries(String query) {
    final String normalizedQuery = query.trim();
    if (normalizedQuery.isEmpty) {
      return state.recentQueries;
    }

    final List<String> updatedQueries = <String>[
      normalizedQuery,
      ...state.recentQueries.where((String item) => item != normalizedQuery),
    ];

    return updatedQueries.take(10).toList(growable: false);
  }
}
