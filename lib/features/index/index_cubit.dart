import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'index_state.dart';
part 'index_cubit.freezed.dart';

class IndexCubit extends Cubit<IndexState> {
  IndexCubit() : super(const IndexState(0));

  void getNavBarItem(int index) {
    switch (index) {
      case 0:
        emit(const IndexState(0));
        break;
      case 1:
        emit(const IndexState(1));
        break;
      case 2:
        emit(const IndexState(2));
        break;
    }
  }
}