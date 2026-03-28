import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/slider_model.dart';

class SliderCubit extends Cubit<DataListState<SliderModel>> {
  SliderCubit() : super(const DataListState<SliderModel>());

  Future<void> loadSliders({
    List<SliderModel> sliders = const <SliderModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: sliders,
        message: sliders.isEmpty ? 'No sliders available.' : '',
      ),
    );
  }

  void clearSliders() {
    emit(const DataListState<SliderModel>());
  }
}
