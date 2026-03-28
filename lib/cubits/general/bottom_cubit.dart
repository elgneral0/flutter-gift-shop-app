import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomState extends Equatable {
  const BottomState({
    this.currentIndex = 0,
  });

  final int currentIndex;

  BottomState copyWith({
    int? currentIndex,
  }) {
    return BottomState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  List<Object?> get props => <Object?>[currentIndex];
}

class BottomCubit extends Cubit<BottomState> {
  BottomCubit() : super(const BottomState());

  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  void reset() {
    emit(const BottomState());
  }
}
