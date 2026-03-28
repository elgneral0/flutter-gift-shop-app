import 'package:equatable/equatable.dart';

import 'cubit_status.dart';

class DataListState<T> extends Equatable {
  const DataListState({
    this.status = CubitStatus.initial,
    this.items = const [],
    this.message = '',
  });

  final CubitStatus status;
  final List<T> items;
  final String message;

  bool get isInitial => status == CubitStatus.initial;
  bool get isLoading => status == CubitStatus.loading;
  bool get isSuccess => status == CubitStatus.success;
  bool get isFailure => status == CubitStatus.failure;

  DataListState<T> copyWith({
    CubitStatus? status,
    List<T>? items,
    String? message,
  }) {
    return DataListState<T>(
      status: status ?? this.status,
      items: items ?? this.items,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, items, message];
}
