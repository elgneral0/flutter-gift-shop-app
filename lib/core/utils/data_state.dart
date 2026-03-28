import 'package:equatable/equatable.dart';

import 'cubit_status.dart';

class DataState<T> extends Equatable {
  const DataState({
    this.status = CubitStatus.initial,
    this.data,
    this.message = '',
  });

  final CubitStatus status;
  final T? data;
  final String message;

  bool get isInitial => status == CubitStatus.initial;
  bool get isLoading => status == CubitStatus.loading;
  bool get isSuccess => status == CubitStatus.success;
  bool get isFailure => status == CubitStatus.failure;

  DataState<T> copyWith({
    CubitStatus? status,
    T? data,
    bool clearData = false,
    String? message,
  }) {
    return DataState<T>(
      status: status ?? this.status,
      data: clearData ? null : data ?? this.data,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, data, message];
}
